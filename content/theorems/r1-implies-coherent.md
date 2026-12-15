---
name: R₁ spaces are coherent
kind: implication
hypotheses: [r1]
conclusion: coherent
status: lean
lean: TopologyByExample.R1Space.coherentSpace
---
## Statement

Every [R₁](../properties/r1.md) space is [coherent](../properties/coherent.md).

## Proof

In an R₁ space, two points that are not topologically indistinguishable have disjoint neighbourhoods. So two points without disjoint neighbourhoods have the same neighbourhoods and are comparable in the specialisation preorder. The argument of [the completely normal case](completely-normal-implies-coherent.md) now applies word for word. $\blacksquare$
