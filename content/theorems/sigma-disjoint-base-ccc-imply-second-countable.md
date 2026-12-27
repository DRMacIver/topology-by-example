---
name: 'Counting disjoint basic open sets'
kind: implication
hypotheses: [sigma-disjoint-base, countable-chain-condition]
conclusion: second-countable
status: lean
lean: TopologyByExample.HasSigmaDisjointBase.secondCountable
---
## Statement

A space with a [σ-disjoint base](../properties/sigma-disjoint-base.md)
and the [countable chain condition](../properties/countable-chain-condition.md)
is [second countable](../properties/second-countable.md).

## Proof

As in the [cellularity bound](sigma-disjoint-base-weight-bound.md),
each disjoint family is countable. Their countable union gives a
countable base. $\blacksquare$
