---
name: 'Large open sets have large closures'
order: 26
status: lean
lean: TopologyByExample.MooreGraphs.Data.Crossings.small_complement
---
## Statement

Suppose $\kappa$ is infinite and there are high crossings
above $\kappa$. If an open set contains more than $\kappa$
vertices, its closure omits at most $\kappa$ vertices.

## Proof

Suppose the open set and the complement of its closure
each contain more than $\kappa$ vertices. At every such
vertex choose a star inside the corresponding open set.
On each side some one threshold suffices at more than
$\kappa$ vertices, since a countable union of sets of size
at most $\kappa$ still has size at most $\kappa$.
A high crossing at the larger threshold puts an edge in
both open sets. $\blacksquare$
