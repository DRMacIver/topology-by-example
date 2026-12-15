# Parcel SE: new spaces of `E-menger`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SE` (Lean in `lean/TopologyByExample/Wip/SatSE*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/E-menger.md` (the `.check.md` wins where they differ)
to witness a combination of properties. For each: define it in Lean (reusing library constructions — subtypes,
quotients, products, existing spaces — wherever the definition allows), prove the **witnessed literals** listed,
and stage the space with a value file for each literal our theorems do not derive from the others (`~p` = not p).
A partial profile is the goal: do not chase other properties. Do the spaces in order of ease and hand back
unfinished ones as clearly marked Wip with a note of where they stand; a space whose definition is in Lean with
only some literals proved is still worth staging with those values. If a space turns out to be homeomorphic to a
recorded one, or to be an operator expression over recorded spaces, do not add it: say so. Before staging, check
`content/spaces/` for an existing record of the same space under another name. The description on the space's
page is written to `content/STYLE.md`: what the space is, in our own words, nothing about the experiment, and no
claim that it is new.

Theorems staged by this batch (`staging/theory/sat-*/theorems/`, Lean in `lean/TopologyByExample/Wip/Sat*.lean`)
may be imported and used.

- **`menger-non-sigma-compact-real-set-size-d`** (ledger `E-menger#4`; E "menger + not-strategically-menger: space (ZFC)" (line 123)): ZFC Menger non-σ-compact set of reals of size 𝔡 (recorded theorem menger-not-hurewicz-real-example) with Theorem T.
  - A Menger, non-sigma-compact set of reals of cardinality d (ZFC), the set whose existence is the recorded theorem menger-not-hurewicz-real-example; no space record yet. (special-luzin-set also works under CH.)
  - witnessed literals: ~markov-menger, ~markov-rothberger, menger, metrizable, ~sigma-compact, ~sigma-relatively-compact, ~strategically-menger, ~strategically-rothberger
- **`fortissimo-two-to-c`** (ledger `E-menger#10`; E "rothberger + not-cardinality-c" (line 209)): Fortissimo space on a set of cardinality 2^𝔠 (ZFC); fortissimo-aleph-one under ¬CH, fortissimo-aleph-two under CH.
  - Fortissimo space on a set of cardinality 2^c (a further member of the fortissimo-spaces family; recorded members fortissimo-aleph-one / fortissimo-aleph-two give it under not-CH / CH respectively, but the ledger needs cardinality-c false in ZFC).
  - witnessed literals: ~cardinality-c, ~markov-menger, ~markov-rothberger, menger, rothberger, ~sigma-relatively-compact, strategically-rothberger

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
