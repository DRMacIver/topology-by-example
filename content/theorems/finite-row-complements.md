---
name: 'Compact sets in the topology of finite row complements'
kind: general
concerns:
  properties: [compact, has-cofinite-topology, discrete]
status: lean
lean: TopologyByExample.FiniteRows.Rows.compact_iff
---
## Statement

Partition $X$ into rows $R_i$, with arbitrary index set $I$.
Declare the open sets to be $\varnothing$ and all sets whose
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
