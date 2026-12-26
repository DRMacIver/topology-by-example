---
name: Avoiding a set of fewer than $2^{\mathfrak c}$ points
order: 17
status: lean
lean: TopologyByExample.LevelRefinement.Beta.compact_outside
---
## Statement

For each $C\subseteq\beta\mathbb N$ with $|C|<2^{\mathfrak c}$ there
is an infinite compact set in the ordinary topology disjoint from $C$.

## Proof

Identify $\mathbb N$ with $\mathbb N^2$. Projection onto the first
coordinate induces a continuous map $\pi:\beta\mathbb N\to\beta\mathbb N$
by pushing ultrafilters forward. The preimage of $\widehat A$ under
this map is the basic clopen for the preimage of $A$.

Each fibre is closed, hence compact. For a point $p\in\beta\mathbb N$
and every $n$, push $p$ forward by $m\mapsto(m,n)$. This gives a point
in the fibre over $p$. Its projection onto the second coordinate is
$\hat n$, so these points are all distinct.

Since $|\pi[C]|\le |C|<|\beta\mathbb N|$, some fibre misses $C$.
$\blacksquare$
