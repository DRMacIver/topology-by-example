---
name: "An abelian homeomorphism group with finitely many orbits and no closed point"
kind: implication
hypotheses: [r0, abelian-homeomorphism-group, ~has-closed-point, finitely-many-orbits]
conclusion: ~at-least-three-points
status: lean
lean: TopologyByExample.DoubleRecognition.small_of_finite
---
## Statement

Let $X$ be an [$R_0$](../properties/r0.md) space with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [no closed point](../properties/has-closed-point.md).
If it has [finitely many orbits](../properties/finitely-many-orbits.md), then
[it has at most two points](../properties/at-least-three-points.md).

## Proof

The orbits are the pairs in the [indiscrete double](rigid-indiscrete-double.md),
since one may interchange the members of each pair.
If there are finitely many orbits, the quotient is finite and $T_1$, hence discrete.
The [quotient is rigid](rigid-indiscrete-double-quotient.md), so it has at
most one point. Otherwise two points could be interchanged. Each fibre
has two points. $\blacksquare$
