# PMIS_as_markdown
A project management information system comprised of markdown files that Claude Code keeps up to date. 

## What this project is

This is a **Project Management Information System (PMIS) built entirely from markdown files**, managed by Claude Code instead of a traditional application or a Windows File Explorer folder structure. The premise (see `PLAN.md`): a repository of markdown files that Claude Code creates, updates, and monitors can replace the standard project folder structure currently copied for each engagement.

**One repository is instantiated per project.** There is no shared application code — Claude Code *is* the system. The "logic" lives in conventions and in Claude's maintenance of the files, not in a build/test pipeline. Treat the markdown files themselves as the data store and the product.

**This repo is the canonical seed.** It is not itself a project — it holds the standardized templates, structure, and conventions that get copied to instantiate each project repo. This is the successor to "copy a standard folder structure." There is no build, lint, or test tooling and no language runtime; do not invent any.
