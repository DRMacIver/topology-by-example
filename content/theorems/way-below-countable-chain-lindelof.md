---
name: 'Unions of countable way-below chains'
kind: general
concerns:
  properties: [core-compact, lindelof]
status: lean
lean: TopologyByExample.isLindelof_iUnion_of_wayBelow
---
## Statement

For subsets $V,U$ of a space write $V\ll U$ if $V\subseteq U$ and
every open cover of $U$ has a finite subfamily covering $V$. If
$A_n\ll A_{n+1}$ for every $n\in\mathbb N$, then
$\bigcup_n A_n$ is [Lindelöf](../properties/lindelof.md).

## Proof

Given an open cover of the union, restrict attention to $A_{n+1}$
and choose finitely many members covering $A_n$. Put these choices
together for all $n$ to obtain a countable subcover. $\blacksquare$
