---
name: Closures of open sets are controlled by countably many coordinates
order: 3
status: lean
lean: TopologyByExample.SmallDenseCube.exists_countable_control
---
## Statement

Let $U\subseteq D$ be open. There is a countable set $J\subseteq C$ with the following property. Let $f\in D$, and suppose that for every finite $S\subseteq J$ there is $g\in U$ with $g(s)=f(s)$ for all $s\in S$. Then $f\in\overline U$.

## Proof

Consider the sets $V=\{g\in D:g(s)=h(s)\text{ for all }s\in T\}\subseteq U$ with $T\subseteq C$ finite and $h\in D$. By Zorn's lemma there is a maximal family $\mathcal M$ of pairwise disjoint sets of this form. It is countable by the [countable chain condition](../countable-chain-condition.md). For each $V\in\mathcal M$ choose such a set $T_V$, and let $J$ be the union of all $T_V$.

Let $f$ be as in the statement, and let $S\subseteq C$ be finite. We find a point of $U$ that agrees with $f$ on $S$. There is $g\in U$ that agrees with $f$ on $S\cap J$. The points of $U$ that agree with $g$ on $S\cap J$ form an open neighbourhood of $g$. It contains a set $W\ni g$ of the form above, and by maximality $W$ meets some $V\in\mathcal M$. Let $h\in W\cap V$. So $V$ consists of the points of $D$ that agree with $h$ on $T_V$, and $h$ agrees with $f$ on $S\cap J$.

Since $T_V\subseteq J$, the functions $h$ and $f$ agree on $S\cap T_V$. By the result on [finite patterns](finite-patterns.md) there is a point of $D$ that agrees with $h$ on $T_V$ and with $f$ on $S$. It lies in $V\subseteq U$. $\blacksquare$
