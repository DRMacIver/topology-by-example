---
name: The deleted cubes form a dense collection
status: lean
lean: TopologyByExample.VanMillCubes.denseFamily_copy
order: 1
references:
  - {source: van-mill-2008-rigid-open, locator: 'Proposition 3.1(a)', note: 'The case of copies of the Hilbert cube.'}
---
## Statement

The sets $e_{m,n}(Q)$ form a
[$Q$-dense collection](../../../theorems/hilbert-cube-dense-collections.md)
in the Hilbert cube.

## Proof

Each coordinate of $e_{m,n}$ is continuous and the tail recovers every
coordinate of the argument. Thus $e_{m,n}$ embeds the compact cube. The
distinct labels in the common tail of any two copies separate them.
Every copy is a [Z-set](../../../theorems/hilbert-cube-z-set-approximation.md),
since replacing all coordinates beyond a given index by ones misses the
copy, and the resulting maps converge uniformly to the identity as the
index increases. For fixed $m$, the embeddings $e_{m,n}$ converge uniformly
to $f_m$ as $n$ increases, since they agree with $f_m$ on the first $3n$
coordinates. The $f_m$ are dense among continuous self-maps. $\blacksquare$
