---
name: Every nontrivial arc-connected space contains a Cantor set
kind: implication
hypotheses: [arc-connected, ~subsingleton]
conclusion: contains-cantor-set
status: lean
lean: TopologyByExample.ArcConnectedSpace.containsCantorSet
---
## Statement

An [arc-connected](../properties/arc-connected.md) space with
[at least two points](../properties/subsingleton.md)
[contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

Join two distinct points by an embedded arc. The unit interval is
an uncountable Polish space, so it
[contains a Cantor set](uncountable-polish-contains-cantor-set.md).
Composing that embedding with the arc embeds the Cantor set in the
given space. $\blacksquare$
