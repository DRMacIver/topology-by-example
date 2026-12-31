---
name: 'Dense isolated points in semiregular σ-discrete $T_0$ Baire spaces'
kind: implication
hypotheses: [sigma-discrete, t0, semiregular, baire]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.dense_isolated_of_semiregular
---
## Statement

A [semiregular](../properties/semiregular.md)
[σ-discrete](../properties/sigma-discrete.md)
[$T_0$](../properties/t0.md) [Baire](../properties/baire.md) space has
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

Let $U$ be a nonempty open set. Since $U$ is nonmeagre, it contains
a point $x$ in the
[interior of its own closure](sigma-discrete-nonmeagre-point-closure.md).
Semiregularity and $T_0$ imply that
[$x$ is isolated](t0-quasi-regular-semiregular-point-closure.md).
$\blacksquare$
