---
name: 'Finite Suslinianity and the connectedness locus'
status: lean
lean: TopologyByExample.isFinitelySuslinian_juliaSet_iff
order: 16
---
## Statement

$J_c$ is finitely Suslinian if and only if $c\notin M$ or $J_c$
is locally connected.

## Proof

Outside $M$ the [binary coding](cantor.md) gives total disconnectedness,
so there are no nondegenerate subcontinua. For $c\in M$ the
[filled set is connected](../../filled-quadratic-julia-sets/results/connectedness.md)
and its [complement is connected](connectedness.md). The
[boundary criterion](../../../theorems/finitely-suslinian-boundary.md) therefore
identifies finite Suslinianity of $J_c$ with local connectedness of $K_c$.
This agrees with [local connectedness of $J_c$](../../filled-quadratic-julia-sets/results/local-connectedness.md). $\blacksquare$
