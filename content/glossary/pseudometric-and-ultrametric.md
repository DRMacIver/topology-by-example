---
name: Pseudometric and ultrametric
aliases: [pseudometric, ultrametric, complete metric, Cauchy sequence, uniformity, uniform space]
topics: [metric-and-polish, basics]
summary: 'Generalisations and strengthenings of metrics: pseudometrics (allowing distinct points at distance zero), ultrametrics (obeying the strong triangle inequality), complete metrics, and uniformities.'
---
## Definition

Let $X$ be a set and $d : X \times X \to [0, \infty)$ a function.

- $d$ is a **pseudometric** if $d(x, x) = 0$, $d(x, y) = d(y, x)$, and $d(x, z) \le d(x, y) + d(y, z)$ for all $x, y, z \in X$. Unlike a metric, $d(x, y) = 0$ is permitted when $x \ne y$. The open balls $B(x, r) = \{y \in X : d(x, y) < r\}$ ($r > 0$) form a base for a topology on $X$; spaces admitting such a pseudometric are [pseudometrizable](../properties/pseudometrizable.md).
- $d$ is an **ultrametric** (or *non-Archimedean metric*) if $d$ is a metric satisfying the *strong triangle inequality*
  $$d(x, z) \le \max\{d(x, y), d(y, z)\}$$
  for all $x, y, z \in X$. In an ultrametric space every open ball is [clopen](clopen-set.md), and any two open balls are either disjoint or one contains the other. Spaces admitting an ultrametric are [ultrametrizable](../properties/ultrametrizable.md), such as the [Cantor set](../spaces/cantor-set/index.md) and the [Baire space $\mathbb{N}^{\mathbb{N}}$](../spaces/baire-space/index.md).
- A metric $d$ is a **complete metric** if every **Cauchy sequence** $(x_n)$ (for every $\varepsilon > 0$ there exists $N$ such that $d(x_m, x_n) < \varepsilon$ for all $m, n \ge N$) converges in $X$. A space admitting a complete metric compatible with its topology is [completely metrizable](../properties/completely-metrizable.md), and a separable completely metrizable space is [Polish](../properties/polish.md).

## Uniformities

A **uniformity** on a set $X$ is a [filter](filter-and-ultrafilter.md) $\mathcal{U}$ of subsets (called *entourages*) of $X \times X$ containing the diagonal $\Delta_X$, closed under inversion $U^{-1} = \{(y, x) : (x, y) \in U\}$, and such that for every $U \in \mathcal{U}$ there exists $V \in \mathcal{U}$ with $V \circ V \subseteq U$. Every uniformity induces a [completely regular](../properties/completely-regular.md) topology on $X$, and conversely every completely regular topology is induced by a uniformity. A Tychonoff space admitting a complete uniformity is [Dieudonné complete](../properties/dieudonne-complete.md).
