---
name: Connected subparacompact $C$-spaces are ultraconnected
kind: implication
hypotheses: [c-space, connected, subparacompact]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.CSpace.ultraconnected_of_connected_subparacompact
---
## Statement

Every [connected](../properties/connected.md) [subparacompact](../properties/subparacompact.md)
[$C$-space](../properties/c-space.md) is [ultraconnected](../properties/ultraconnected.md).

## Proof

By the [two-set cover argument](scott-connected-subparacompact-implies-ultraconnected.md),
subparacompactness makes having a common specialisation an equivalence
relation. Each point $x$ lies in the interior of a principal upper set
$\uparrow y$. All points in this set have $y$ as a common specialisation
with $x$. Thus each equivalence class is open. As the classes are disjoint
and cover the space, connectedness gives the conclusion. $\blacksquare$
