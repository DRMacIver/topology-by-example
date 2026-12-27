---
name: Countable deletions on a nondegenerate compact connected metric space
aliases: ["Unit interval with countable deletions"]
family: countable-deletions
hypothesis: [metrizable, second-countable, countable-tightness, crowded, baire, uncountable, large-open-sets, compact, connected, frechet, large-region, completely-metrizable]
hypothesis_phrase: "$X$ is a nondegenerate compact connected metric space"
witness:
  X: "unitInterval"
witness_proofs:
  large-region: "TopologyByExample.CountableDeletion.large_open (TopologyByExample.CountableDeletion.interval_crowded)"
  countable-tightness: "TopologyByExample.CountableDeletion.tight"
  crowded: "TopologyByExample.CountableDeletion.interval_crowded"
  uncountable: "TopologyByExample.CountableDeletion.uncountable (TopologyByExample.CountableDeletion.interval_crowded)"
  large-open-sets: "TopologyByExample.CountableDeletion.uncountable_open (TopologyByExample.CountableDeletion.interval_crowded)"
example: "the unit interval $[0,1]$"
example_name: "the unit interval with countable deletions"
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.DeletionRefinements
forms:
  subject: "the countable-deletion refinement of a nondegenerate compact connected metric space"
---
## Definition

Take a compact connected metrizable space with at least two points,
for instance the [unit interval](../unit-interval/index.md).
Give it the [countable-deletion refinement](../../families/countable-deletions/index.md).

## Description

The space remains [connected](../../families/countable-deletions/values/connected.md)
and [pseudocompact](../../families/countable-deletions/values/pseudocompact.md)
although [every compact subset is finite](../../families/countable-deletions/values/anticompact.md).
It is [$\omega$-Menger](../../families/countable-deletions/values/omega-menger.md)
and [Baire](../../families/countable-deletions/values/baire.md) but
[not countably metacompact](../../families/countable-deletions/values/not-countably-metacompact.md).
