---
name: 'Countable compact subsets in weakly first countable $k$-Menger spaces'
kind: implication
hypotheses: [weakly-first-countable, k-menger, compact-sets-countable]
conclusion: countable
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_of_compact_sets
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[$k$-Menger](../properties/k-menger.md) space in which
[all compact subsets are countable](../properties/compact-sets-countable.md)
is [countable](../properties/countable.md).

## Proof

Apply the [compact trace criterion](weak-base-k-menger-countable-traces.md)
to the whole space. $\blacksquare$
