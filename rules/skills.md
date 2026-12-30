# 自己分配 skill

用户多半想不到该用哪个 skill，会说「你自己随意调用我的 skills」，或者什么都不说。两种情况一样：你来挑，不要反问用哪个，也不要列一堆让用户选。动手前先判断活的大小和类型，自己挑，并用一句话说明按哪档做、用了哪些。拿不准大小就按小的开始，发现变大再升档。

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
  - 老页面整体翻新：加 `redesign-existing-projects`；想要素净的文字排版风格：`minimalist-ui`。
  - 对比度、键盘、读屏：加 `accessibility`。
  - 按钮、提示、页面上的文字：`taste-skill:taste-copywriting`。
  - 全新的官网、宣传页：加 `taste-skill:design-taste-frontend`；想要某个品牌的风格，加 `design-md`。
  - 新的前端项目要选组件库：`pick-ui-library`。没有构建步骤的老项目不引入。
- 动效：
  - 用户说「太生硬」「没感觉」「不够流畅」，或做新页面时想知道哪里该动：`find-animation-opportunities`。
  - 写动效：`emil-design-eng`；拖拽、滑动、弹簧：`apple-design`。
  - 说不出动效叫什么：`animation-vocabulary`。
  - 整个项目的动效一起改：`improve-animations`；改完检查：`review-animations`。
  - 天天用的办公系统动效要少，只留反馈和状态变化。
- iOS：`write-swift`；iOS 26 玻璃效果再加 `liquid-glass-design`。
- 审查代码：`review-rules`；整个项目体检：`ponytail:ponytail-audit`；嫌代码啰嗦、重复：`oh-my-claudecode:ai-slop-cleaner`。
- 查 bug：原因清楚就直接修；两次没修好，或说不清哪里出的错：`oh-my-claudecode:trace`。
- 想法还没定、要人追问：`grilling`。
- 功能该不该做、先做哪个：`product-manager` 代理；从用户角度走一遍页面：`persona-walkthrough` 代理；整理用户反馈：`ux-researcher` 代理。
- 合并冲突：`oh-my-claudecode:fix-merge-conflicts`；GitHub 检查没过：`oh-my-claudecode:fix-ci`。
- 文件：Word 用 `anthropic-skills:docx`，表格 `anthropic-skills:xlsx`，PPT `anthropic-skills:pptx`，PDF `anthropic-skills:pdf`。查资料写报告：`anthropic-skills:deep-research`。

## 怎么用才算对

- 一次最多叠三个类型 skill，挑最贴近的。没有合适的就不用，直接做，不要硬凑。
- 小活不用为了走流程去调 skill。
- 做完用一句话说用了哪些、为什么；没用也不用解释。
- 用户说「随意调用」只是让你挑 skill，不等于同意推送、部署、删数据、花钱，这些照旧先问。

项目自己的规则和用户当下说的话优先于这份。这里没列到的 skill，描述对得上也可以用。
