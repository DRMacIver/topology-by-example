---
name: Countable non-discrete Hausdorff spaces are not Toronto
kind: implication
hypotheses: [countable, t2, ~discrete]
conclusion: ~toronto
status: lean
lean: TopologyByExample.SmallPropertySets.not_torontoSpace_of_countable_t2_not_discrete
---
## Statement

No [countable](../properties/countable.md) non-[discrete](../properties/discrete.md) [Hausdorff](../properties/t2.md) space is a [Toronto space](../properties/toronto.md).

## Proof

Because the space is not discrete, it is infinite, and therefore countably infinite. Every infinite Hausdorff space contains a countably infinite discrete subspace (built inductively by peeling off a point inside an open neighbourhood whose closure leaves infinitely many points outside). Such a discrete subspace has the same cardinality $\aleph_0$ as the whole space, yet cannot be homeomorphic to it because the whole space is not discrete. $\blacksquare$
