---
name: Closures of open sets in powers depend on countably many coordinates
kind: general
status: lean
lean: TopologyByExample.DenseProduct.exists_countable_control
---
## Statement

Let $K$ be a [second countable](../properties/second-countable.md) space, let $C$ be a set, and let $U$ be an open subset of the power $K^C$. Then there is a countable set $J\subseteq C$ with the following property. If $f,g\in K^C$ agree on $J$ and $f\in\overline U$, then $g\in\overline U$.

## Proof

A *box* is a nonempty set $\{h\in K^C:h(c)\in B_c\text{ for all }c\in T\}$ with $T\subseteq C$ finite and $B_c\subseteq K$ open. By Zorn's lemma there is a maximal family $\mathcal M$ of pairwise disjoint boxes that are contained in $U$. The space $K$ is separable, so the power $K^C$ [satisfies the countable chain condition](products-separable-spaces-countable-chain-condition.md), and $\mathcal M$ is countable. For every $W\in\mathcal M$ choose a finite set $T_W$ of coordinates that defines $W$. Let $J$ be the union of these sets.

Let $f$ and $g$ agree on $J$, and let $f\in\overline U$. Let $B=\{h:h(c)\in B_c\text{ for all }c\in T\}$ be a box with $g\in B$. We show that $B$ meets $U$. The set $B'=\{h:h(c)\in B_c\text{ for all }c\in T\cap J\}$ is an open neighbourhood of $f$, since $f$ and $g$ agree on $J$, and so it meets $U$. If $B'\cap U$ were disjoint from all members of $\mathcal M$, then we could add a box contained in $B'\cap U$ to $\mathcal M$. So there are $W\in\mathcal M$ and $k\in B'\cap W$. Define $h\in K^C$ by $h(c)=k(c)$ for $c\in T_W$ and $h(c)=g(c)$ for all other $c$. Then $h\in W\subseteq U$. If $c\in T\cap T_W$, then $c\in T\cap J$ and $h(c)=k(c)\in B_c$. If $c\in T\setminus T_W$, then $h(c)=g(c)\in B_c$. So $h\in B$. $\blacksquare$
