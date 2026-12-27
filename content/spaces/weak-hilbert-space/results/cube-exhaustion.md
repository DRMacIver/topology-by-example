---
name: 'An increasing union of Hilbert cubes'
order: 22
status: lean
lean: TopologyByExample.WeakHilbert.exists_hilbertCube_exhaustion
---
## Statement

There are weakly compact subsets $K_0\subseteq K_1\subseteq\dots$ of $H$
whose union is $H$ and each of which, with its weak topology, is
homeomorphic to the [Hilbert cube](../../hilbert-cube/index.md).

## Proof

Take $K_n=\{x\in H:\lVert x\rVert\le n+1\}$. These balls are nested and
cover $H$ because each vector has finite norm. Each ball is
[weakly compact](compact-balls.md) and has positive radius, so
[is homeomorphic to the Hilbert cube](hilbert-cube-balls.md).
$\blacksquare$
