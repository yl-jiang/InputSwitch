# 当前开发状态

- 状态：0.1.7（build 8）已完成并发布，代码、GitHub Release、README、官网和 DMG 下载信息保持一致。
- 目标：支持逐条启停输入法规则，统一规则页与统计页的原生 macOS 视觉样式，并保留热力图全部月份且避免标签重叠。
- 已完成：`Rule` 新增默认启用的 `isEnabled`，兼容旧数据并持久化；禁用规则不触发切换；规则页新增“生效状态”列；两页复用 `CardView` 与相同页边距；月份标签按每月实际覆盖列居中，不省略任何月份；官网说明、截图和下载链接同步至 0.1.7。
- 关键位置：`Rule.swift`、`SwitchDecision.swift`、`SwitchCoordinator.swift`、`RulesViewController.swift`、`RuleEditorViewController.swift`、`StatisticsViewController.swift`、`ContributionHeatmapView.swift`。
- 验证：`make test` 23 项通过；`make build` 通过；实际界面检查规则页与最近一年统计页；2026 自然年 12 个月布局计算通过；DMG 校验和、SHA-256、挂载检查、版本号及 ad-hoc 签名验证通过。
- 下一步：无。后续改动按 `RULES.md` 同步提交并推送 GitHub、发布 DMG、更新 README 和官网。
- 恢复命令：`make test && make build && open dist/InputSwitch.app`。
