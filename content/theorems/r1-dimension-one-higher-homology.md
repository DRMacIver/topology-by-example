---
name: Vanishing of higher integral homology for preregular spaces of dimension at most one
kind: general
concerns: {properties: [r1, dim-at-most-one, torsion-free-homology]}
status: lean
lean: TopologyByExample.KolmogorovQuotient.r1_curve
---
## Statement

Every [preregular](../properties/r1.md) space $X$
[of dimension at most one](../properties/dim-at-most-one.md)
has torsion-free integral homology and satisfies $H_i(X;\mathbb Z)=0$ for every $i\ge 2$.

## Proof

The Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md),
so it is weak Hausdorff. Any choice of representatives gives a continuous
section, since every open set of $X$ is a union of fibres. Thus the quotient
inherits the [dimension bound for retracts](retract-covering-dimension.md).
Apply [torsion-freeness](weak-hausdorff-dimension-one-torsion-free-homology.md)
and [vanishing in higher degrees](weak-hausdorff-dimension-one-higher-homology.md)
to the quotient. The [projection](kolmogorov-quotient-homotopy-equivalence.md)
is a homotopy equivalence, so it induces isomorphisms on integral homology. $\blacksquare$
