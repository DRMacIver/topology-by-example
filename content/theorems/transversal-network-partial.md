---
name: 'A single thinning for all partial transversals'
kind: general
concerns:
  properties: [partial-transversal-dichotomy, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Transversal.NetworkOn.uniform
---
## Statement

Let $(S_i)$ be disjoint countably infinite subsets of $D\subseteq X$
converging to $x$. Suppose there is a countable
[$cs^*$-network at $x$ on $D$](transversal-network-full.md).

There is a [thinning](../properties/partial-transversal-dichotomy.md)
$(T_i)$ such that, for every $I\subseteq\mathbb N$, if a set
converging to $x$ meets $T_i$ for each $i\in I$, then
$\bigcup_{i\in I}T_i$ converges to $x$.

## Proof

List the network members as $L_0,L_1,\dots$, adding the empty set
and allowing repetitions. Partition $S_i$ according to membership
in $L_0,\dots,L_i$ and let $T_i$ be one infinite cell. This is
possible because the partition is finite.

Let $A$ converge to $x$ and meet $T_i$ for every $i\in I$. For an
open neighbourhood $U$ of $x$ put
$J=\{i\in I:T_i\not\subseteq U\}$. If $J$ is infinite, choose
$a_i\in A\cap T_i$ for $i\in J$. These points form an infinite set
converging to $x$. Some $L_m\subseteq U$ contains infinitely many
of them. Pick $i\in J$ with $i\ge m$ and $a_i\in L_m$. The whole
cell $T_i$ then lies in $L_m$, a contradiction.

Thus $J$ is finite. Only its rows can contribute points outside
$U$, and each does so only finitely often. $\blacksquare$
