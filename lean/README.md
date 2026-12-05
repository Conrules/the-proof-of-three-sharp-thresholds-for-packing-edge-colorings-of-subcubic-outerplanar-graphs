# Li–Li–Liu 三个打包边染色问题的 Lean 形式化

入口为 LiLiLiu.lean。LiLiLiu/Audit.lean 核验三个精确阈值 5、4、5。证书已编码在 Lean 源码中。分卷包含本地工程的全部 Lean 模块，包括主入口之外的复算模块。

下载并把所有独立 ZIP 解压到本目录，保留目录层级。解压后，LiLiLiu.lean 和 LiLiLiu/ 目录同级。

- [lean-source-01.zip](lean-source-01.zip)
- [lean-source-02.zip](lean-source-02.zip)
- [lean-source-03.zip](lean-source-03.zip)
- [lean-source-04.zip](lean-source-04.zip)
- [lean-source-05.zip](lean-source-05.zip)


## 构建与审计

在本目录使用 Lean 4.33.1 和锁定的 Mathlib 依赖。

~~~sh
lake exe cache get
lake build LiLiLiu +LiLiLiu.ParabolicDrawing
lake env lean LiLiLiu/Audit.lean
~~~


辅助审计源码位于 scripts/。上面的主审计使用 ZIP 中随附的 Lean 证书。针对独立搜索日志的部分脚本另需对应的原始数据。
