---
name: In the topology of finite row complements the compact sets are those meeting each row in a finite set
kind: general
concerns:
  properties: [compact, discrete]
status: lean
lean: TopologyByExample.FiniteRows.Rows.compact_iff
---
## Statement

Let $X$ be the union of disjoint rows $R_i$, indexed by labels $i$ in
an arbitrary set $I$. A row may be empty, and a row or its label is
*occupied* if the row is nonempty. In the *topology of finite row
complements* the open sets are $\varnothing$ and all sets whose
complements lie in the union of finitely many rows.
Then $K\subseteq X$ is [compact](../properties/compact.md)
if and only if every $K\cap R_i$ is finite.

## Proof

Every subset of a row is closed. Thus each row is a closed
[discrete](../properties/discrete.md) subspace. Its intersection
with a compact set is both discrete and compact, hence finite.

Conversely, suppose the intersections are finite. If $K$ is nonempty,
one member of any open cover of $K$ meets $K$ and misses points from
only finitely many rows. It therefore misses only finitely many points
of $K$. One further member per missed point suffices. The empty set
is compact as well. $\blacksquare$
