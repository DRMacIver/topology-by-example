---
name: 'A discrete cover and pseudonormality give separation in the quotient'
kind: implication
hypotheses: [pseudonormal, sigma-discrete]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_sigmaDiscrete
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[σ-discrete](../properties/sigma-discrete.md) space has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

A discrete subspace meets each class of indistinguishable points at
most once, since its points can be isolated by open sets. A countable
cover by discrete subspaces makes every class countable.

Thus [pseudonormality passes to the quotient](kolmogorov-quotient-pseudonormal-countable-fibres.md).
It separates a closed singleton from every closed set missing it, since
the singleton is countable. $\blacksquare$
