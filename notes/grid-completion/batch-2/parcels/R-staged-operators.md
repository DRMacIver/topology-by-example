# Parcel R: operators in the staged theory

Brief for one agent. Size: **small**. Depends on: nothing. **Starts at once.** Parcel T1 needs it to stage the
new operator `open-extension`; parcel S3 needs it to check the two open-extension rows before T1 is
promoted.

Read: `CLAUDE.md`; `content/README.md` ("Adding a space", step 4: staged theory); `src/topology_by_example/staging.py`
(`THEORY_KINDS`, `staged_theory`, `add_staged_theory`, `check`, `promote`); the staging tests in `tests/`.
Names: the **open extension** is book Example 16 (a new point whose only neighbourhood is the whole space);
the repository is mid-rename, see `notes/grid-completion/batch-2/research.md`, top.

## The problem

`staging/theory/<parcel>/` may hold `properties/` and `theorems/` (and `conditions.yaml`), not `operators/`
(`staging.THEORY_KINDS`). A staged space whose construction uses a staged operator therefore cannot load in
`new_space.py --check` or `remaining`.

## What to do

1. Add `operators` to the staged theory kinds: `staged_theory` collects `operators/*.md`, `add_staged_theory`
   copies them into the temporary content, and the "unexpected entry" message lists `operators/`.
2. `--promote` of a space whose construction uses a staged operator: warn, as it already does for staged
   theorems the row uses (the integrator promotes the operator first).
3. Tests: a fixture parcel with a staged unary operator, a staged transfer theorem for it and a staged space
   built by it: `--check` passes and `remaining` reports the row.
4. Docs: `content/README.md` ("Adding a space", step 4) one clause; nothing else.

You may edit `src/topology_by_example/staging.py`, `tests/` and that sentence of `content/README.md` (this
parcel's exception to "never edit content/": the README is documentation, not content records).

## Working conditions

No commits (the coordinator commits); list every file changed. `uv run pytest tests/` must pass.

## Done when

The tests pass; hand back the behaviour change in two lines.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
