# 垃圾分类管理系统｜SSM 投放积分核对

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/58181)

这组实验使用项目里的 Java 模型和 TypeUtil，在内存中按 SjpinglunAction 新增投放的分支重放六次操作。2.5 是人为设置的测试值。六张图来自新增的模拟报告，未调用真实接口或数据库，不能据此判断线上账户已经出现差额。


## 本地复现

准备 JDK 8，在仓库根目录打开 PowerShell。这个演示只依赖 JDK 与 src 中的模型和工具类。

    New-Item -ItemType Directory -Force build
    javac -encoding UTF-8 -proc:none -sourcepath src -d build demo/Points.java
    java -cp build Points
    Start-Process ./result6.html

程序依次检查每次操作后的账户积分、记录合计和剩余计数，输出 result1.html 到 result6.html。最后一行应为 6 19.0 8 1，依次是尝试次数、期末余额、记录分值之和和剩余计数。修改输入时需要同步更新预期值数组。

## 数据库结构与原站

schema.sql 保留 19 张表的结构，移除了原始记录。若要单独查看表结构，可在项目根目录启动 MySQL 5.7 客户端，在新建的隔离库中执行以下语句。

    CREATE DATABASE points_demo CHARACTER SET utf8mb4;
    USE points_demo;
    SOURCE schema.sql
    SHOW TABLES;

对照 t_user、t_sjpinglun、t_sjleixing 和 t_sjshaochu 查看账户、明细、分类分值与计数。内存演示不读写这些表。数据库导入与完整 Web 部署未实测。
## 1　多出来的一分从哪来？

![先用整数做一次对照](docs/1.jpg)

模拟账户起始有十分，剩余计数为六。第一次投放时物品和桶的类型相同，账户增加两分，记录也写两分，剩余计数减一。

## 2　换个桶，会扣次数吗？

![先判断类型，再更新积分](docs/2.jpg)

物品类型保持为一，把桶的类型换成二。两者不匹配，这次没有新增记录，账户仍是十二分，剩余计数也停在五。

## 3　把分值换成两分半

![同一个分值，两种写法](docs/3.jpg)

第三次类型匹配，分值改成 2.5。账户从 12 增至 14.5，记录字段却只写入 2。第一次出现了半分的差距。

## 4　连续两次，差距变成一分

![每笔都先转成整数](docs/4.jpg)

第四次继续投放，分值还是 2.5。两次合计账户增加五分，记录只增加四分。现在账户比起点多七分，明细合计六分。

## 5　再加一分会补回来吗？

![新记录一致，旧差距还在](docs/5.jpg)

第五次把分值换成整数一。账户和记录各多了一分，之前两笔少记的部分依然存在。累计增量八分，记录合计七分。

## 6　最后把六次投放对一遍

![比较增量，先减期初余额](docs/6.jpg)

六次模拟投放里五次匹配，一次不匹配。账户从 10 变成 19，增加 9 分。记录加起来是 8 分，差距来自两次半分。


## 沿着新增投放分支读代码

打开 src/com/action/SjpinglunAction.java，找到提示垃圾与桶类型不符的位置。向上看，代码比较 sjlaiyuanType1 与 sjleixingId 的整数值。只有相等时才执行保存记录、更新用户和修改剩余计数的操作。

记录分值由 TypeUtil.toInt(Double) 转换，非空值调用 intValue()。账户更新则直接使用原来的 Double。下面用相同的输入单独检查这两个表达式。

    Double score = 2.5;
    int detail = TypeUtil.toInt(score);
    double balance = 12.0 + score;

detail 为 2，balance 为 14.5。这里的 0.5 可以用二进制精确表示。差异来自转换时舍弃小数。先把两笔 2.5 分别转成整数再相加得到 4，先求和再转得到 5。

## 如果要统一积分口径

先确认规则是否允许半分。只允许整数时，可以在分值录入处拒绝非整数，并让两处更新使用同一份校验结果。允许半分时，可以用半分作为存储单位，2.5 分对应 5 个单位。账户与明细都按同一单位计算，再在展示时换算。现有源码保留原始逻辑，便于复核差异。

## 发布范围

src 为业务源码和映射，WebRoot 保留 JSP，conf 中数据库凭据已留空。dependencies.txt 列出原始依赖文件名。完整网站需要自行补齐依赖、前端资源与初始化数据。仓库未附原始上传文件、业务数据及旧版二进制组件。请在本地隔离环境学习。

自有代码采用 MIT 许可，见 LICENSE。保留第三方声明及生成代码注释。
