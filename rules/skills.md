# 自己分配 skill

用户不会点名用哪个 skill。动手前先判断活的大小和类型，自己挑，并用一句话说明按哪档做、用了哪些。拿不准大小就按小的开始，发现变大再升档。

## 按大小

- **小**（改一处、原因清楚、一两个文件）：直接改，跑相关测试。不写计划，不派子代理。
- **中**（一个完整功能，动到几个文件）：先读相关代码，自己做完，再按 `review-rules` 查一遍。
- **大**（新系统，或几块能分开做的活，或动到数据结构、权限、金额的大范围改动）：
  1. 需求有会改变结果的空白，用 `grilling` 问清楚；没有就不问。
  2. 用 `oh-my-claudecode:plan` 出计划，用大白话给用户看，确认后再做。用户已经说「你自己安排」就不用等确认。
  3. 用 `oh-my-claudecode:execute` 做。能分开的部分按文件分给子代理，两个子代理不改同一个文件。这一档用户同意用子代理，不用再问。
  4. 另开一个没参与写的子代理，按 `review-rules` 审。
  5. 用 `oh-my-claudecode:verify` 验证，再汇报。

## 按类型（跟大小叠加，只用沾边的）

- 任何界面：`ui-rules`，跟别的界面 skill 冲突时以它为准。
  - 手机上用的网页：加 `mobile-native`。
  - 打磨细节：加 `make-interfaces-feel-better`。
  - 全新的官网、宣传页：加 `taste-skill:design-taste-frontend`；想要某个品牌的风格，加 `design-md`。
  - 新的前端项目要选组件库：`pick-ui-library`。没有构建步骤的老项目不引入。
- 动效：
  - 用户说「太生硬」「没感觉」「不够流畅」，或做新页面时想知道哪里该动：`find-animation-opportunities`。
  - 写动效：`emil-design-eng`；拖拽、滑动、弹簧：`apple-design`。
  - 说不出动效叫什么：`animation-vocabulary`。
  - 整个项目的动效一起改：`improve-animations`；改完检查：`review-animations`。
  - 天天用的办公系统动效要少，只留反馈和状态变化。
- iOS：`write-swift`；iOS 26 玻璃效果再加 `liquid-glass-design`。
- 审查代码：`review-rules`；整个项目体检：`ponytail:ponytail-audit`。

一次最多叠三个类型 skill，挑最贴近的。项目自己的规则和用户当下说的话优先于这份。
