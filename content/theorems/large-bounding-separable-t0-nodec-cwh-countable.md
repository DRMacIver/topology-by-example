---
name: 'If $\mathfrak b>\aleph_1$, separable collectionwise Hausdorff T₀ nodec spaces are countable'
kind: implication
hypotheses: [separable, collectionwise-hausdorff, t0, nodec]
conclusion: countable
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.cwh_countable
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [separable](../properties/separable.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) [nodec](../properties/nodec.md) space is [countable](../properties/countable.md).

## Proof

As in the [network argument](large-bounding-separable-nodec-cwh-network.md),
the space has countable extent. Distinct closed points have
disjoint open neighbourhoods by collectionwise Hausdorffness. Hence
there are [only countably many classes](large-bounding-separable-nodec-closed-points.md)
of indistinguishable points, each a singleton by $T_0$. $\blacksquare$
