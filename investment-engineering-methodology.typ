#import "@preview/touying:0.8.0": config-common, config-info, themes
#import themes.stargazer: focus-slide, stargazer-theme, tblock, title-slide
#import "@preview/fletcher:0.5.8": diagram, edge, node

#show: stargazer-theme.with(
  config-common(new-section-slide-fn: none, breakable: false, detect-overflow: true),
  config-info(
    title: [投资工程化],
    subtitle: [用工程思维打造“工业级”投资],
    author: [Cheng],
    date: [2025-12],
  ),
)
#set document(title: "用工程思维打造“工业级”投资", author: "徐成")
#set text(font: "Microsoft YaHei", lang: "zh", region: "CN")
#show figure.where(kind: table): set figure.caption(position: top)

#let box-style = (
  fill: luma(96%),
  stroke: 0.75pt + luma(76%),
  radius: 4pt,
  inset: (x: 12pt, y: 7pt),
)

#let example-box = box.with(..box-style)

#let flowchart = diagram.with(
  node-stroke: 1pt + gray,
  node-corner-radius: 3pt,
  node-inset: 8pt,
)

#title-slide()

== 目录

+ #link(<investment-engineering>)[投资工程化]
+ #link(<discretionary-strategies>)[主观投资策略]
+ #link(<quantitative-strategies>)[量化投资策略]

= 投资工程化

== 投资工程化：两条总纲领 <investment-engineering>

投资工程化，就是将投资从依赖于经验和直觉的“小作坊”，升级为可验证、可复用、可迭代的“现代工程系统”。

#tblock(title: [基于逻辑、数据、模型，研发投资策略])[
  将投资逻辑转化为可检验的假设，用数据建模、回测验证来进行证实、证伪。
]

#tblock(title: [基于投资目标、产品定位，适配相应的投资策略])[
  明确收益目标、波动约束和投资范围，再从策略库中选配相应投资策略。
]

== 策略研发与产品适配

#align(center, text(0.75em, flowchart(
  spacing: (24pt, 48pt),
  node((0, 0), [*策略研发* \ 流水线], stroke: none, inset: 0pt),
  node((1, 0), [投资逻辑]),
  node((2, 0), [数据与模型]),
  node((3, 0), [回测验证]),
  node((4, 0), [结构化策略库]),
  edge((1, 0), (2, 0), "->"),
  edge((2, 0), (3, 0), "->"),
  edge((3, 0), (4, 0), "->"),

  node((0, 1), [*产品适配* \ 流水线], stroke: none, inset: 0pt),
  node((1, 1), [投资目标与 \ 产品定位]),
  node((2, 1), [策略匹配]),
  node((3, 1), [
    *风格化基金产品矩阵* \
    中波／低波 \
    价值／股息／成长 \
    股票／ETF／转债
  ]),
  node((4, 1), [实盘监控]),
  edge((1, 1), (2, 1), "->"),
  edge((2, 1), (3, 1), "->"),
  edge((3, 1), (4, 1), "->"),
  edge((4, 0), (4, 0.38), (2, 0.38), (2, 1), "->"),
)))

== 工程目标

#list(
  [可复用——工作越做越少],
  [可证伪——运用历史数据验证规律是否存在、是否稳健],
  [可迭代——在实践中不断迭代，跟随市场演进],
)

= 主观投资策略

== 主观投资策略 <discretionary-strategies>

以*价值型策略*为核心策略，成长型策略作为辅助

#tblock(title: [主观策略框架])[
  #list(
    [均衡价值策略:中收益、中波动],
    [深度价值策略：中低收益、中低波动],
  )
]

== 主观投资方法论：四个层面

将工程领域的系统化拆解、流程化执行、量化验证、迭代优化等方法，应用于投资策略构建、风险控制、交易执行等环节。

#figure(
  table(
    columns: (auto, 1fr),
    align: left,
    table.header([*层次*], [*目标*]),
    [研究层面], [建立“标准化研究地图”、“假设驱动研究框架”],
    [决策层面], [打造“投资检查清单”、“决策触发器”],
    [组合层面], [实施“风险预算”、“纪律施工”],
    [学习与进化层面], [建立“投资案例库”、“工程日志”],
  ),
  caption: [主观投资方法论],
  numbering: none,
) <engineering-investment>

== 研究层面：标准化研究地图

*固化个人的分析框架与流程步骤*

#tblock(title: [长期空间 #h(1em) 企业能创造多少价值？])[
  不仅仅停留在“赛道很大”，而是形成巨大的潜在市场、良好的商业模式、可持续的竞争壁垒的连续解释。
]

#tblock(title: [短期景气度 #h(1em) 经营数据能否验证长期逻辑？])[
  短期景气度的作用，在于对长期假设的验证、修正、破坏。
]

#tblock(title: [估值 #h(1em) 当前价格已反映多少预期？])[
  综合地建立估值概念，从生意的角度考虑，这个企业到底值多少钱；而不是机械地套用PE等指标。
]

== 研究层面：假设驱动研究框架

*研究的核心是对假设的证实或证伪*

将研究结论建立在少数几个核心假设上（如未来三年营收增长率、利润率变化、竞争格局），并在模型中标注其敏感度。

#list(
  [一页纸清晰展示：核心论点、关键假设、主要风险、估值锚点，便于跟踪复盘。],
  [研究深度体现为对这些核心假设的验证强度和置信度。],
)

== 决策层面:投资检查清单

*强制使用检查清单*

#list(
  [在关键决策点（如买入前），强制自己依据清单逐项核对（如：安全边际是否充足？护城河是否三年内稳固？估值假设是否保守？），避免因过度关注亮点而遗漏重大缺陷。],
  [引入个人“压力测试”环节：在做出重大决策前，强制自己进行反向思考或极端情境模拟（如“如果我的核心假设错了，会怎样？”），系统性地审视逻辑的脆弱环节。],
)

== 决策层面:决策触发器

*设定明确的“决策触发器”*

#list(
  [买入、持有、卖出、减持等决策，必须与事先设定的条件明确挂钩（例如：“当动态PE超过XX倍时启动减持”、“景气度转向”、“竞争格局恶化”），而非仅凭“感觉变了”。],
)

== 组合层面:实施“风险预算”

*风险预算管理*

#list(
  [明确组合在个股、行业、风格因子上的最大风险敞口容忍度，并据此逆向控制仓位。仓位大小应与研究的深度和置信度严格匹配。],
)

== 进化层面：建立“投资案例库”

*建立“投资案例库”*

#list(
  [详细记录每笔重大投资的决策依据、核心假设、以及事后的市场验证路径。无论盈亏，均进行结构化复盘，归因于“逻辑对错”或“运气好坏”。],
  [系统性地总结自己反复犯错的类型（如：对管理层判断过于乐观、忽视行业技术变革、顶部追高），并针对性地在检查清单中增加防范条目。],
)

== 均衡价值策略：“三层滤网”体系

#text(18.5pt)[
  “三层滤网”价值勘探体系：一层滤风险，二层选精英，三层辨节奏。

  #tblock(title: [第一层:安全边际])[
    #list(
      [通过估值倍数、重置成本、私有化价值等多维度测算，用7毛钱买1块钱的东西],
      [先求不败，而后求胜],
    )
  ]

  #tblock(title: [第二层:公司质地])[
    #list(
      [引入 “经济护城河四要素”分析模型（无形资产、成本优势、网络效应、转换成本）],
      [与优秀的企业为伍，投资企业长期创造现金流的能力],
    )
  ]

  #tblock(title: [第三层:景气趋势])[
    #list(
      [关注企业盈利能力和运营效率可能发生的、未被市场充分预期的积极变化],
      [踩准企业价值释放的节拍],
    )
  ]
]

== 深度价值策略：全资产负债表深度挖掘

像选债券一样选股票。

#tblock(title: [以债权人视角审视财务健康度])[
  #list([稳定的自由现金流], [健康的资产负债关系])
]

#tblock(title: [以股权人视角审视安全边际])[
  #list([持续创造价值的业务能力], [较低的估值、良好的分红回报])
]

== 成长股投资策略：宏大叙事下的微观支撑

#tblock(title: [宏大叙事])[
  #list(
    [关注国家战略、产业政策、技术趋势等因素],
    [识别未来可能成为“新经济”的行业和企业],
  )
]

#tblock(title: [微观支撑])[
  #list([有业绩，看2年+的行情周期], [无业绩，看2个季度的行情周期])
]

#tblock(title: [拐点识别])[
  #list(
    [市场见顶总是领先行业见顶，关注行业增速高点的出现],
    [技术分析，对市场走势行为的把握],
  )
]

= 量化投资策略

== 多因子选股策略框架 <quantitative-strategies>

#text(22pt)[
  基于系统化、纪律化的方法，从多维度捕捉超额收益（Alpha）。

  #tblock(title: [基本面量化])[
    #list(
      [基本面因子：Value因子、Growth因子、Efficiency因子、Health因子、Dividend因子等],
      [量价因子：统计量化],
      [因子合成：加权合成、机器学习等],
    )
  ]

  #figure(
    text(0.9em, flowchart(
      spacing: (28pt, 24pt),
      node((0, 0), [候选因子]),
      node((1, 0), [因子筛选]),
      node((2, 0), [因子合成]),
      node((3, 0), [多因子模型]),
      node((4, 0), [投资组合]),
      node((4, 1), [风控与交易], stroke: none),
      edge((0, 0), (1, 0), "->"),
      edge((1, 0), (2, 0), "->"),
      edge((2, 0), (3, 0), "->"),
      edge((3, 0), (4, 0), "->"),
      edge((4, 1), (4, 0), "->"),
    )),
    caption: [多因子投资流程],
    numbering: none,
  ) <factor-schedule>
]

== 主观策略的量化实践

- 基本面逻辑驱动，将传统基本面分析转化成可回测的量化模型

#stack(
  dir: ttb,
  spacing: 0.45em,
  example-box[重资产企业：资本开支周期结束，FCFF改善],
  example-box[预售型企业：预收款景气度],
  example-box[其他idea],
)

#focus-slide[谢谢]
