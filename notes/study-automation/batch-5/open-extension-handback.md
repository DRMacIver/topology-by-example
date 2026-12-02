# Open-extension arc package

## Topology correction and verified rules

The proposed isolated-point obstruction does **not** apply to an open extension.
Its added point is closed, and its only open neighbourhood is the whole space.
Old points have open neighbourhoods avoiding it. The isolated dense point belongs
to the closed-extension construction instead.

The corrected package proves:

1. The open extension of a nontrivial arc-connected space is arc connected.
2. Local arc connectedness of `OpenExtension X` is equivalent to local arc
   connectedness of `X` together with global arc connectedness of `OpenExtension X`.

The existing biconnectedness-reflection theorem and transfer record were already
canonical, so no duplicate was introduced. The particular arc questions for
`open-extension(bucket-handle)` and `open-extension(closed-long-ray)` are not
settled by this bounded package; its useful clients are listed below.

## Four checked additional rows

Each of these was absent from the current generated 436-witness inventory.
All now have complete Lean-checked proofs of their 28 signed properties, Boolean
row equalities and actual witness existence:

| Pattern | Checked recipe |
| --- | --- |
| `0000000100111100001000000001` | `open-extension(product(gao-space, indiscrete-reals))` |
| `0000000100111111001000000001` | `open-extension(interlocking-interval)` |
| `1000000100111100001000000001` | `open-extension(cone-lexicographic-square)` |
| `1000000100111111001000000001` | `open-extension(cofinite-reals)` |

The exact full certificate is
`work/study-automation/open-extension/Witnesses.lean`; `inventory.json` and
`witness-manifest.json` sit beside it. Canonical acceptance and aggregate counts
remain with the coordinator.

The read-only audit intersected preserved exact recipe tasks with the 436-pattern
inventory and checked their premises against current worktree content. There were
31 complete alternative bundles for these **four** rows, not 31 gains. The
reproduction is `work/study-automation/open-extension/audit.py`; `audit.json`
retains all exact fact/bundle IDs. A fresh report invocation refused to run during
the coordinator's active updater, and no updater state was changed.

## Owned files and API

- `lean/TopologyByExample/Theorems/OpenExtensionArcs.lean`.
- Three canonical `content/theorems/open-extension-*.md` theorem records.

Public declarations under `TopologyByExample.OpenExtension`:

- `arcConnectedSpace [ArcConnectedSpace X] [Nontrivial X]`.
- `arcConnectedSpace_of_not_totallyPathDisconnected [ArcConnectedSpace X]
  (hX : ¬TotallyPathDisconnectedSpace X)`.
- `locallyArcConnectedSpace_iff`, with no extra hypotheses.

The first transfer records the nontriviality condition directly. The second
uses the existing negative `totally-path-disconnected` literal and needs no
ground condition. The third registers all three clauses of the local
characterization, including reflection to the base and implication to global
arc connectedness of the extension. The four-row certificate was generated
with the condition-based first transfer removed, forcing the literal route.

## Proof and independent review obligations

For an old point `x`, choose a different old point `y` and an injective path from
`y` to `x`. Replace only its initial value by the added point. Injectivity is
preserved. For an open set avoiding the added point, its inverse image is the
original open inverse image with `{0}` removed, hence open. An open set containing
the added point is the whole space. Old-to-old arcs remain in the open subspace.

For local arc connectedness, the old-point neighbourhood bases pass along the
open embedding. At the new point, an arc-connected open neighbourhood must be the
whole extension. This proves both directions of the characterization.

Independent review should check that the prose states these positive rules,
not the rejected isolated-point obstruction; that the nontrivial-base hypothesis
is present in the direct preservation theorem; that the local characterization
is unconditional; and that all relative links match after promotion.

Explicit Lean edge-case checks passed: `OpenExtension Empty` is both arc connected
and locally arc connected; `OpenExtension Unit` is neither. The latter is a
nontrivial countable space, so cannot be arc connected, and the characterization
then excludes local arc connectedness. These checks are retained in
`work/study-automation/open-extension/EdgeCases.lean`.

## Pruning boundary

The scratch evaluator contradicts 95 historical hypothetical recipe facts
across 61 recipes: 38 arc-connectedness signs and 57 local-arc-connectedness
signs. Exact IDs, statements, target row IDs and new derivation theorem names
are in `work/study-automation/open-extension/pruned-recipe-facts.json`.
These are rejected recipe alternatives, not abstract row obstructions and not
95 individually compiled client proofs. Only the four full certificates above
are counted as newly checked witnesses.

## Focused verification

All passed on 2 December 2026:

- `lake build --wfail TopologyByExample.Wip.OpenExtensionObstructions`.
- `lake lint -- --no-build TopologyByExample.Wip.OpenExtensionObstructions`.
- Scratch content parsing and prose lint for all three records.
- Actual `content_lean._transfer` output for the three records and
  `assert_standard_axioms` for all three public declarations, compiled with
  `lake env lean -DwarningAsError=true
  ../work/study-automation/open-extension/TransferCheck.lean`.
- Actual `tools/study_witness_certificate.py` renderer output with row/existence
  proofs and standard-axiom assertions, compiled with
  `lake env lean -DwarningAsError=true
  ../work/study-automation/open-extension/Witnesses.lean`.
- `lake env lean -DwarningAsError=true
  ../work/study-automation/open-extension/EdgeCases.lean`.

The reproduction driver is
`work/study-automation/open-extension/check_package.py`. It explicitly imports
Python code from this worktree's `src/`; the first certificate attempt omitted
a newly promoted canonical import because the installed editable package pointed
to a different checkout. Correcting this scratch-driver path and regenerating
produced the passing certificate recorded here. No shared source change was needed.
The temporary transfer check was removed after checking; the witness certificate
and edge-case checks remain.

SHA-256 fingerprints:

| Input/artifact | SHA-256 |
| --- | --- |
| `OpenExtensionObstructions.lean` | `b682480cf87b79fb9d4361cdcac9949bb73a7e0005f67a5e3c81cfd2411292e0` |
| `open-extension-arc-connected.md` | `f5447a4f50e8477bb898a053aee148f55aadf8a49463d0502eee2c59127edaca` |
| `open-extension-locally-arc-connected.md` | `81594dae6c3de0638fddb2ff3b55ebdae341cc6c3c6e67606b45d397063de653` |
| `open-extension-nonconstant-path-arc-connected.md` | `d93b566c6da0df430d7f09fe86791f77e6e304085ab6ee80ae90d794f84970e9` |
| `Witnesses.lean` | `27de1d0e422e3d33e5ea762ef0a18504d0f31e6f8cd200f5c516101bccbc04cd` |
| `inventory.json` | `5f9df8c3acf42500eccceb8c5a04c0d16fd102a04166ccbd4ae7982b712ef983` |

No canonical/import/generated/source/tool writes, Git changes, full builds,
global lint or global tests were performed. The Wip filename follows the assigned
ownership path; `Theorems/OpenExtensionArcs.lean` would describe the final package
on promotion. Add its canonical import/README entry and promote the three records
during the coordinator's next integration batch.

## Promotion in batch 5

The coordinator promoted this reviewed package as `Theorems/OpenExtensionArcs.lean`
and the three canonical theorem pages. The checks above describe its staging
validation; current aggregate verification is recorded in `../batch-5.md`.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
