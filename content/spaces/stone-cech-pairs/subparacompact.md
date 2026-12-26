---
value: true
status: lean
lean: TopologyByExample.StoneCechPairs.subparacompact
---
Given an open cover of $X$, cover $Q$ by finitely many clopen subsets of
$Q$ refining it. This is possible by the [clopen basis](../stone-cech-naturals/index.md)
and [compactness](../stone-cech-naturals/compact.md) of $Q$. Subtract from
each of these sets the union of its predecessors to get a disjoint cover
of $Q$ by sets open in $X$.

At stage $n$, remove $p_n$ from these sets and adjoin all pairs $D_j$.
The resulting family is an open cover since $\{p_n\}$ is closed in $Q$.
Each $D_j$ lies in any original cover member containing $b_j$, so the new
cover refines the original one.

Each $b_j$ lies in exactly one set at every stage, as does each
nonprincipal ultrafilter. At stage $n$ the only set containing $p_n$
is $D_n$. $\blacksquare$

It follows that $X$ is
[submetacompact](../../theorems/subparacompact-implies-submetacompact.md).
