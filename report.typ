// 使用 UTF-8 保存。编译命令：typst compile report.typ report.pdf
// 封面布局参考 MachineVision_AI/hw02_Low_Vision/report/report.tex。
#let info = (
  title: "报告中文标题",
  title-en: "English Title of the Report",
  semester: "请填写",
  name: "名字",
  student-id: "",
  course: "智能信息处理",
  course-code: "请填写",
  supervisor: "请填写",
  date: "请填写日期",
  college: "民航学院",
)

// Tinymist 的 TeX/Markdown 转换使用 x-target=md，并在容器中求值正文。
// document/page 只用于正常PDF排版，不能进入此转换容器。
#let markup-export = sys.inputs.at("x-target", default: "pdf") != "pdf"
#set document(title: info.title, author: info.name) if not markup-export
#set page(
  paper: "a4",
  margin: (left: 2.8cm, right: 2.8cm, top: 2.5cm, bottom: 2.5cm),
  numbering: none,
) if not markup-export
#show link: it => if markup-export { it.body } else { it }
// LaTeX 的 12 TeX pt 约为 11.955 PDF pt；原 PDF 的正文基线间距实测为 19.502 pt。
// Typst 的 leading 表示字框之间的空隙，不能直接把 linespread(1.35) 当作 leading。
#let body-size = 12pt * 72 / 72.27
#let baseline-step = 19.502pt
#set text(
  font: ("Times New Roman", "SimSun"),
  size: body-size,
  top-edge: 0.88em,
  bottom-edge: -0.12em,
  lang: "zh",
  region: "CN",
)
#set par(
  justify: true,
  first-line-indent: (amount: 2em, all: true),
  leading: baseline-step - body-size,
  spacing: baseline-step - body-size,
)
#set heading(numbering: "1.1.1", outlined: true)
#show heading.where(level: 1): set text(font: "SimHei", size: 14pt, weight: "regular")
#show heading.where(level: 2): set text(font: "SimHei", size: body-size, weight: "regular")
#show heading.where(level: 3): set text(font: "SimHei", size: body-size, weight: "regular")
// 标题前后留白参照原 PDF；标题下接正文约为 27.23 pt 的基线距离。
#show heading.where(level: 1): set block(above: 30pt, below: 20.9pt)
#show heading.where(level: 2): set block(above: 24.3pt, below: 15.277pt)
#show heading.where(level: 3): set block(above: 24.3pt, below: 15.277pt)
#set outline(depth: 4)
#set figure(gap: 0.65em)
#show figure.caption: set text(size: 10.5pt)
#show figure.caption: set par(first-line-indent: 0pt, leading: 0.4em, spacing: 0pt)
#show figure: set block(above: 0.8em, below: 0.8em)
#set math.equation(numbering: "(1)")

// 封面。修改 info.title 即可替换报告题目。
#align(center)[
  #v(1cm)
  #image("assets/university-logo.jpg", width: 5cm)
  #v(0.3cm)
  #text(font: "SimHei", size: 22pt, info.title)
  #v(0.3cm)
  #text(size: 16pt, info.title-en)
]
#v(1fr)

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 14pt)
  #table(
    columns: (0.5fr, 1.5fr),
    align: (right, left),
    stroke: none,
    inset: (x: 0pt, y: 8pt),
    column-gutter: 0.5cm,
    [#text(font: "SimHei")[学　　院：]], [#info.college],
    [#text(font: "SimHei")[姓　　名：]], [#info.name],
    [#text(font: "SimHei")[学　　号：]], [#info.student-id],
    [#text(font: "SimHei")[课　　程：]], [#info.course],
    [#text(font: "SimHei")[课程代码：]], [#info.course-code],
    [#text(font: "SimHei")[学　　期：]], [#info.semester],
    [#text(font: "SimHei")[指导教师：]], [#info.supervisor],
  )
]

#v(1fr)
#align(center, text(size: 14pt, info.date))
#pagebreak()

// 摘要与目录使用大写罗马页码。
#set page(numbering: "I", number-align: center) if not markup-export
#counter(page).update(1)
#heading(outlined: false, numbering: none)[摘要]
在此填写摘要，简要介绍研究背景、方法、主要工作和结论。
#par(first-line-indent: 0pt)[*关键词：*关键词一；关键词二；关键词三。]
#pagebreak()
#{
  set par(leading: 4pt, spacing: 1pt)
  show outline.entry: set block(spacing: 4.5pt)
  outline(title: [目录])
}
#pagebreak()

// 正文重新从阿拉伯数字 1 开始编号。
#set page(numbering: "1", number-align: center) if not markup-export
#counter(page).update(1)
// 各章从新的一页开始。
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  it
}
// 表格题注位于表格上方，图片题注默认位于下方。
#show figure.where(kind: table): set figure.caption(position: top)

= 引言

== 研究背景

在此介绍研究背景、问题及其意义。

== 研究目标与内容

在此说明研究目标、主要内容及报告结构。

= 方法与实验设计

== 数据与预处理

在此介绍数据来源、数据特征和预处理过程。

== 方法设计

在此介绍所采用的方法、模型或算法。公式示例如下：

$ "MSE" = 1/n sum_(i=1)^n (y_i - hat(y)_i)^2 $ <eq-mse>

其中，$y_i$ 为真实值，$hat(y)_i$ 为预测值，$n$ 为样本数量。

= 结果与分析

== 实验设置

在此说明实验环境、参数设置和评价指标。

== 实验结果

在此展示并分析实验结果。表格示例如下：

#figure(
  {
    set text(size: 10pt)
    set par(first-line-indent: 0pt)
    table(
      columns: (1fr, 1fr, 1fr),
      align: center,
      stroke: none,
      inset: (x: 3pt, y: 7pt),
      table.hline(stroke: 0.8pt),
      table.header([方法], [指标一], [指标二]),
      table.hline(stroke: 0.5pt),
      [方法 A], [待填写], [待填写],
      [方法 B], [待填写], [待填写],
      table.hline(stroke: 0.8pt),
    )
  },
  kind: table,
  caption: [实验结果示例。],
) <tab-results>

// 插图示例：将图片放入 assets 后取消注释，并修改路径。
// #figure(image("assets/example.png", width: 80%), caption: [图片说明。])

= 总结与展望

== 工作总结

在此总结报告的主要工作及结论。

== 不足与展望

在此说明研究的局限和未来改进方向。

// 如需参考文献，可在此添加 bibliography，或手动列出文献。
// 附录使用小写字母页码，标题不编号，与参考文件一致。
#pagebreak(weak: true)
#set page(numbering: "a", number-align: center) if not markup-export
#counter(page).update(1)
#heading(level: 1, numbering: none)[附录：实验环境与代码说明]

1. 实验环境：请填写。
2. 依赖库：请填写。
3. 提交代码与复现方法：请填写。
