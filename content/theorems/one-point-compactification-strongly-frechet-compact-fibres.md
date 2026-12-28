---
name: 'Strong Fréchet selection at infinity using compact fibres'
kind: general
concerns: {properties: [strongly-frechet-urysohn, first-countable, locally-compact, t2, compact]}
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.onePoint_of_compact_fibres
---
## Statement

Let $X$ be [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md),
[locally compact](../properties/locally-compact.md) and
[Hausdorff](../properties/t2.md). Suppose there is a continuous map
$f:X\to Y$ with compact fibres, where $Y$ is a nonempty
[first-countable](../properties/first-countable.md)
[compact](../properties/compact.md) Hausdorff space. Then the
[one-point compactification](../operators/one-point-compactification.md)
of $X$ is strongly Fréchet–Urysohn.

## Proof

At a point of $X$ we can intersect each set with the open copy of $X$ and
apply strong selection there. Now take decreasing sets $A_n$ in the
compactification with $\infty\in\overline{A_n}$ for every $n$. Together
with the neighbourhoods of $\infty$ they generate a proper filter.
Extend $f$ to $\infty$ by any value. The image filter has a cluster point
$y\in Y$ by compactness.

Take a decreasing countable local base $V_n$ at $y$. The compact fibre over
$y$ lies in the interior of a compact set $K\subseteq X$ by local compactness.
Choose $a_n\in A_n\setminus K$ with $f(a_n)\in V_n$, using the cluster
point property and the fact that the complement of $K$ is a neighbourhood
of $\infty$.

For any compact $L\subseteq X$ the set $f[L\setminus\operatorname{int}K]$
is compact, hence closed in $Y$, and misses $y$. Since $f(a_n)\to y$ and
$a_n\notin K$, the sequence eventually avoids $L$. Thus $a_n\to\infty$.
$\blacksquare$
