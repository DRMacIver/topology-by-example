---
name: 'Thinning a finite family of ordinal-valued maps'
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.thin
---
## Statement

Let $\Lambda$ be a well-ordered set without a last element, of order type at most the least [ordinal of cardinality $\operatorname{cf}(\Lambda)$](../glossary/ordinal-and-cofinality.md). Let $S$ be cofinal in $\Lambda$ and let $g_i\colon\Lambda\to\Lambda$ for $i$ in a finite set $I$.

There is a cofinal $T\subseteq S$ on which each $g_i$ is constant or tends to infinity. The latter means that for each $\gamma\in\Lambda$ all sufficiently large $a\in T$ satisfy $g_i(a)>\gamma$.

## Proof

If $\Lambda$ is empty take $T=S$. Otherwise every initial segment ending at an element of $\Lambda$ has cardinality less than $\operatorname{cf}(\Lambda)$.

Consider one map $g_i$. If it has a cofinal fibre on $S$, pass to that fibre. Otherwise for each $\gamma$ the set of $a\in S$ with $g_i(a)\leq\gamma$ is a union of fewer than $\operatorname{cf}(\Lambda)$ bounded sets, one for each value at most $\gamma$. This union is bounded by the definition of cofinality, so $g_i$ tends to infinity on $S$.

Repeat for the remaining maps, starting each step with the current cofinal set. Both alternatives persist on further cofinal subsets. $\blacksquare$
