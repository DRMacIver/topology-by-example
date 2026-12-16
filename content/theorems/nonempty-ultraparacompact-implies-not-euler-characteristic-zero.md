---
name: 'Nonempty ultraparacompact spaces cannot have Euler characteristic zero'
kind: implication
hypotheses: [ultraparacompact]
conclusion: ~euler-characteristic-zero
conditions: [nonempty]
status: lean
lean: TopologyByExample.UltraparacompactSpace.not_eulerZero
---
## Statement

A nonempty [ultraparacompact](../properties/ultraparacompact.md) space cannot have
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

The [homotopy equivalence](ultraparacompact-component-equivalence.md)
with the nonempty totally disconnected component space preserves
rational homology groups. Such a component space
[cannot have Euler characteristic zero](nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero.md). $\blacksquare$
