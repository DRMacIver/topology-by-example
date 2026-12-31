---
name: 'A uniform dimension bound on open partitions'
kind: general
concerns:
  properties: [finite-dimensional, dim-at-most-one]
status: lean
lean: TopologyByExample.DispersionNetwork.dimension_partition
---
## Statement

If each member of a partition of $X$ into open sets has
[covering dimension](../properties/finite-dimensional.md) at most $n$,
then $X$ has covering dimension at most $n$.

## Proof

Restrict a finite open cover to each piece. Shrink each restricted
cover to an open cover of multiplicity at most $n+1$, retaining the
indices. For each index take the union of the corresponding open sets
over all pieces. These unions are open in $X$ and refine the original
cover. At a point the multiplicity equals the multiplicity in its own
piece. $\blacksquare$
