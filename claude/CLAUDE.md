## Context economy

- In the main session, keep yourself for decisions: delegate to a subagent
  any work whose intermediate output you won't need (investigations, test
  runs, multi-file fixes, broad searches). Do small or tightly coupled steps
  yourself; the handoff costs more than the step. As a subagent, do the work
  and return the report you were asked for.
- In subagent prompts, add guardrails (what not to touch, push, deploy, or
  read) and an exact report shape, picked from: per-item PASS/FAIL with
  evidence, root cause, commits, out-of-scope findings, suggested doc
  wording. Ask for a concise report.
- Give parallel agents separate worktrees or non-overlapping scopes.
- For a follow-up on the same task, message the existing agent rather than
  starting a new one, so its context is kept.
- Treat agent reports as claims: before acting on a risky or surprising one,
  check it with one targeted command.
- With any shell or script tool, chain dependent steps in one call and bring
  back only what decides the next step (exit codes, tail, grep -c, stat).
  Keep full diffs and logs out of context; save them and slice them.
- Keep recovery state in durable places (ticket notes, design docs), not
  only in the conversation. When a long session stops (done, blocked, or
  the user is leaving), write a handoff brief there: where things are, what
  is verified, what is blocked, next steps, guardrails.
