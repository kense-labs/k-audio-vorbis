# k-audio-vorbis

K1547 · 开放音频流 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K Vorbis 标识头校验器，验证 vorbis 签名、声道数、采样率与 2 的幂块尺寸关系(64<=bs0<=bs1<=8192)。

## 架构与安装

根门面 [`audio_vorbis.k`](audio_vorbis.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import audio_vorbis;`：

```sh
k add kense-labs/k-audio-vorbis --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](audio_vorbis.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：块尺寸(bs0,bs1)、声道数与头标志共 24 组 Vorbis 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
