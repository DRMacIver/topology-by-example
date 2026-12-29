---
name: 'Dense isolated points in quasi-regular σ-discrete $T_0$ Baire spaces'
kind: implication
hypotheses: [sigma-discrete, t0, quasi-regular, baire]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.dense_isolated_of_quasiRegular
---
## Statement

A [quasi-regular](../properties/quasi-regular.md)
[σ-discrete](../properties/sigma-discrete.md)
[$T_0$](../properties/t0.md) [Baire](../properties/baire.md) space has
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

Every nonempty open set is nonmeagre and thus contains a point in the
[interior of its own closure](sigma-discrete-nonmeagre-point-closure.md).
Such a point is
[isolated by quasi-regularity and $T_0$](t0-quasi-regular-semiregular-point-closure.md).
$\blacksquare$
