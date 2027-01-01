---
name: 'Countable separation at closed points in collectionwise Hausdorff T₀ spaces'
kind: implication
hypotheses: [t0, collectionwise-hausdorff]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_cwh
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

The quotient is homeomorphic to the original space. If $p$ is a
closed point outside a countable closed discrete set $D$, the set
$D\cup\{p\}$ is closed and discrete. Expand its points to pairwise
disjoint open sets. The open set about $p$ and the union of the other
open sets separate $p$ from $D$. $\blacksquare$
