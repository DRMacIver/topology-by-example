---
name: 'Injective paths in a cofinite layer extension'
kind: transfer
operator: cofinite-layer
clauses:
  - [result.injectively-path-connected]
status: lean
lean: TopologyByExample.CofiniteLayer.injectivelyPathConnected
---
## Statement

Every [cofinite layer extension](../operators/cofinite-layer.md) is
[injectively path connected](../properties/injectively-path-connected.md).

## Proof

Let $x,y$ be distinct points. Map $0$ to $x$ and $1$ to $y$. Map $(0,1)$
injectively into the added layer avoiding $x,y$, which is possible since
deleting two points leaves continuum many. This gives an injection on
$[0,1]$. The inverse image of any nonempty open set misses at most the
endpoints and finitely many interior points. It is therefore open, so
the map is continuous. $\blacksquare$
