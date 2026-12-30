---
name: 'Separable collectionwise Hausdorff T₀ nodec spaces are countable when the bounding number is large'
kind: implication
hypotheses: [separable, collectionwise-hausdorff, t0, nodec]
conclusion: countable
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.cwh_countable
---
## Statement

Assume $\mathfrak b>\aleph_1$. Every separable collectionwise
Hausdorff $T_0$ nodec space is countable.

## Proof

As in the [network argument](large-bounding-separable-nodec-cwh-network.md),
the space has countable extent. Distinct closed points have
disjoint open neighbourhoods by collectionwise Hausdorffness. Hence
there are [only countably many classes](large-bounding-separable-nodec-closed-points.md)
of indistinguishable points, each a singleton by $T_0$. $\blacksquare$
