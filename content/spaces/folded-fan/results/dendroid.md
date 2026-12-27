---
name: The folded fan is a dendroid
status: lean
lean: TopologyByExample.FoldedFan.dendroid
---
## Statement

The folded fan is a dendroid, a nondegenerate arc connected compact
metrizable space in which the intersection of any two subcontinua
is connected or empty.

## Proof

The fan is [compact](../compact.md), [metrizable](../metrizable.md)
and [arc connected](../arc-connected.md). The vertex differs from
every point at height four. Let $K,H$ be two subcontinua. Their
intersection is connected or empty on each spoke by
[cutting down to that spoke](cut.md) and using
[the interval decomposition](spokes.md). If both contain the vertex,
these pieces have a common point. Otherwise one of the continua
lies on a single spoke, since the address map off the vertex
separates distinct addresses by clopen sets. $\blacksquare$
