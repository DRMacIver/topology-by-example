---
name: Finite-dimensional R₀ spaces are quasi-sober
kind: implication
hypotheses: [r0, finite-dimensional]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.quasiSober_of_r0_finiteDimensional
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Its Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md) and has
the [same covering dimension](kolmogorov-quotient-covering-dimension.md).
It is therefore [sober](finite-dimensional-t1-implies-sober.md).
By [quasi-sobriety of the quotient](kolmogorov-quotient-quasi-sober.md),
any representative of the generic point of an irreducible closed image
is a generic point of the original closed set. $\blacksquare$
