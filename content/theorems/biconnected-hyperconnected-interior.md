---
name: 'Nondegenerate connected subsets of hyperconnected biconnected T₁ spaces have nonempty interior'
kind: general
concerns:
  properties: [hyperconnected, biconnected, t1]
status: lean
lean: TopologyByExample.CantorUltrafilter.connected_interior
---
## Statement

In a [T₁](../properties/t1.md) [hyperconnected](../properties/hyperconnected.md)
[biconnected](../properties/biconnected.md) space with at least two
points, every connected
subset with at least two points has nonempty interior.

## Proof

Suppose $S$ is such a subset and has empty interior. Then $X\setminus S$
is dense. It is hyperconnected, since two open sets meeting it have
nonempty open intersection, which by density meets it too.
It has at least two points, since singletons are closed and $X$ has
at least two points. So $S$ and $X\setminus S$ partition $X$ into
two nondegenerate connected sets, contrary to biconnectedness. $\blacksquare$
