---
name: Countable deletions and the Baire property
kind: general
concerns:
  properties: [baire, second-countable]
status: lean
lean: TopologyByExample.CountableDeletion.baireSpace
---
## Statement

Let $X$ be a [second countable](../properties/second-countable.md) space. Let $X'$ be the same set with the topology whose basis
consists of the sets $V\setminus A$, where $V$ is open in $X$ and $A$ is countable. Suppose that every nonempty
open subset of $X$ is uncountable and every meagre subset of $X$ is countable. Then $X'$ is a [Baire space](../properties/baire.md).

## Proof

For $U$ open in $X'$ there is an open $V(U)\supseteq U$ of $X$ such that $V(U)\setminus U$ is countable. Indeed, let $V(U)$ be the
union of all open $V$ of $X$ with $V\setminus U$ countable. By second countability countably many of these $V$ have the same union.

Let $D_0,D_1,\dots$ be dense open subsets of $X'$ and let $O$ be a nonempty open subset of $X'$. Every nonempty open subset of $X$ is open in $X'$, so it
meets $D_n\subseteq V(D_n)$. Hence $V(D_n)$ is dense in $X$, and $X\setminus V(D_n)$ is nowhere dense. If $O\cap\bigcap_nD_n=\varnothing$, then
$$
V(O)\subseteq(V(O)\setminus O)\cup\bigcup_n(V(D_n)\setminus D_n)\cup\bigcup_n(X\setminus V(D_n)).
$$
The first two sets on the right are countable. The third is meagre in $X$, hence countable. But $V(O)$ is nonempty and open in $X$, a contradiction. $\blacksquare$
