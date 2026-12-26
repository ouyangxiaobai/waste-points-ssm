CREATE TABLE `t_admin`  (
  `adminId` int(11) NOT NULL AUTO_INCREMENT,
  `adminName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `adminPassword` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`adminId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_gonggao`  (
  `gonggaoId` int(11) NOT NULL AUTO_INCREMENT,
  `gonggaoName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `gonggaoMark` varchar(20000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `gonggaoImg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `gonggaoImgName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `gonggaoDate` datetime NULL DEFAULT NULL,
  `ggtypeId` int(11) NULL DEFAULT NULL,
  `ggtypeName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`gonggaoId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_jcbiaoti`  (
  `jcbiaotiId` int(11) NOT NULL AUTO_INCREMENT,
  `jcbiaotiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '汉字',
  `jcbiaotiNeirong` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'url',
  `jcbiaotiMark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `jcbiaotiMark1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `jcbiaotiMark2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `jcbiaotiPaixu` int(11) NULL DEFAULT NULL,
  `jcbiaotiType` int(11) NULL DEFAULT NULL COMMENT '0网页导航1admin导航2user导航3yonghu导航4juese导航',
  `jcbiaotiType1` int(11) NULL DEFAULT NULL,
  `jcbiaotiType2` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`jcbiaotiId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_jcdaohang`  (
  `jcdaohangId` int(11) NOT NULL AUTO_INCREMENT,
  `jcdaohangName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '汉字',
  `jcdaohangNeirong` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'url',
  `jcdaohangMark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `jcdaohangMark1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `jcdaohangMark2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `jcdaohangPaixu` int(11) NULL DEFAULT NULL,
  `jcdaohangType` int(11) NULL DEFAULT NULL COMMENT '0网页导航1admin导航2user导航3yonghu导航4juese导航',
  `jcdaohangType1` int(11) NULL DEFAULT NULL,
  `jcdaohangType2` int(11) NULL DEFAULT NULL,
  `jcbiaotiId` int(11) NULL DEFAULT NULL,
  `jcbiaotiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`jcdaohangId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_jcpeizhi`  (
  `jcpeizhiId` int(11) NOT NULL AUTO_INCREMENT,
  `jcpeizhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `jcpeizhiNeirong` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `jcpeizhiMark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bumenBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buyuanBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buzhiBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'userBieming',
  `uxtypeBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uxinxiBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uyijianBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `roleBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byumenBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuyuanBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuzhiBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yonghuBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'yonghuBieming',
  `yxtypeBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yxinxiBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yyijianBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yhroleBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `ggtypeBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `gonggaoBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `ggpinglunBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjduochuBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjjianchuBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjlaiyuanBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjpinglunBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjqitaBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjshaochuBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiBieming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `jcpeizhiType` int(11) NULL DEFAULT NULL,
  `jcpeizhiType1` int(11) NULL DEFAULT NULL,
  `jcpeizhiType2` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`jcpeizhiId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_rizhi`  (
  `rizhiId` int(11) NOT NULL AUTO_INCREMENT,
  `rizhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `dengluIp` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `date` datetime NOT NULL,
  PRIMARY KEY (`rizhiId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_shuju`  (
  `shujuId` int(11) NOT NULL AUTO_INCREMENT,
  `shujuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuMark` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuMark1` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuMark2` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuMark3` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuDate` datetime NULL DEFAULT NULL,
  `shujuDate1` datetime NULL DEFAULT NULL,
  `shujuZong` int(11) NULL DEFAULT NULL,
  `shujuZong1` int(11) NULL DEFAULT NULL,
  `shujuZong2` int(11) NULL DEFAULT NULL,
  `shujuDouble` double NULL DEFAULT NULL,
  `shujuDouble1` double NULL DEFAULT NULL,
  `shujuDouble2` double NULL DEFAULT NULL,
  `shujuDouble3` double NULL DEFAULT NULL,
  `shujuDouble4` double NULL DEFAULT NULL,
  `shujuType` int(11) NULL DEFAULT NULL,
  `shujuType1` int(11) NULL DEFAULT NULL,
  `shujuType2` int(11) NULL DEFAULT NULL,
  `shujuImg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuImgName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingId` int(11) NULL DEFAULT NULL,
  `sjleixingName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiId` int(11) NULL DEFAULT NULL,
  `sjxingtaiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userId` int(11) NULL DEFAULT NULL,
  `userName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bumenId` int(11) NULL DEFAULT NULL,
  `bumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buyuanId` int(11) NULL DEFAULT NULL,
  `buyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yonghuId` int(11) NULL DEFAULT NULL,
  `yonghuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byumenId` int(11) NULL DEFAULT NULL,
  `byumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuyuanId` int(11) NULL DEFAULT NULL,
  `byuyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buzhiId` int(11) NULL DEFAULT NULL,
  `buzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `roleId` int(11) NULL DEFAULT NULL,
  `roleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuzhiId` int(11) NULL DEFAULT NULL,
  `byuzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yhroleId` int(11) NULL DEFAULT NULL,
  `yhroleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`shujuId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_sjduochu`  (
  `sjduochuId` int(11) NOT NULL AUTO_INCREMENT,
  `sjduochuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjduochuMark` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `sjduochuMark1` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjduochuMark2` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjduochuMark3` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjduochuDate` datetime NULL DEFAULT NULL,
  `sjduochuDate1` datetime NULL DEFAULT NULL,
  `sjduochuZong` int(11) NULL DEFAULT NULL,
  `sjduochuZong1` int(11) NULL DEFAULT NULL,
  `sjduochuZong2` int(11) NULL DEFAULT NULL,
  `sjduochuDouble` double NULL DEFAULT NULL,
  `sjduochuDouble1` double NULL DEFAULT NULL,
  `sjduochuDouble2` double NULL DEFAULT NULL,
  `sjduochuType` int(11) NULL DEFAULT NULL,
  `sjduochuType1` int(11) NULL DEFAULT NULL,
  `sjduochuType2` int(11) NULL DEFAULT NULL,
  `sjqitaId` int(11) NULL DEFAULT NULL,
  `sjqitaName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjlaiyuanId` int(11) NULL DEFAULT NULL,
  `sjlaiyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjduochuImg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjduochuImgName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuId` int(11) NULL DEFAULT NULL,
  `shujuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingId` int(11) NULL DEFAULT NULL,
  `sjleixingName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiId` int(11) NULL DEFAULT NULL,
  `sjxingtaiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userId` int(11) NULL DEFAULT NULL,
  `userName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bumenId` int(11) NULL DEFAULT NULL,
  `bumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buyuanId` int(11) NULL DEFAULT NULL,
  `buyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yonghuId` int(11) NULL DEFAULT NULL,
  `yonghuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byumenId` int(11) NULL DEFAULT NULL,
  `byumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuyuanId` int(11) NULL DEFAULT NULL,
  `byuyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buzhiId` int(11) NULL DEFAULT NULL,
  `buzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `roleId` int(11) NULL DEFAULT NULL,
  `roleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuzhiId` int(11) NULL DEFAULT NULL,
  `byuzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yhroleId` int(11) NULL DEFAULT NULL,
  `yhroleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`sjduochuId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_sjjianchu`  (
  `sjjianchuId` int(11) NOT NULL AUTO_INCREMENT,
  `sjjianchuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjjianchuMark` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjjianchuMark1` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjjianchuMark2` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjjianchuMark3` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjjianchuDate` datetime NULL DEFAULT NULL,
  `sjjianchuDate1` datetime NULL DEFAULT NULL,
  `sjjianchuZong` int(11) NULL DEFAULT NULL,
  `sjjianchuZong1` int(11) NULL DEFAULT NULL,
  `sjjianchuZong2` int(11) NULL DEFAULT NULL,
  `sjjianchuDouble` double NULL DEFAULT NULL,
  `sjjianchuDouble1` double NULL DEFAULT NULL,
  `sjjianchuDouble2` double NULL DEFAULT NULL,
  `sjjianchuType` int(11) NULL DEFAULT NULL,
  `sjjianchuType1` int(11) NULL DEFAULT NULL,
  `sjjianchuType2` int(11) NULL DEFAULT NULL,
  `sjqitaId` int(11) NULL DEFAULT NULL,
  `sjqitaName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjlaiyuanId` int(11) NULL DEFAULT NULL,
  `sjlaiyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjjianchuImg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjjianchuImgName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuId` int(11) NULL DEFAULT NULL,
  `shujuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingId` int(11) NULL DEFAULT NULL,
  `sjleixingName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiId` int(11) NULL DEFAULT NULL,
  `sjxingtaiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userId` int(11) NULL DEFAULT NULL,
  `userName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bumenId` int(11) NULL DEFAULT NULL,
  `bumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buyuanId` int(11) NULL DEFAULT NULL,
  `buyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yonghuId` int(11) NULL DEFAULT NULL,
  `yonghuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byumenId` int(11) NULL DEFAULT NULL,
  `byumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuyuanId` int(11) NULL DEFAULT NULL,
  `byuyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buzhiId` int(11) NULL DEFAULT NULL,
  `buzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `roleId` int(11) NULL DEFAULT NULL,
  `roleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuzhiId` int(11) NULL DEFAULT NULL,
  `byuzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yhroleId` int(11) NULL DEFAULT NULL,
  `yhroleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`sjjianchuId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_sjlaiyuan`  (
  `sjlaiyuanId` int(11) NOT NULL AUTO_INCREMENT,
  `sjlaiyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjlaiyuanMark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjlaiyuanMark1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjlaiyuanMark2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjlaiyuanPhone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjlaiyuanDizhi` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjlaiyuanDate` datetime NULL DEFAULT NULL,
  `sjlaiyuanDate1` datetime NULL DEFAULT NULL,
  `sjlaiyuanType` int(11) NULL DEFAULT NULL,
  `sjlaiyuanType1` int(11) NULL DEFAULT NULL,
  `sjlaiyuanDouble` double NULL DEFAULT NULL,
  `sjlaiyuanDouble1` double NULL DEFAULT NULL,
  PRIMARY KEY (`sjlaiyuanId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_sjleixing`  (
  `sjleixingId` int(11) NOT NULL AUTO_INCREMENT,
  `sjleixingName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingMark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingMark1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingMark2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingPhone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingDizhi` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingDate` datetime NULL DEFAULT NULL,
  `sjleixingDate1` datetime NULL DEFAULT NULL,
  `sjleixingType` int(11) NULL DEFAULT NULL,
  `sjleixingType1` int(11) NULL DEFAULT NULL,
  `sjleixingDouble` double NULL DEFAULT NULL,
  `sjleixingDouble1` double NULL DEFAULT NULL,
  PRIMARY KEY (`sjleixingId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_sjpinglun`  (
  `sjpinglunId` int(11) NOT NULL AUTO_INCREMENT,
  `sjpinglunName` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjpinglunMark` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjpinglunDate` datetime NULL DEFAULT NULL,
  `sjpinglunDate1` datetime NULL DEFAULT NULL,
  `sjpinglunType` int(11) NULL DEFAULT NULL,
  `sjpinglunType1` int(11) NULL DEFAULT NULL,
  `sjpinglunImg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjpinglunImgName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuId` int(11) NULL DEFAULT NULL,
  `shujuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingId` int(11) NULL DEFAULT NULL,
  `sjleixingName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userId` int(11) NULL DEFAULT NULL,
  `userName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bumenId` int(11) NULL DEFAULT NULL,
  `bumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buyuanId` int(11) NULL DEFAULT NULL,
  `buyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yonghuId` int(11) NULL DEFAULT NULL,
  `yonghuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byumenId` int(11) NULL DEFAULT NULL,
  `byumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuyuanId` int(11) NULL DEFAULT NULL,
  `byuyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buzhiId` int(11) NULL DEFAULT NULL,
  `buzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `roleId` int(11) NULL DEFAULT NULL,
  `roleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuzhiId` int(11) NULL DEFAULT NULL,
  `byuzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yhroleId` int(11) NULL DEFAULT NULL,
  `yhroleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`sjpinglunId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_sjqita`  (
  `sjqitaId` int(11) NOT NULL AUTO_INCREMENT,
  `sjqitaName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjqitaMark` varchar(5255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjqitaMark1` varchar(5255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjqitaMark2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjqitaPhone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjqitaDizhi` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjqitaDate` datetime NULL DEFAULT NULL,
  `sjqitaDate1` datetime NULL DEFAULT NULL,
  `sjqitaType` int(11) NULL DEFAULT NULL,
  `sjqitaType1` int(11) NULL DEFAULT NULL,
  `sjqitaDouble` double NULL DEFAULT NULL,
  `sjqitaDouble1` double NULL DEFAULT NULL,
  PRIMARY KEY (`sjqitaId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_sjshaochu`  (
  `sjshaochuId` int(11) NOT NULL AUTO_INCREMENT,
  `sjshaochuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjshaochuMark` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `sjshaochuMark1` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjshaochuMark2` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjshaochuMark3` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjshaochuDate` datetime NULL DEFAULT NULL,
  `sjshaochuDate1` datetime NULL DEFAULT NULL,
  `sjshaochuZong` int(11) NULL DEFAULT NULL,
  `sjshaochuZong1` int(11) NULL DEFAULT NULL,
  `sjshaochuZong2` int(11) NULL DEFAULT NULL,
  `sjshaochuDouble` double NULL DEFAULT NULL,
  `sjshaochuDouble1` double NULL DEFAULT NULL,
  `sjshaochuDouble2` double NULL DEFAULT NULL,
  `sjshaochuType` int(11) NULL DEFAULT NULL,
  `sjshaochuType1` int(11) NULL DEFAULT NULL,
  `sjshaochuType2` int(11) NULL DEFAULT NULL,
  `sjqitaId` int(11) NULL DEFAULT NULL,
  `sjqitaName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjlaiyuanId` int(11) NULL DEFAULT NULL,
  `sjlaiyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjshaochuImg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjshaochuImgName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shujuId` int(11) NULL DEFAULT NULL,
  `shujuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjleixingId` int(11) NULL DEFAULT NULL,
  `sjleixingName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiId` int(11) NULL DEFAULT NULL,
  `sjxingtaiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userId` int(11) NULL DEFAULT NULL,
  `userName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bumenId` int(11) NULL DEFAULT NULL,
  `bumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buyuanId` int(11) NULL DEFAULT NULL,
  `buyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yonghuId` int(11) NULL DEFAULT NULL,
  `yonghuName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byumenId` int(11) NULL DEFAULT NULL,
  `byumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuyuanId` int(11) NULL DEFAULT NULL,
  `byuyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buzhiId` int(11) NULL DEFAULT NULL,
  `buzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `roleId` int(11) NULL DEFAULT NULL,
  `roleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `byuzhiId` int(11) NULL DEFAULT NULL,
  `byuzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `yhroleId` int(11) NULL DEFAULT NULL,
  `yhroleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`sjshaochuId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_sjxingtai`  (
  `sjxingtaiId` int(11) NOT NULL AUTO_INCREMENT,
  `sjxingtaiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiMark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiMark1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiMark2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiPhone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiDizhi` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sjxingtaiDate` datetime NULL DEFAULT NULL,
  `sjxingtaiDate1` datetime NULL DEFAULT NULL,
  `sjxingtaiType` int(11) NULL DEFAULT NULL,
  `sjxingtaiType1` int(11) NULL DEFAULT NULL,
  `sjxingtaiDouble` double NULL DEFAULT NULL,
  `sjxingtaiDouble1` double NULL DEFAULT NULL,
  PRIMARY KEY (`sjxingtaiId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_user`  (
  `userId` int(11) NOT NULL AUTO_INCREMENT,
  `userName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userPassword` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userXingming` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userSex` int(11) NULL DEFAULT NULL,
  `userAge` int(11) NULL DEFAULT NULL,
  `userMinzu` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userPhone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userMark` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userMark1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userMark2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userMark3` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userMark4` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userDate` datetime NULL DEFAULT NULL,
  `userDate1` datetime NULL DEFAULT NULL,
  `userDate2` datetime NULL DEFAULT NULL,
  `userType` int(11) NULL DEFAULT NULL,
  `userType1` int(11) NULL DEFAULT NULL,
  `userType2` int(11) NULL DEFAULT NULL,
  `userDouble` double NULL DEFAULT NULL,
  `userDouble1` double NULL DEFAULT NULL,
  `userDouble2` double NULL DEFAULT NULL,
  `userZong` int(11) NULL DEFAULT NULL,
  `userZong1` int(11) NULL DEFAULT NULL,
  `userZong2` int(11) NULL DEFAULT NULL,
  `userImg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userImgName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `roleId` int(11) NULL DEFAULT NULL,
  `roleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bumenId` int(11) NULL DEFAULT NULL,
  `bumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buyuanId` int(11) NULL DEFAULT NULL,
  `buyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buzhiId` int(11) NULL DEFAULT NULL,
  `buzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`userId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_uxinxi`  (
  `uxinxiId` int(11) NOT NULL AUTO_INCREMENT,
  `uxinxiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uxinxiMark` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uxinxiMark1` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uxinxiMark2` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uxinxiImg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uxinxiImgName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uxinxiDate` datetime NULL DEFAULT NULL,
  `uxinxiZong` int(11) NULL DEFAULT NULL,
  `uxinxiZong1` int(11) NULL DEFAULT NULL,
  `uxinxiZong2` int(11) NULL DEFAULT NULL,
  `uxinxiDouble` double NULL DEFAULT NULL,
  `uxinxiDouble1` double NULL DEFAULT NULL,
  `uxinxiDouble2` double NULL DEFAULT NULL,
  `uxinxiType` int(11) NULL DEFAULT NULL,
  `uxinxiType1` int(11) NULL DEFAULT NULL,
  `uxinxiType2` int(11) NULL DEFAULT NULL,
  `uxtypeId` int(11) NULL DEFAULT NULL,
  `uxtypeName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userId` int(11) NULL DEFAULT NULL,
  `userName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bumenId` int(11) NULL DEFAULT NULL,
  `bumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buyuanId` int(11) NULL DEFAULT NULL,
  `buyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buzhiId` int(11) NULL DEFAULT NULL,
  `buzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `roleId` int(11) NULL DEFAULT NULL,
  `roleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`uxinxiId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_uxtype`  (
  `uxtypeId` int(11) NOT NULL AUTO_INCREMENT,
  `uxtypeName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uxtypeMark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`uxtypeId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_uyijian`  (
  `uyijianId` int(11) NOT NULL AUTO_INCREMENT,
  `uyijianName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uyijianMark` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uyijianMark1` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uyijianMark2` varchar(2550) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uyijianImg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uyijianImgName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uyijianDate` datetime NULL DEFAULT NULL,
  `uyijianZong` int(11) NULL DEFAULT NULL,
  `uyijianZong1` int(11) NULL DEFAULT NULL,
  `uyijianZong2` int(11) NULL DEFAULT NULL,
  `uyijianDouble` double NULL DEFAULT NULL,
  `uyijianDouble1` double NULL DEFAULT NULL,
  `uyijianDouble2` double NULL DEFAULT NULL,
  `uyijianType` int(11) NULL DEFAULT NULL,
  `uyijianType1` int(11) NULL DEFAULT NULL,
  `uyijianType2` int(11) NULL DEFAULT NULL,
  `uxtypeId` int(11) NULL DEFAULT NULL,
  `uxtypeName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userId` int(11) NULL DEFAULT NULL,
  `userName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bumenId` int(11) NULL DEFAULT NULL,
  `bumenName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buyuanId` int(11) NULL DEFAULT NULL,
  `buyuanName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `buzhiId` int(11) NULL DEFAULT NULL,
  `buzhiName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `roleId` int(11) NULL DEFAULT NULL,
  `roleName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`uyijianId`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;