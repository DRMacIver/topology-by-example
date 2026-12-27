---
name: 'Two ways to witness closure'
order: 26
status: lean
lean: TopologyByExample.RankedTrace.finite_alternative
---
## Statement

Suppose $p\in\overline A$ in $L(r)$. Either $p$ lies in the closure
of a countable subset of $A$, or it lies in the closure of
$A\cap g[K]$ for some motion $g$.

## Proof

Take a countable subset $D$ dense in $A$ for the ordinary topology.
If a patch $U\setminus N$ about $p$ misses $D$, the finite union
of the full copies involved in $N$ contains all of $A\cap U$
by [ordinary closedness](nowhere.md). Now $p\in\overline{A\cap U}$,
and closure preserves finite unions. $\blacksquare$
