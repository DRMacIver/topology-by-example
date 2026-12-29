---
name: The universal covering of the marked triangle cover
order: 1
status: lean
lean: TopologyByExample.TriangleGroups.Marked.universal
---
## Statement

The orbit projection $P\times P'\to X$ is a universal covering with
group $\Pi$. Its total space is homeomorphic to $\mathbb R^4$.

## Proof

The [covering of the original manifold](../../triangle-fibre-product-manifold/results/covering.md)
identifies $P\times P'$ with four-dimensional real space and gives
a free properly discontinuous action of $\Gamma$ on that space.
Restricting to $\Pi$ preserves freeness and proper discontinuity.
The resulting covering is universal since its total space is
contractible. $\blacksquare$
