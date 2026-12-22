---
name: Under CH, separable scattered completely normal spaces are hereditarily separable
kind: implication
hypotheses:
- separable
- scattered
- completely-normal
conclusion: hereditarily-separable
status: lean
axioms:
- ch
lean: TopologyByExample.CompactHausdorff.ch_separable_scattered_completelyNormal_hereditarilySeparable
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman), §2
---
## Statement

Assume [the continuum hypothesis](../axioms/ch.md). Every [separable](../properties/separable.md) [scattered](../properties/scattered.md) [completely normal](../properties/completely-normal.md) space is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Under the continuum hypothesis, $\aleph_1 = \mathfrak{c}$ so $2^{\aleph_1} = 2^{\mathfrak{c}} > \mathfrak{c}$. The conclusion follows immediately from the [stronger exclusion under $2^{\aleph_1} > \mathfrak{c}$](not-two-pow-aleph-one-eq-c-separable-scattered-completely-normal-implies-hereditarily-separable.md). $\blacksquare$
