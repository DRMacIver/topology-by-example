---
name: Locally connected zero-dimensional spaces are extremally disconnected
kind: implication
hypotheses: [locally-connected, zero-dimensional]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.LocalBaseBounds.extremallyDisconnected
---
## Statement

Every [locally connected](../properties/locally-connected.md) [zero-dimensional](../properties/zero-dimensional.md) space is [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Let $X$ be locally connected and zero-dimensional. Its connected components are open, since $X$ is locally connected. Let $U$ be open and $x \in U$, with component $C$. There is an open and closed set $V$ with $x \in V \subseteq U$, and the connected set $C$ meets $V$, so $C \subseteq V \subseteq U$. Thus every open set is a union of components, and so is its complement; as components are open, the complement of an open set is open. So every open set is closed, and in particular the closure of every open set is open. $\blacksquare$
