---
name: "Rigidity of the quotient of an indiscrete double with abelian homeomorphism group"
kind: general
concerns: {operators: [kolmogorov-quotient], properties: [r0, abelian-homeomorphism-group, has-closed-point, rigid]}
status: lean
lean: TopologyByExample.DoubleRecognition.rigid
---
## Statement

If $X$ is an [$R_0$](../properties/r0.md) space with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [no closed point](../properties/has-closed-point.md), its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[rigid](../properties/rigid.md).

## Proof

Every fibre is a pair preserved by every homeomorphism, by the
[indiscrete double description](rigid-indiscrete-double.md). All
homeomorphisms of the quotient [lift](kolmogorov-quotient-lifts.md)
because the fibres have equal sizes. Their lifts preserve each fibre,
so the original homeomorphisms fix every point of the quotient. $\blacksquare$
