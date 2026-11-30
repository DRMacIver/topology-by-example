# Minimal Hausdorff identification and minimality

Status: in progress, 2026-11-30. The owner requested proofs of the identification of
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
- Expected, to prove: the explicit reindexing is a homeomorphism, and every coarser
  Hausdorff topology equals the existing topology. Neither assertion is presently a
  formalised result in the project.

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

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
