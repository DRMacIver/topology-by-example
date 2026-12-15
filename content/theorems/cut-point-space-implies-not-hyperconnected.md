---
name: 'Cut-point spaces are never hyperconnected'
kind: implication
hypotheses: [cut-point-space]
conclusion: ~hyperconnected
status: lean
lean: TopologyByExample.CutPointSpace.not_preirreducible
---
## Statement

No [cut-point space](../properties/cut-point-space.md) is
[hyperconnected](../properties/hyperconnected.md).

## Proof

Choose a [closed point](cut-point-space-implies-has-closed-point.md).
The complement is open and disconnected. Its separation gives two
disjoint nonempty open sets of the original space. $\blacksquare$
