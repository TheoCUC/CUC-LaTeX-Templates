# 中国传媒大学硕士/博士学位论文（非官方模板）

该模板部分代码借鉴于清华大学学位论文项目代码[tuna/thuthesis](https://github.com/tuna/thuthesis)，在此基础上根据中国传媒大学学位论文（自然科学版）规范进行了简化和修改。

由于LaTeX与Word的差异，二者在排版格式上无法做到完全一致，且学位论文规范文件中也存在前后不一致的情况，建议谨慎使用该模板，并在必要时手动修改样式文档。

⚠️ 本模板制作未经过中国传媒大学官方授权，同学们在使用该模板完成学位论文前一定要自行仔细阅读学位论文规范，并咨询导师意见。最终可能需要向学院提交word版

⚠️ 因使用该模板导致的任何格式审查问题均与本人无关

本模板中默认的参考文献、个人简历部分占位文档使用了清华大学学位论文项目[tuna/thuthesis](https://github.com/tuna/thuthesis)中的原文，如有不妥可联系进行删除更换。

## 版式与声明页

正文采用中国传媒大学研究生院 2025 年 10 月自然科学版的版式。普通正文基线间距为 22 磅，双面排版时以整份 PDF 首页为右页。[研究生院编写规则](https://gs.cuc.edu.cn/2025/1029/c10144a261640/page.htm)

模板按附件 2 和附件 3.1 生成独创性声明、版权使用授权书和人工智能使用诚信声明，并预留作者与导师的签名和日期栏。在 `paper.tex` 按实际情况设置 `AIUsage = used` 或 `AIUsage = unused`。使用了人工智能时，在正文相应位置用 `\footnote` 注明，并在 `data/aiuse.tex` 逐项填写使用位置、工具及版本、过程与作用。使用和未使用两种模式均从中文摘要开始编罗马页码，目录不计入页码，正文在右页从 1 开始。

插图清单和附表清单按已有题注分别生成。按论文需要可省略清单。跨页表可用 `longtblr` 并根据表的表头行数设置 `rowhead`，续页会重复表号和表题，并标明「（续）」。

XeLaTeX 需要能读取 Times New Roman。中文正文使用随模板附带的宋体，黑体优先使用同目录的 `SimHei.ttf` 或系统黑体，也可使用 TeX Live 附带的 Fandol 黑体。

## 超链接

`paper.tex` 默认隐藏链接边框和颜色，目录、交叉引用和文献链接仍可点击。导言区也提供了显示边框和彩色文字的示例设置。

## 参考文献

正文使用 `\thesiscite{键}` 或 `\thesiscite[页码]{键}`，同时生成方括号上标和当页引文脚注。图表题注或标题中可使用 `\cite`。文后表按引用编号排列。官方文件 §3.2.1.2 和 §3.3.1.1 另有分类排序的表述。

默认使用 `BibLaTeX` ，后端默认为 `biber`。因此，带有参考文献的编译链为：`xelatex -> biber -> xelatex*2`。使用VS Code时，相关配置如下：

```json
"latex-workshop.latex.tools": [
        {
            "name": "xelatex",
            "command": "xelatex",
            "args": [
                "-synctex=1",
                "-interaction=nonstopmode",
                "-file-line-error",
                "%DOC%"
            ]
        },
        {
            "name": "biber",
            "command": "biber",
            "args": [
                "%DOCFILE%"
            ]
        },
    ],
    "latex-workshop.latex.recipes": [
        {
            "name": "xelatex",
            "tools": [
                "xelatex"
            ]
        },
        {
            "name": "biber",
            "tools": [
                "biber"
            ]
        },
        {
            "name": "xelatex->biber->xelatex->xelatex",
            "tools": [
                "xelatex",
                "biber",
                "xelatex",
                "xelatex",
            ]
        },
    ],
```

## 更新日志

### 2025 年 10 月自然科学版适配

以下条目链接定位到[研究生院发布的自然科学版 PDF][cuc-rules]，页码从 PDF 封面起算。[编译样稿](paper.pdf)

| 修订项 | 模板实现 | 对应规定 |
| --- | --- | --- |
| 封面 | 调整论文题目、信息栏和提交日期的字体与版式。非涉密论文的密级字段默认留空。 | [§3.1.1 封面][cuc-p5] · [§4.2 封面][cuc-p11] · [附件 1.1 封面样式][cuc-p14] |
| 同等学力封面 | 使用 `StudentID` 填写申请号，封面显示「申请号」并增设 `ApplicantUnit` 对应的「申请人单位」栏。 | [§3.1.1 封面][cuc-p5] · [附件 1.3 同等学力封面样式][cuc-p16] |
| 独创性声明与版权授权书 | 在同一页生成独创性声明和版权使用授权书，采用最新版文本，并为两份文书各留出作者、导师签名与日期栏。 | [§3.1.2 独创性声明与版权使用授权书][cuc-p5] · [附件 2 声明与授权书样式][cuc-p18] |
| AI 使用诚信声明 | 在摘要前生成与 `AIUsage` 对应的一份声明，预留作者、导师签名与日期栏。 | [§2.1 前置部分][cuc-p4] · [§3.1.3 人工智能使用诚信声明][cuc-p5] · [附件 3.1 诚信声明样式][cuc-p19] |
| AI 页内注释与附录 | 用说明性脚注标注 AI 辅助内容所在页。选择 `used` 时编入 `data/aiuse.tex`，供填写使用位置、工具及版本、过程和作用。 | [§3.2.1.2 注释][cuc-p7] · [§3.3.2 附录][cuc-p11] · [附件 3.2 使用声明样式][cuc-p20] |
| 页码与双面页眉 | 将封面和声明排在摘要前，模板从中文摘要开始编罗马页码。目录不占编号，正文从右页以 1 起排。左页页眉显示学校与学位，右页显示章名，页码居中置于页脚。 | [§3.2 主体部分][cuc-p6] · [§3.2.2.3 页码、页眉编写规则][cuc-p9] · [§4.1 页码][cuc-p11] |
| 目录排版 | 调整章级页码字号和目录标题下的留白。参照样张，下级条目逐级缩进。移除目录自列条目，使用 PDF 书签定位目录。 | [§4.4 目录][cuc-p12] · [附件 5 目录页示例][cuc-p22] |
| 摘要 | 更新样稿中的摘要字数说明和英文版式附件号。英文摘要的题名下空三行、`ABSTRACT` 下空两行、`KEYWORDS` 前空两行，关键词小写。 | [§3.1.4 摘要][cuc-p6] · [§4.3.2 英文摘要][cuc-p12] · [附件 4 英文摘要版式][cuc-p21] |
| 正文版式 | 正文用 A4 双面布局，左右边距 2.5 cm、上下边距 3.5 cm。正文小四号宋体、首行缩进两个汉字、两端对齐，采用规定建议的固定 22 磅行距。章、节采用阿拉伯数字分级编号。 | [§3.2.2.1 章节标号][cuc-p8] · [§4.5 正文标题][cuc-p12] · [§4.5 正文打印规格][cuc-p13] |
| 插图和附表清单 | 两份清单分别在有题注条目时生成，列出图表编号、题名和页码，位于目录之后。 | [§3.1.6 插图和附表清单][cuc-p6] |
| 图表题注与跨页续表 | 图题居中置于图下，表题居中置于表上，编号与题名间空一个汉字。`longtblr` 在续页重复表号和表题，添加「（续）」，并按 `rowhead` 设置重复表头。 | [§3.2.1.2 图、表与续表][cuc-p6] · [§3.2.2.2 图、表等标号][cuc-p9] |
| 引文和说明性脚注 | `\thesiscite` 同时生成右上角方括号编号和当页引文脚注，沿用全文的文献编号。说明性脚注使用圆括号编号，按页重编。 | [§3.2.1.2 引文标注与注释][cuc-p7] |
| 文末参考文献表 | 文献著录采用 GB/T 7714—2015，模板按引文编号汇总。规范同时列有按文献类别及作者姓名首字母排序的表述。 | [§3.2.1.2 引文标注][cuc-p7] · [§3.3.1.1 参考文献表][cuc-p9]（[续页][cuc-p10]） · [附件 6 著录示例][cuc-p23] |
| 样稿结构 | 以独立的绪论章开篇，补充结论章和无页码的空白封底。 | [§3.2.1.1 绪论][cuc-p6] · [§3.2.3 结论][cuc-p9] · [§2.3 结尾部分][cuc-p5] · [§4.1 页码][cuc-p11] |

### 2023.7.4

第一版。

[cuc-rules]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf
[cuc-p4]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=4
[cuc-p5]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=5
[cuc-p6]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=6
[cuc-p7]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=7
[cuc-p8]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=8
[cuc-p9]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=9
[cuc-p10]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=10
[cuc-p11]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=11
[cuc-p12]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=12
[cuc-p13]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=13
[cuc-p14]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=14
[cuc-p16]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=16
[cuc-p18]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=18
[cuc-p19]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=19
[cuc-p20]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=20
[cuc-p21]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=21
[cuc-p22]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=22
[cuc-p23]: https://gs.cuc.edu.cn/_upload/article/files/d9/60/59513901417e8e68e79fbc1b3ffd/f37ebe25-7ab1-43b5-94de-cc4bffc6d360.pdf#page=23
