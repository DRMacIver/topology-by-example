---
value: false
status: lean
lean: TopologyByExample.NonseparableTip.not_countablyTight
lean_proof: "TopologyByExample.NonseparableTip.not_countablyTight TopologyByExample.InitialChains.not_separable"
---
Let $X$ denote the space of initial chains. Since
[$X$ is nonseparable](../initial-chains/separable.md), for every
countable $A\subseteq X$ there is a point outside $\overline A$.
Every basic neighbourhood of $p$ therefore meets $X\times\mathbb N$,
so $p\in\overline{X\times\mathbb N}$. We show that $p$ is not in the
closure of any countable subset of $X\times\mathbb N$. Given a countable subset of the product, take its projection on $X$
as $A$. The corresponding neighbourhood of $p$ with $F=\varnothing$
misses the whole subset. $\blacksquare$
