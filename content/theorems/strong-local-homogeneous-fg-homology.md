---
name: "Detecting local path connectedness by finite generation of homology"
kind: implication
hypotheses: [strongly-locally-homogeneous, homogeneous, finitely-generated-homology]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.StrongLocalPaths.of_fg_homology
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
If $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
then $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

Suppose otherwise. The Kolmogorov quotient of $X$ would be
[totally path disconnected](strong-local-pathless-quotient.md).
It has the same homology as $X$ by
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
It would therefore be
[finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md)
and [T₁](totally-path-disconnected-implies-t1.md), hence discrete.
In particular it would be locally path connected. This
[property passes back to $X$](kolmogorov-quotient-locally-path-connected.md),
a contradiction. $\blacksquare$
