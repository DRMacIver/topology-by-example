---
name: 'An exact threshold for compactness of ccc pseudocompact spaces'
kind: general
concerns:
  properties: [pseudocompact, completely-regular, countable-chain-condition, compact]
status: lean
lean: TopologyByExample.CompactTraces.threshold
---
## Statement

The following are equivalent.

* The [tower number](../axioms/tower-number-aleph-one.md) exceeds $\aleph_1$.
* Every [completely regular](../properties/completely-regular.md)
  [pseudocompact](../properties/pseudocompact.md) space of
  size at most $\aleph_1$ satisfying the
  [countable chain condition](../properties/countable-chain-condition.md)
  is [compact](../properties/compact.md).

## Proof

*From the tower number.* By [Rothberger’s theorem](pseudo-intersection-and-tower-at-aleph-one.md)
we have $\mathfrak p>\aleph_1$.
Use the [compactness bound below $\mathfrak p$](small-pseudocompact-ccc.md).

*To the tower number.* If $\mathfrak t=\aleph_1$, the
[existence theorem for hitting traces](ordinal-trace-tower.md)
gives a noncompact example of size $\aleph_1$ satisfying all
the conditions. The tower number is
[uncountable](tower-number-uncountable.md). $\blacksquare$
