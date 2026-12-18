---
name: "Semilocal simple connectivity in preregular spaces with vanishing Euler characteristic"
kind: implication
hypotheses: [r1, dim-at-most-one, euler-characteristic-zero]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.r1_semiSimple_of_euler
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
then it is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

The definition requires $H_1(X;\mathbb Q)$ to be finite dimensional.
Apply the [first homology criterion](r1-first-homology-semilocal.md). $\blacksquare$
