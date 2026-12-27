---
name: 'Cardinality over infinitely many labels'
order: 5
when: [infinite]
status: lean
lean: TopologyByExample.MooreGraphs.Data.mk_space
---
## Statement

If $V$ is infinite, $|X(A)|=|V|$.

## Proof

The vertices give the lower bound. Map $v_x$ to $(x,x,0,0)$
and each edge to its defining quadruple. This embeds the set
of points in $V^2\times\mathbb N^2$, of cardinality $|V|$.
The codes of vertices and edges are distinct since loops are
excluded. $\blacksquare$
