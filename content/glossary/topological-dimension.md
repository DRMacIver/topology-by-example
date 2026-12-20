---
name: Topological dimension
aliases: [covering dimension, Lebesgue covering dimension, small inductive dimension, large inductive dimension]
topics: [metric-and-polish]
summary: 'The three classical dimension functions of general topology: Lebesgue covering dimension $\dim X$, small inductive dimension $\operatorname{ind} X$, and large inductive dimension $\operatorname{Ind} X$.'
---
## Definition

Let $X$ be a topological space.

- **Lebesgue covering dimension ($\dim X$):** The *order* of a family $\mathcal{V}$ of subsets of $X$ is at most $n + 1$ if every point of $X$ belongs to at most $n + 1$ members of $\mathcal{V}$. One defines $\dim \emptyset = -1$, and for $n \ge 0$, $\dim X \le n$ if every finite open cover of $X$ has a finite open [refinement](cover-refinement.md) of order at most $n + 1$. Then $\dim X$ is the least such $n$, or $\infty$ if none exists.
- **Small inductive dimension ($\operatorname{ind} X$):** Defined inductively by $\operatorname{ind} \emptyset = -1$, and $\operatorname{ind} X \le n$ if every point $x \in X$ has arbitrarily small open neighbourhoods $U$ whose boundary $\partial U$ satisfies $\operatorname{ind}(\partial U) \le n - 1$.
- **Large inductive dimension ($\operatorname{Ind} X$):** Defined inductively by $\operatorname{Ind} \emptyset = -1$, and $\operatorname{Ind} X \le n$ if for every closed set $F \subseteq X$ and open set $W \supseteq F$ there is an open set $U$ with $F \subseteq U \subseteq W$ and $\operatorname{Ind}(\partial U) \le n - 1$.

## Relations and zero-dimensionality

For every [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space $X$, all three notions coincide: $\dim X = \operatorname{ind} X = \operatorname{Ind} X$. In general spaces they can differ. In particular:

- $\operatorname{ind} X \le 0$ means $X$ has a base of [clopen sets](clopen-set.md) ([zero-dimensional](../properties/zero-dimensional.md)).
- $\dim X \le 0$ for a Tychonoff space (measured by finite cozero covers, or finite open covers in normal spaces) defines [strongly zero-dimensional](../properties/strongly-zero-dimensional.md) spaces.

Related properties on the site include [dimension at most one](../properties/dim-at-most-one.md), [finite-dimensional](../properties/finite-dimensional.md), [countable-dimensional](../properties/countable-dimensional.md), and [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).
