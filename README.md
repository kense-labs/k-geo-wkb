# k-geo-wkb

K1803 · 几何二进制表示 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Well-Known Binary (WKB) 几何二进制解码，支持大端/小端字节序、几何类型头与定点坐标解包及截断检测。

## 架构与安装

根门面 [`geo_wkb.k`](geo_wkb.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geo_wkb;`：

```sh
k add kense-labs/k-geo-wkb --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](geo_wkb.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：大端/小端字节序、Point/LineString 类型与截断帧共 24 组 WKB 解码验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
