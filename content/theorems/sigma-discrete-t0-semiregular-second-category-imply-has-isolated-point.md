---
name: 'An isolated point in a semiregular σ-discrete $T_0$ space of second category'
kind: implication
hypotheses: [sigma-discrete, t0, semiregular, second-category]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.isolated_of_semiregular
---
## Statement

A [semiregular](../properties/semiregular.md)
[σ-discrete](../properties/sigma-discrete.md)
[$T_0$](../properties/t0.md) space of
[second category](../properties/second-category.md) has an
[isolated point](../properties/has-isolated-point.md).

## Proof

Apply the [nonmeagre subset theorem](sigma-discrete-nonmeagre-point-closure.md)
to the whole space. It gives a point $x$ in the interior of
$\overline{\{x\}}$, so $x$ is
[isolated by semiregularity and $T_0$](t0-quasi-regular-semiregular-point-closure.md).
$\blacksquare$
