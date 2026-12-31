---
name: 'Lindelöf Σ-spaces with countable compact subsets have size at most the continuum'
kind: implication
hypotheses: [lindelof-sigma, compact-sets-countable]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.LindelofSigma.compact_countable
---
## Statement

If every [compact subset is countable](../properties/compact-sets-countable.md)
in a [Lindelöf Σ-space](../properties/lindelof-sigma.md), then the whole space has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

The [compact subset bound](lindelof-sigma-cardinality-from-compact-subsets.md)
gives $|X|\le\mathfrak c\cdot\aleph_0=\mathfrak c$. $\blacksquare$
