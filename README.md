# 课程报告 Typst 模板

模板的排版设置、封面、目录、章节分页、题注、公式编号和页码规则参考 `/home/jyi/课程实验报告.typ`。正文改为可替换的示例内容，封面校徽取自参考报告 PDF。

1. 修改 `report.typ` 顶部 `info` 中的信息。
2. 替换摘要、关键词和正文示例；根据需要增删章节、图表和附录。
3. 在本目录运行 `typst compile report.typ` 生成 PDF，或运行 `typst watch report.typ` 自动重新编译。

参考文件使用 Times New Roman、SimSun（宋体）和 SimHei（黑体）；请在本机安装这些字体，以获得一致的版式。通过 `typst fonts` 可以查看可用字体。缺少 SimHei 时 Typst 会使用后备字体，显示效果可能不同。插图放入 `assets` 目录，正文包含插图示例。
