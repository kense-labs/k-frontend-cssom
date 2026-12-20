# k-frontend-cssom

K1353 · 动态样式规则 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CSSOM 动态样式表规则插入器，校验插入索引 `[0, count]` 与规则大括号语法完整性并更新规则计数。

## 架构与安装

根门面 [`frontend_cssom.k`](frontend_cssom.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import frontend_cssom;`：

```sh
k add kense-labs/k-frontend-cssom --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](frontend_cssom.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：现有规则数、插入位置索引与规则语法样本共 36 组样式表插入验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
