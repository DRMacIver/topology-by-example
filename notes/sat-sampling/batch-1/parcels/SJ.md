# Parcel SJ: new spaces of `R2-J-locally-relatively-compact`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SJ` (Lean in `lean/TopologyByExample/Wip/SatSJ*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/R2-J-locally-relatively-compact.md` (the `.check.md` wins where they differ)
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

- **`sequence-line-preimage-in-beta-d`** (ledger `R2-J-locally-relatively-compact#6`; J "Space E" (line 117)): Space E: the preimage of the diagonal sequence line under the extension beta D -> one-point compactification (open in beta D, perfect onto the line).
  - Space E: the preimage of the diagonal sequence line under the extension beta D -> one-point compactification of D (open in beta D, perfect onto the line).
  - witnessed literals: basically-disconnected, ~cardinality-less-than-c, core-compact, ~countably-metacompact, ~countably-paracompact, extremally-disconnected, f-space, ~has-nontrivial-convergent-sequence, ~lindelof, locally-compact, locally-relatively-compact, ~metacompact, ~paracompact, ~pseudocompact, ~strongly-paracompact, t2, zero-dimensional
- **`khalimsky-omega-one-open`** (ledger `R2-J-locally-relatively-compact#8`; J "Space KL" (line 192)): Space KL: the Khalimsky topology on omega_1 (open subspace omega_1 of khalimsky-omega-one).
  - Khalimsky topology on omega_1 (open subspace omega_1 of khalimsky-omega-one, which is omega_1 + 1).
  - witnessed literals: connected, countably-compact, countably-metacompact, first-countable, ~hemicompact, ~lindelof, locally-relatively-compact, ~markov-menger, ~menger, pseudocompact, ~r0, scattered, ~sigma-compact, ~sigma-locally-compact, ~sigma-relatively-compact, strongly-connected, t0, ~t1, weakly-locally-compact

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
