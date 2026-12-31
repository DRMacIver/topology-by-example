---
name: 'Weakly Lindelöf groups with a separable subgroup of countable outer character are separable'
kind: general
concerns:
  properties: [weakly-lindelof, admits-topological-group-structure, separable]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.separable_of_subgroup
---
## Statement

A [weakly Lindelöf](../properties/weakly-lindelof.md)
[topological group](../properties/admits-topological-group-structure.md)
is [separable](../properties/separable.md) if it has a separable
subgroup $K$ with a countable neighbourhood base in the group.

## Proof

Let $(U_n)$ be a neighbourhood base at $K$ and let $E$ be countable and
dense in $K$. For each $n$, choose
[countably many translates](group-countable-translates.md) of
$U_n^{-1}$ covering $G$, with translating elements in $D_n$.
The set $\bigcup_n D_n E$ is countable.

Given $x\in O$ with $O$ open, the open set
$V=\bigcup_{d\in E}\{g:xgd\in O\}$ contains $K$. Indeed for $k\in K$
the set of $d\in K$ satisfying $xkd\in O$ is a neighbourhood of
$k^{-1}$ and meets $E$. Choose $n$ with $U_n\subseteq V$ and $y\in D_n$
with $x\in yU_n^{-1}$. Then $x^{-1}y\in V$, so $yd\in O$ for some
$d\in E$. This proves density. $\blacksquare$
