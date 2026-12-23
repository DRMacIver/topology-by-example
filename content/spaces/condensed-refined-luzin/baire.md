---
value: true
status: lean
lean: TopologyByExample.CondensedLuzinDeletion.baireSpace
lean_proof: TopologyByExample.CondensedLuzinDeletion.baireSpace required_pos_ch
---
Let $C_0$ be the set $C$ with the subspace topology inherited from $\mathbb R$, and call a subset of $C$ *usually open* if it is
open in $C_0$. Every nonempty usually open set is [uncountable](has-isolated-point.md). A meagre subset of $C_0$ is meagre in
$\mathbb R$, hence countable, as $C$ is a [Luzin set](../condensed-generic-luzin-set/omega-choose-groupable.md).

Let $D_0,D_1,\dots$ be dense open sets and let $O$ be a nonempty open set. Let $G_n$ be the union of all usually open $W$ with
$W\setminus D_n$ countable. Every point of $D_n$ lies in such a $W$, so $D_n\subseteq G_n$. By second countability $G_n$ is the
union of countably many such $W$, so $G_n\setminus D_n$ is countable. Each nonempty usually open set is open, so it meets $D_n$
and hence $G_n$. Thus $G_n$ is open and dense in $C_0$.

Choose a nonempty usually open $V$ with $V\setminus O$ countable. If $O\cap\bigcap_nD_n=\varnothing$, then
$$
V\subseteq(V\setminus O)\cup\bigcup_n(G_n\setminus D_n)\cup\bigcup_n(C\setminus G_n).
$$
The first two sets are countable. The third is meagre in $C_0$, hence countable. So $V$ is countable, a
contradiction. $\blacksquare$
