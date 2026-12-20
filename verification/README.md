# 有限域契约验证

- 实现提交 `119b185874d5b36c77ac637ee3557292aa20fd09`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K Vorbis 标识头校验器，验证 vorbis 签名、声道数、采样率与 2 的幂块尺寸关系(64<=bs0<=bs1<=8192)。
- [独立判据及枚举](model.k) 生成 6 个观察值，期望为真的有 1 个，为假的有 5 个。
- 输入边界为块尺寸(bs0,bs1)、声道数与头标志共 24 组 Vorbis 验证。
- 契约文件 SHA-256 为 `12ca2bae941c708a40611d3ab9288d90bc7e2d68004e6c1edc473e5c665e766b`。

## 结果

```text
states: 11 generated, 6 distinct, 0 left on queue, depth 2
actions (times enabled): Done=5 Evaluate=5
VERDICT: PASS
states: 13 generated, 7 distinct, 0 left on queue, depth 2
actions (times enabled): Done=6 Evaluate=6
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !audio_vorbis_core::valid_bs(req.bs0) || !audio_vorbis_core::valid_bs(req.bs1) || req.bs0 > req.bs1 {` 改为 `    if !audio_vorbis_core::valid_bs(req.bs0) || !audio_vorbis_core::valid_bs(req.bs1) {` 后，第 5 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
