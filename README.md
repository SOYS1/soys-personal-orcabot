# SOYS Personal OrcaBot

这是 soys 的 Orca bot 资料仓库，用来保存本机 bot 的人设、记忆、群聊协作规则、公司分工和 UI 风格。它不是程序源码仓库，而是一份“公司配置与风格档案”。

# 1. 项目简介

`soys-personal-orcabot` 是 soys 的个人 Orca bot 配置档案库。

它记录的不只是“有哪些 bot”，还包括：

- 每个 bot 是谁、负责什么、怎么说话；
- 群聊里谁主持、谁参与、如何 @ 接力；
- soys 的 UI 审美和公司视觉风格；
- 这些配置在 2026-12-22 前后的实际演进结果。

这个仓库的目的，是让 soys 的“公司”有一份可追溯、可备份、可恢复的设定档案。

![Moe Counter](https://count.getloli.com/@SOYS-personal-orcabot?name=SOYS-personal-orcabot&theme=cat-girls-yay&padding=7&offset=0&align=top&scale=1&pixelated=1&darkmode=auto)

# 2. 项目功能与效果

## 2.1 Bot 配置存档

[`bot/README.md`](bot/README.md) 说明 bot 文件夹中保存的内容。每个 bot 文件夹通常包含：

- [`SOUL.md`](bot/soys-prime-小助理/SOUL.md)：人设、工作方式、群聊规则、主持人规则。
- [`MEMORY.md`](bot/soys-prime-小助理/MEMORY.md)：长期记忆与老板习惯。
- [`AGENTS.md`](bot/soys-prime-小助理/AGENTS.md)：Orca 基础说明。
- [`bot.json`](bot/soys-prime-小助理/bot.json)：bot 身份、agent、头像等基础配置。

完整 bot 名册见 [`bot/roster.csv`](bot/roster.csv)。

公司当前包含：

- 小秘书： [`soys-prime-小助理`](bot/soys-prime-小助理/SOUL.md)
- 管理： [`项目经理·秦知微`](bot/项目经理·秦知微/SOUL.md)、[`产品经理·林知遥`](bot/产品经理·林知遥/SOUL.md)
- UI： [`UI视觉设计·苏晚晴`](bot/UI视觉设计·苏晚晴/SOUL.md)、[`UI实现落地·沈清禾`](bot/UI实现落地·沈清禾/SOUL.md)、[`UI交互验收·顾明岚`](bot/UI交互验收·顾明岚/SOUL.md)
- 研发： [`架构师·许景琛`](bot/架构师·许景琛/SOUL.md)、[`前端工程师·叶知秋`](bot/前端工程师·叶知秋/SOUL.md)、[`前端工程师·唐听澜`](bot/前端工程师·唐听澜/SOUL.md)、[`后端工程师·程砚秋`](bot/后端工程师·程砚秋/SOUL.md)、[`Windows客户端·温知夏`](bot/Windows客户端·温知夏/SOUL.md)、[`安卓工程师·林亦舟`](bot/安卓工程师·林亦舟/SOUL.md)
- 质量： [`测试工程师·宋知微`](bot/测试工程师·宋知微/SOUL.md)、[`验收员·陆清芷`](bot/验收员·陆清芷/SOUL.md)
- 支撑： [`运维与发布·江晚宁`](bot/运维与发布·江晚宁/SOUL.md)、[`技术写手·白芷宁`](bot/技术写手·白芷宁/SOUL.md)

## 2.2 群聊协作规则

[`group/CHAT_SETUP.md`](group/CHAT_SETUP.md) 记录当前群聊方案：少而精，只保留一个公司大群，不做日报刷屏。

[`group/RULES.md`](group/RULES.md) 记录核心规则：

- 老板不担任主持人，只给方向、粗略提示词和后期 UI/体验反馈。
- 小秘书负责理解老板的话、转达给对应 bot、汇总每轮结果并向老板核实；不亲自讨论或执行员工工作。
- 项目经理、产品经理、架构师分别负责进度、需求、技术主持。
- 没被 @ 的 bot 保持安静，被 @ 的 bot 回复，并可继续 @相关 bot 接力。
- 每次收口必须有结论、待办、负责人、风险或待确认事项。
- 正式 bot 才是讨论与执行者，子代理只是外包辅助；关键步骤不得外包。
- 没有老板明确确认，不执行删除、发布、授权、花钱等有后果操作。

公司大群成员与职责见 [`group/ROSTER.md`](group/ROSTER.md)。

## 2.3 UI 风格资料

[`group/UI_STYLE.md`](group/UI_STYLE.md) 记录 soys 的长期 UI 偏好：

- 奥罗金风格：浅色/骨白主体、深色结构、金色高亮、金+次要色作为能量色。
- 报纸/杂志风：偏文字类内容可点击、分栏、层级清楚、不过度整齐。
- 论坛类内容仍用经典论坛布局。
- 小组件：游戏类与功能类都可以，轻、稳、可点、可玩。

# 3. 部署与使用说明

这个仓库不是可执行程序，不需要编译或安装依赖。

## 3.1 查看文件

直接用浏览器或 Markdown 查看器打开仓库中的 Markdown 文件即可。

## 3.2 同步到 Orca bot

如需把本仓库的配置同步回 Orca bot：

1. 对照 [`bot/roster.csv`](bot/roster.csv) 找到对应 bot。
2. 将相应的 `SOUL.md`、`MEMORY.md` 等文件复制回本机 `~/.orca/bots/<bot-folder>/` 对应位置。
3. 修改后先观察实际表现。

# 4. 注意事项与待办

## 4.1 注意事项

- 本仓库包含 bot 设定与长期记忆，建议保持私有。
- 配置文件中的个人偏好、工作方式与规则可能与通用项目不同，不要直接当作标准模板复制到其他环境。
- bot 的 SOUL 和 MEMORY 是长期行为的依据，修改前应先确认是否会影响群聊、主持、UI 风格或安全边界。
- 群聊规则强调“少群、讨论、@接力”，不要轻易拆成大量群，也不要变成单向汇报场。
- 有后果操作仍需老板明确确认，即使 bot 配置里写了职责，也不能越权。

## 4.2 已知待办

- 群聊方案已收敛为一个公司大群，但实际运行效果仍需观察。
- 公司专属技能已建立：42 个随附 skill 保存在 [`skills/`](skills/)，按岗位分配见 [`group/SKILLS.md`](group/SKILLS.md)；其中 `soys-ui-style` 是按老板 UI 习惯生成的公司风格核心 skill。
- 自动化发言规则尚未正式创建；等群聊实际运行后再决定日报/周报是否必要。

---

## 开源协议与免责声明

- 开源协议：[`LICENSE`](LICENSE)
- 免责声明：[`DISCLAIMER.md`](DISCLAIMER.md)
