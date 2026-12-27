---
name: "Clopen sets in connected spaces"
kind: implication
hypotheses: [connected]
conclusion: countably-many-clopen-sets
status: lean
lean: TopologyByExample.CountablyManyClopenSets.of_preconnected
---
## Statement

Every [connected space](../properties/connected.md) has
[countably many clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

A nonempty proper clopen set and its complement would separate the
space. The empty set and the whole space are the only possibilities. $\blacksquare$
