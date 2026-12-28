# 垃圾分类管理系统（SSM）与投放积分核对

[99源码网 · 垃圾分类管理系统](https://ym.maptoface.com/archives/58181)

系统提供分类知识浏览、垃圾袋查询、投放登记和积分兑换功能。访客可查阅分类信息，注册用户可参与投放和兑换，管理员维护分类、分值与业务记录。

## 原系统界面

以下截图取自原站运行资料。文末的 Java 示例只验证投放计分逻辑，不会启动这些页面。

![原系统文明倡导文章详情](guide.png)

**文明倡导**　文章详情展示标题、分类、上传时间和正文。左侧导航可切换宣传栏目或查看垃圾分类。

![原系统垃圾袋分类列表](bags.png)

**垃圾袋查询**　用户可按厨余垃圾、可回收物、有害垃圾和其它垃圾浏览物品，点击图片进入详情。

![原系统商品兑换详情](exchange.png)

**积分兑换**　详情页列出商品、厂家和所需积分。图中的垃圾桶标价为 30 分，页面提示需要登录。该截图仅展示兑换入口。

## 投放流程与代码结构

投放时，系统先检查垃圾类型与垃圾桶是否匹配。匹配后写入投放明细、更新账户积分并修改剩余计数。核对积分时应将期末余额减去期初余额，再与同一时段的投放明细比较。

| 路径 | 内容 |
| --- | --- |
| WebRoot | 原站 JSP 页面和 Web 应用配置 |
| src/com/action/SjpinglunAction.java | 新增投放的类型检查和积分更新 |
| src/com/model、src/com/mapper | 业务对象、MyBatis 接口和 SQL 映射 |
| conf/jdbc.properties | 原站数据库连接配置 |
| schema.sql | 不含业务记录的表结构 |
| demo/Points.java | 独立运行的内存测试入口 |

## 原站部署参考

历史依赖包括 Spring 3.2.0.RELEASE、MyBatis 3.2.7、MyBatis-Spring 1.2.2 和 Connector/J 5.1.7，详见 [依赖清单](dependencies.txt)。

schema.sql 保留 19 张表的结构，移除了原始记录。若要单独查看表结构，可在项目根目录启动 MySQL 5.7 客户端，在新建的隔离库中执行以下语句。

```sql
CREATE DATABASE points_demo CHARACTER SET utf8mb4;
USE points_demo;
SOURCE schema.sql
SHOW TABLES;
```

对照 t_user、t_sjpinglun、t_sjleixing 和 t_sjshaochu 查看账户、明细、分类分值与计数。内存演示不读写这些表。数据库导入与完整 Web 部署未实测。

在本地副本的 conf/jdbc.properties 中设置 jdbc.url、jdbc.username 和 jdbc.password，避免提交凭据。补齐依赖和前端资源后，将 src 编译结果、映射文件和 conf 配置加入应用类路径，以 WebRoot 为站点根目录部署到兼容 javax.servlet 的容器。先检查容器日志与数据库连接，再检查列表请求。空库没有账号、分类分值与投放记录，联调需要另行准备测试数据。

## 独立示例与验证范围

示例使用 Java 模型和 TypeUtil，在内存中复现 SjpinglunAction 的新增投放分支。六次尝试中五次匹配，一次不匹配。账户从 10 分变为 19 分，明细累计 8 分。两笔人为设置的 2.5 分在写入整数明细时各舍去 0.5 分。该结果仅适用于测试输入，不能据此推断线上账户存在差额。

## 本地复现

准备 JDK 8，在仓库根目录打开 PowerShell。这个演示只依赖 JDK 与 src 中的模型和工具类。

```powershell
New-Item -ItemType Directory -Force build
javac -encoding UTF-8 -proc:none -sourcepath src -d build demo/Points.java
java -cp build Points
Start-Process ./result6.html
```

程序依次检查每次操作后的账户积分、记录合计和剩余计数，输出 result1.html 到 result6.html。最后一行应为 6 19.0 8 1，依次是尝试次数、期末余额、记录分值之和和剩余计数。修改输入时需要同步更新预期值数组。

若 javac 找不到模型类，请检查当前目录是否包含 src 和 demo，并运行 javac -version 确认使用 JDK。若断言失败，先核对每笔输入、类型匹配结果和预期余额。报告生成在执行命令的工作目录中。

## 沿着新增投放分支读代码

打开 src/com/action/SjpinglunAction.java，找到提示垃圾与桶类型不符的位置。向上看，代码比较 sjlaiyuanType1 与 sjleixingId 的整数值。只有相等时才执行保存记录、更新用户和修改剩余计数的操作。

记录分值由 TypeUtil.toInt(Double) 转换，非空值调用 intValue()。账户更新则直接使用原来的 Double。下面用相同的输入单独检查这两个表达式。

```java
Double score = 2.5;
int detail = TypeUtil.toInt(score);
double balance = 12.0 + score;
```

detail 为 2，balance 为 14.5。这里的 0.5 可以用二进制精确表示。差异来自转换时舍弃小数。先把两笔 2.5 分别转成整数再相加得到 4，先求和再转得到 5。

## 如果要统一积分口径

先确认规则是否允许半分。只允许整数时，可以在分值录入处拒绝非整数，并让两处更新使用同一份校验结果。允许半分时，可以用半分作为存储单位，2.5 分对应 5 个单位。账户与明细都按同一单位计算，再在展示时换算。现有源码保留原始逻辑，便于复核差异。

## 发布范围

src 为业务源码和映射，WebRoot 保留 JSP，conf 中数据库凭据已留空。dependencies.txt 列出原始依赖文件名。完整网站需要自行补齐依赖、前端资源与初始化数据。仓库未附原始上传文件、业务数据及旧版二进制组件。请在本地隔离环境学习。

自有代码采用 MIT 许可，见 LICENSE。保留第三方声明及生成代码注释。
