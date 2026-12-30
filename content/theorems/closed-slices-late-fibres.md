---
name: Uniform control of the slices of a closed relation
kind: general
concerns: {properties: [compact, second-countable, regular]}
status: lean
lean: TopologyByExample.FibreHomotopy.Saturated.slices
---
## Statement

Let $S_i$ be subsets of a space $X$, indexed by a set equipped with
a filter closed under countable intersections. Say a condition holds
*eventually* if its indices belong to the filter. Suppose each closed
subset of $X$ eventually contains or misses $S_i$.

Let $T$ be [compact](../properties/compact.md),
[regular](../properties/regular.md) and
[second countable](../properties/second-countable.md). For a closed
$R\subseteq T\times X$, eventually **every** slice
$R_t=\{x:(t,x)\in R\}$ contains or misses $S_i$.

For example, with indices below $\omega_1$ the filter of final
segments and their supersets is closed under countable intersections.

## Proof

For every member $U$ of a countable basis of $T$, project
$R\cap(\overline U\times X)$ onto $X$. The projection is closed
by compactness of $T$. Thus eventually all these projections
simultaneously contain or miss $S_i$.

Fix such an index. If $x,y\in S_i$ and $(t,x)\in R$ but $(t,y)\notin R$,
choose a basic neighbourhood $U$ of $t$ whose closure misses the
closed set $\{s:(s,y)\in R\}$. The corresponding projection contains
$x$ and misses $y$, a contradiction. $\blacksquare$
