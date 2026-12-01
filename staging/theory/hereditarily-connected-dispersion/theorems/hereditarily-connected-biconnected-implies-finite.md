---
name: Hereditarily connected biconnected spaces are finite
kind: implication
hypotheses: [hereditarily-connected, biconnected]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_hereditarilyConnected_biconnected
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md)
[biconnected](../properties/biconnected.md) space is [finite](../properties/finite.md).

## Proof

Such a space [has at most three points](biconnected-iff-at-most-three-in-hereditarily-connected-spaces.md).
$\blacksquare$
