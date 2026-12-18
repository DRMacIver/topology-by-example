---
name: Torsion-free integral homology for preregular spaces of dimension at most one
kind: implication
hypotheses: [r1, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.KolmogorovQuotient.r1_curve_torsionFree
---
## Statement

Every [preregular](../properties/r1.md) space $X$
[of dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

The Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md),
so it is weak Hausdorff. Any choice of representatives gives a continuous
section, since every open set of $X$ is a union of fibres. Thus the quotient
inherits the [dimension bound for retracts](retract-covering-dimension.md).
Apply the [torsion-freeness theorem](weak-hausdorff-dimension-one-torsion-free-homology.md)
to the quotient. The [projection](kolmogorov-quotient-homotopy-equivalence.md)
is a homotopy equivalence, so it induces isomorphisms on integral homology. $\blacksquare$
