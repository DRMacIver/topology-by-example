---
name: 'Stationary separation in the bipartite case'
order: 23
when: [bipartite]
status: lean
lean: TopologyByExample.MooreGraphs.Data.Bipartite.stationary
---
## Statement

Suppose the graph is bipartite. For every injective list
$(p_\alpha)_{\alpha<\omega_1}$ in $X(A)$ and every stationary
$S\subseteq\omega_1$ there is a stationary $T\subseteq S$
such that the points $p_\alpha$ for $\alpha\in T$ have pairwise
disjoint open neighbourhoods.

A set is *stationary* in $\omega_1$ if it meets every closed
unbounded subset in the order topology.

## Proof

Use two colours for the vertices and a third for all edges.
The level-zero cells within each colour are pairwise disjoint,
since intersecting stars at distinct vertices require an edge
between them.

Some colour occurs on a stationary subset of $S$. Otherwise
intersect three closed unbounded sets, one avoiding the indices
in $S$ of each colour. Their intersection is still closed
unbounded. Indeed, above any starting point choose successively
larger ordinals from the three sets in cyclic order. The supremum
is countable and belongs to all three sets by closedness. This
contradicts stationarity of $S$.

Restrict to that colour and take the level-zero cells. Injectivity
ensures that different indices give different points. $\blacksquare$
