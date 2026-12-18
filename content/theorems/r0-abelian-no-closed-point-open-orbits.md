---
name: "An abelian homeomorphism group with open orbits and no closed point"
kind: implication
hypotheses: [r0, abelian-homeomorphism-group, ~has-closed-point, open-orbits]
conclusion: ~at-least-three-points
status: lean
lean: TopologyByExample.DoubleRecognition.small_of_open
---
## Statement

Let $X$ be an [$R_0$](../properties/r0.md) space with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [no closed point](../properties/has-closed-point.md).
If it has [open orbits](../properties/open-orbits.md), then
[it has at most two points](../properties/at-least-three-points.md).

## Proof

The orbits are the pairs in the [indiscrete double](rigid-indiscrete-double.md),
since one may interchange the members of each pair.
If the orbits are open, the quotient is discrete.
The [quotient is rigid](rigid-indiscrete-double-quotient.md), so it has at
most one point. Otherwise two points could be interchanged. Each fibre
has two points. $\blacksquare$
