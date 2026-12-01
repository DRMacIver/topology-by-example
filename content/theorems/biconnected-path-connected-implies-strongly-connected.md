---
name: Path-connected biconnected spaces are strongly connected
kind: implication
hypotheses: [biconnected, path-connected]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace
---
## Statement

Every [path-connected](../properties/path-connected.md)
[biconnected](../properties/biconnected.md) space is
[strongly connected](../properties/strongly-connected.md).

## Proof

Let $f:X\to\mathbb R$ be continuous and choose any two points $x,y\in X$.
A path $g:[0,1]\to X$ joins them. The interval is connected and locally connected,
so the theorem on [real functions on images of locally connected spaces](biconnected-continuous-images-real-functions.md)
makes $f\circ g$ constant. In particular, $f(x)=f(y)$. $\blacksquare$
