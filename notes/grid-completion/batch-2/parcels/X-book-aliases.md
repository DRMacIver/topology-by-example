# Parcel X: book examples that are rows we already have

Brief for one agent. Size: **small** (five cross-ids, five sentences, at most two easy results). Depends on:
nothing. **Starts at once.**

Read: `CLAUDE.md` (homeomorphic spaces share a row); `content/README.md` ("Spaces": cross-ids, "Results",
"The grid rule": source comparison); `content/STYLE.md`; `data/crosswalks/steen-seebach--pi-base/spaces.yaml`
(the entries for #31, #58, #59, #102, #135); research §1.1 ("Cross-ids on existing rows").

## What to add (as proposed edits for the integrator: you do not edit `content/`)

| row | book examples | the homeomorphism | proved here? |
|---|---|---|---|
| `rationals` | #58 (evenly spaced integer topology), #59 (the p-adic topology on ℤ) | each is countable, metrizable and has no isolated point, so homeomorphic to ℚ (Sierpiński's theorem) | no (Sierpiński's theorem is not in Mathlib as far as I know: check `Mathlib` for a characterisation of ℚ; if present, a result) |
| `baire-space` | #31 (the irrationals), #102 (ℤ^ℤ) | the irrationals are homeomorphic to ℕ^ℕ (continued fractions, or the Alexandrov–Urysohn characterisation); ℤ^ℤ ≅ ℕ^ℕ since ℤ ≅ ℕ as discrete spaces | ℤ^ℤ ≅ ℕ^ℕ: yes, easy (a result); the irrationals: no unless Mathlib has it (check) |
| `discrete-naturals` | #135 (Sierpiński's metric space) | the book's metric induces the discrete topology on a countable set | yes if it is a few lines (a result); else a sentence |

For each: the cross-id (`steen-seebach` list), one sentence for the page's description saying that the book's
space is homeomorphic to this one and why (citing the theorem by name where it is not proved, with the
reference in `references` for the integrator to add), and a result where the table says so (Lean in
`Wip/BookAliases.lean`; the result records are for existing rows, which cannot be staged, so hand back each
record's full text for the integrator to add).

Check the source comparison for each: `uv run python -m topology_by_example.remaining <row>` does not show book
values for numbers not yet in its cross-ids, so compare by hand with `data/sources/steen-seebach-2e/charts/`
or ask the integrator to run `content check` after adding them. The research's own check found no
disagreement.

## Working conditions

No commits; no edits to `content/` (hand back the exact front-matter and prose changes); Lean only in your Wip
file, built alone; run the real generator on a scratch copy with your results added (see any space parcel's
working conditions for the procedure).

## Done when

The five proposed edits, the sentences and the results (with declarations) are handed back.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
