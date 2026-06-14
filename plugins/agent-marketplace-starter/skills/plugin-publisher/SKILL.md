---
name: plugin-publisher
description: Use when preparing an agent plugin repository for release, checking marketplace metadata, or drafting publication steps.
---

# Plugin Publisher

Help the user prepare this plugin for distribution.

When invoked:

1. Inspect the plugin root and marketplace manifests.
2. Check that placeholder author, repository, privacy, and terms URLs have been replaced.
3. Confirm that skill descriptions explain when the skill should be used.
4. Recommend a release path for Codex and Claude Code.
5. Keep advice grounded in the files that exist in the repository.

If the user asks to add a feature, prefer creating or updating a focused skill under `skills/<skill-name>/SKILL.md`.
