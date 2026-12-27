---
name: Countable deletions on a crowded totally separated compact metric space
aliases: ["Cantor space with countable deletions"]
family: countable-deletions
hypothesis: [metrizable, second-countable, countable-tightness, crowded, baire, uncountable, large-open-sets, compact, frechet, large-region, completely-metrizable, totally-separated]
hypothesis_phrase: "$X$ is a nonempty compact totally separated metric space without isolated points"
witness:
  X: "ℕ → Bool"
witness_proofs:
  large-region: "TopologyByExample.CountableDeletion.large_open (TopologyByExample.CountableDeletion.power_crowded (X := Bool))"
  countable-tightness: "TopologyByExample.CountableDeletion.tight"
  crowded: "TopologyByExample.CountableDeletion.power_crowded (X := Bool)"
  uncountable: "TopologyByExample.CountableDeletion.uncountable (TopologyByExample.CountableDeletion.power_crowded (X := Bool))"
  large-open-sets: "TopologyByExample.CountableDeletion.uncountable_open (TopologyByExample.CountableDeletion.power_crowded (X := Bool))"
example: "Cantor space $\\{0,1\\}^{\\mathbb N}$"
example_name: "Cantor space with countable deletions"
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.DeletionRefinements
forms:
  subject: "the countable-deletion refinement of a crowded totally separated compact metric space"
---
## Definition

Take a nonempty compact totally separated metrizable space with no isolated
points, for instance [Cantor space](../cantor-set/index.md).
Give it the [countable-deletion refinement](../../families/countable-deletions/index.md).

## Description

The refinement is [totally separated](../../families/countable-deletions/values/totally-separated.md)
and [pseudocompact](../../families/countable-deletions/values/pseudocompact.md) but
[not countable-dimensional](../../families/countable-deletions/values/not-countable-dimensional.md).
It is [$\omega$-Menger](../../families/countable-deletions/values/omega-menger.md),
[not Rothberger](../../families/countable-deletions/values/not-rothberger.md)
and [not subparacompact](../../families/countable-deletions/values/not-subparacompact.md).
