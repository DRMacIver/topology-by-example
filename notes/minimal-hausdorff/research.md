# Minimal Hausdorff identification and minimality

Status: complete, 2026-11-30. The owner requested proofs of the identification of
the countable non-Urysohn space with Example 100 and of its minimal Hausdorff property.
Smaller follow-ups take priority over grid-completion batch 4.

## Evidence and scope

- Verified in the existing Lean file: the topology has two poles, countably many
  column limits, and two sequences of isolated points in each column; it is Hausdorff
  and semiregular, and each whole column is compact.
- Checked against the second edition, Example 100, pp. 119–120: its column is the
  ordered set of positive integers, a central limit, and the negative integers in
  increasing order. Columns are indexed by positive integers. The two added poles
  have neighbourhoods containing their respective sides in all sufficiently late columns.
- Verified by new Lean proofs: the explicit reindexing is a homeomorphism, and every
  coarser Hausdorff topology equals the existing topology.

## Parcels

1. Identification: independently define the ordered-column presentation and prove its
   homeomorphism with `NonUrysohn`; own `Wip/MinimalHausdorffIdentification.lean`.
2. Minimality: prove minimality for `NonUrysohn`; own
   `Wip/NonUrysohnMinimal.lean`. Reuse its existing compact-column and neighbourhood lemmas.
3. Coordinator: integrate both modules, write result pages, update public authorship
   to acknowledge Claude and Codex, record completion in the roadmap, obtain an
   independent mathematical check, run the full finishing checks, commit and push.

Workers read the agent guides, write only their owned Wip modules and scratch notes,
do not run state-changing Git commands, and build only their own modules. They report
exact declarations, checked source correspondence, changes of approach, and validation.
The coordinator runs the content generator with the new result records at integration.

## Results and independent check

- `MinimalHausdorff.homeomorph : MinimalHausdorff.Space ≃ₜ NonUrysohn` identifies an
  independent order/product-topology construction with the existing space. Its ordered
  column is `WithTop ℕ ⊕ₗ ℕᵒᵈ`; index `m` denotes the integer `m + 1` on either side.
- `NonUrysohn.minimal_hausdorff` states equality with any coarser Hausdorff topology.
  The proof uses separation from the poles to confine the difference from a prescribed
  original open neighbourhood to finitely many compact columns, then removes a compact
  closed subset. It does not require an auxiliary almost-compactness development.
- Each worker built its own module without errors or warnings and checked that its main
  declaration uses only the standard Lean axioms.
- A separate GPT-6.2 Astra reviewer checked the source identification, both prose proofs,
  and their exact correspondence to the final Lean statements, with no mathematical findings.
- Both results are on the existing space's page. The alias and cross-ids remain; no
  space, property or general theorem was added to the grid.
- Finishing checks passed: clean library build with `--wfail`, `lake lint`, content
  validation, both generators with `--check`, all 629 Python tests, and the strict site
  build (1,122 pages). The Python suite took 529.51 seconds; the owner requested a
  separate performance investigation before proceeding with the remaining follow-ups.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
