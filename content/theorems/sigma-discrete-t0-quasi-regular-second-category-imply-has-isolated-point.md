---
name: 'An isolated point in a quasi-regular σ-discrete $T_0$ space of second category'
kind: implication
hypotheses: [sigma-discrete, t0, quasi-regular, second-category]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.isolated_of_quasiRegular
---
## Statement

A [quasi-regular](../properties/quasi-regular.md)
[σ-discrete](../properties/sigma-discrete.md)
[$T_0$](../properties/t0.md) space of
[second category](../properties/second-category.md) has an
[isolated point](../properties/has-isolated-point.md).

## Proof

Since the space is nonmeagre, it contains a point in the
[interior of its own closure](sigma-discrete-nonmeagre-point-closure.md).
Quasi-regularity and $T_0$ make this point
[isolated](t0-quasi-regular-semiregular-point-closure.md). $\blacksquare$
