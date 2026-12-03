---
name: Absence of isolated points
status: lean
lean: TopologyByExample.CompleteErdos.not_isOpen_singleton
---
## Statement

No singleton in $E_c$ is open.

## Proof

The finitely supported points are dense in $E_c$ by truncation (as shown in the [separability proof](../separable.md)), and the set $P$ of strictly positive reciprocal-coordinate sequences is dense in $E_c$ by the [closure theorem](positive-closure.md). These two subsets are disjoint, because every finitely supported sequence has zero coordinates whereas no point of $P$ does. Since every dense subset of a space contains every isolated point, $E_c$ has no isolated points. $\blacksquare$
