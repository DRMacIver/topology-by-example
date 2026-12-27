---
name: Countable deletions on a totally separated nowhere locally compact Polish space
aliases: ["Baire space with countable deletions"]
family: countable-deletions
hypothesis: [metrizable, second-countable, countable-tightness, crowded, baire, uncountable, large-open-sets, completely-metrizable, nowhere-locally-compact, noncompact, frechet, large-region, totally-separated]
hypothesis_phrase: "$X$ is a nonempty totally separated Polish space in which no point has a compact neighbourhood"
witness:
  X: "ℕ → ℕ"
witness_proofs:
  large-region: "TopologyByExample.CountableDeletion.large_open (TopologyByExample.CountableDeletion.power_crowded (X := ℕ))"
  countable-tightness: "TopologyByExample.CountableDeletion.tight"
  crowded: "TopologyByExample.CountableDeletion.power_crowded (X := ℕ)"
  uncountable: "TopologyByExample.CountableDeletion.uncountable (TopologyByExample.CountableDeletion.power_crowded (X := ℕ))"
  large-open-sets: "TopologyByExample.CountableDeletion.uncountable_open (TopologyByExample.CountableDeletion.power_crowded (X := ℕ))"
  nowhere-locally-compact: "TopologyByExample.CountableDeletion.baire_nowhere"
  noncompact: "TopologyByExample.CountableDeletion.baire_noncompact"
example: "Baire space $\\mathbb N^{\\mathbb N}$"
example_name: "Baire space with countable deletions"
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.DeletionRefinements
forms:
  subject: "the countable-deletion refinement of a totally separated nowhere locally compact Polish space"
---
## Definition

Take a nonempty totally separated Polish space in which no point
has a compact neighbourhood, for instance [Baire space](../baire-space/index.md).
Give it the [countable-deletion refinement](../../families/countable-deletions/index.md).

## Description

The refinement is [hereditarily Lindelöf](../../families/countable-deletions/values/hereditarily-lindelof.md)
and [Baire](../../families/countable-deletions/values/baire.md).
It is neither [Menger](../../families/countable-deletions/values/not-menger.md)
nor [pseudocompact](../../families/countable-deletions/values/not-pseudocompact.md).
No [countable family of zero-dimensional subspaces](../../families/countable-deletions/values/not-countable-dimensional.md)
covers it.
