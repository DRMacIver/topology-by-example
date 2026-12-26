---
name: Closed copies of the free ultrafilters
order: 2
status: lean
lean: TopologyByExample.UltrafilterIntervals.closed_embedding_tip
---
## Statement

For every $x\in\mathbb{R}$ and either sign $s$, the map
$p\mapsto(x,s,p)$ embeds $\mathbb{N}^*$ as a closed subspace of $Y$.

## Proof

The [basic neighbourhoods](neighbourhoods.md) $W(x,s,A)$ cut out precisely
the usual clopen sets
[$A^*=\{p\in\mathbb{N}^*:A\in p\}$](../../../spaces/stone-cech-remainder/index.md)
on $F^s(x)$. No band in such a neighbourhood meets the coordinate $x$.
At the ordinary $x$ and at points of the opposite fibre the prescribed
neighbourhoods miss $F^s(x)$. Every other point has a neighbourhood
missing it by [continuity of the projection](neighbourhoods.md). $\blacksquare$
