---
value: false
status: lean
lean: TopologyByExample.UltrafilterAttachment.uniform_not_locallyHausdorffSpace
---
Every member of $\mathcal F$ is uncountable: the complement in $A$ of a countable set is cocountable, so it lies
in $\mathcal F$, and then the countable set does not.

Let $a\in A$ and let $N$ be a neighbourhood of $a$; it contains an open set $U\ni a$, and $U\cap A\in\mathcal F$
by the definition of the topology. Choose $b\in U\cap A$ with $b\ne a$. Suppose the subspace $N$ were Hausdorff.
Then there are open sets $V,W$ of $X$ with $a\in V$, $b\in W$ and $V\cap W\cap N=\emptyset$. Now $V\cap A$,
$W\cap A$ and $U\cap A$ belong to $\mathcal F$, so they have a common point $c$. Then
$c\in V\cap W\cap U\subseteq V\cap W\cap N$, a contradiction. So no neighbourhood of $a$ is Hausdorff.
$\blacksquare$
