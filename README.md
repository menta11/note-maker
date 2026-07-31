# Note Maker

从 Claude 对话中生成结构化笔记，保存到本地笔记仓库。

## 架构

在 Claude Code 对话中调用 `/note`，skill 会：

1. 分析当前对话内容（主题、决策、代码、关键点等）
2. 按统一模板生成结构化 Markdown 笔记
3. 保存到指定的笔记仓库目录

## 文件结构

```
~/.claude/
└── skills/
    └── note-maker/
        └── SKILL.md              ← Skill: /note
```

## 安装

```bash
git clone https://github.com/menta11/note-maker.git
cd note-maker
bash setup.sh
```

## 使用方法

在 Claude Code 对话中，当你想保存当前讨论的内容时，输入：

```
/note
```

Skill 会自动提取对话要点，生成结构化笔记并保存。

## 自定义

笔记输出目录在 `SKILL.md` 中配置，默认为 `user-note-file/`，可根据需要修改。

## 笔记模板

```markdown
# {标题}

> **日期**: {YYYY-MM-DD}
> **类型**: {学习总结 / 开发总结 / 问题讨论 / 方案设计}
> **标签**: {tag1, tag2, tag3}

---

## 背景

...

## 核心内容

...

## 关键结论

| 项目 | 说明 |
|------|------|

## 要点总结

- ...
```

## 许可
在 [MIT License](LICENSE) 下发布 — © 2026 刘孟涛
