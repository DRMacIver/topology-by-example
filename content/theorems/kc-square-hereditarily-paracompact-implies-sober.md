---
name: "KC square, Hereditarily paracompact implies Sober"
kind: implication
hypotheses: [kc-square, hereditarily-paracompact]
conclusion: sober
status: lean
lean: TopologyByExample.KCSquareSober.soberSpace_of_hereditarilyParacompactSpace
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md) space with a [KC square](../properties/kc-square.md) is [sober](../properties/sober.md).

## Proof

A [hereditarily paracompact space is paracompact](hereditarily-paracompact-implies-paracompact.md),
and every [paracompact space with a KC square is sober](kc-square-paracompact-implies-sober.md).
$\blacksquare$
