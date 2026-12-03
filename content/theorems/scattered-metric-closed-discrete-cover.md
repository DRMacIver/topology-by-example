---
name: Scattered metric spaces have countable closed discrete covers
kind: general
concerns: {properties: [scattered, metrizable]}
status: lean
lean: TopologyByExample.exists_closed_discrete_cover_of_scatteredSpace
---
## Statement

Let $X$ be a metric space that is [scattered](../properties/scattered.md).
There are sets $D_n \subseteq X$, for $n \in \mathbb{N}$, whose union is $X$
and such that every subset of each $D_n$ is closed in $X$.

## Proof

Choose ranks $\rho(x)$ and radii $\varepsilon_x > 0$ as in the proof that
[scattered metric subspaces are $G_\delta$ sets](scattered-metric-subspaces-g-delta.md):
whenever $y \ne x$ and $d(y, x) < \varepsilon_x$, we have $\rho(y) < \rho(x)$.
Set $D_n = \{x \in X : 1/(n + 1) \le \varepsilon_x\}$ for each $n \in \mathbb{N}$.
Because $\varepsilon_x > 0$ for every $x \in X$, the sets $D_n$ cover $X$.
Any two distinct points $x, y \in D_n$ satisfy $d(x, y) \ge 1/(n + 1)$:
otherwise $d(x, y) < \varepsilon_y$ and $d(y, x) < \varepsilon_x$ would give
both $\rho(x) < \rho(y)$ and $\rho(y) < \rho(x)$, a contradiction.

Fix $n \in \mathbb{N}$, put $\delta = 1/(n + 1)$, and let $S \subseteq D_n$.
If $z \in X$ were an accumulation point of $S$, we could choose
$y \in S \setminus \{z\}$ with $d(y, z) < \delta/3$, and then
$w \in S \setminus \{z\}$ with $d(w, z) < \min\{\delta/3, d(y, z)\}$. Because
$d(w, z) < d(y, z)$, the points $w$ and $y$ are distinct members of $D_n$, yet
the triangle inequality gives
$d(w, y) \le d(w, z) + d(z, y) < 2\delta/3 < \delta$, contradicting the minimum
separation in $D_n$. Thus $S$ has no accumulation points and is closed in $X$.
$\blacksquare$
