---
name: "Homeomorphisms of a double over a rigid quotient"
kind: general
concerns: {operators: [kolmogorov-quotient], properties: [rigid, abelian-homeomorphism-group]}
status: lean
lean: TopologyByExample.DoubleRecognition.abelian_of_rigid
---
## Statement

Suppose the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is [rigid](../properties/rigid.md) and every fibre has two points.
Then the [homeomorphism group](../properties/abelian-homeomorphism-group.md)
is abelian.

## Proof

Every homeomorphism induces the identity on the quotient. On each
fibre its restriction is the identity or the transposition. Any two such
restrictions commute, so the homeomorphisms commute everywhere. $\blacksquare$
