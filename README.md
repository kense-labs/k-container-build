# k-container-build

K0967 · 构建上下文打包 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

容器构建上下文打包器，校验相对路径无穿越（拒绝 .. 与绝对路径）、应用忽略规则并强制上下文总字节配额。

## 架构与安装

根门面 [`container_build.k`](container_build.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import container_build;`：

```sh
k add kense-labs/k-container-build --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](container_build.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：路径安全性、忽略标志、文件大小与上下文字节上限共 36 组打包验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
