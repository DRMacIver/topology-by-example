---
name: Tails of open sets
order: 2
status: lean
lean: TopologyByExample.LuzinLadders.exists_tail
---
## Statement

Let $U$ be an open set containing $q_0,\dots,q_n$. There are $k\in\mathbb N$ and $b\in I$ such that $U$ contains every
$x\in I$ with $x\ge b$ and [$r_x\in G(n,k)$](../index.md).

## Proof

Let $c\le n$. If $\{x\in I\setminus U:|r_x-q_c|<\varepsilon\}$ were uncountable for every $\varepsilon>0$, condition 4
of the [definition](../index.md) would give an infinite $A_i\subseteq I\setminus U$ with $c_i=c$. This contradicts
$q_c\in U$. So this set is countable for some $\varepsilon_c>0$. Choose $k$ with $1/(k+1)<\varepsilon_c$ for all $c\le
n$. Choose $b$ above the finitely many countable sets obtained. $\blacksquare$
