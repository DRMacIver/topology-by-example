---
name: "Hyperfilter theta space"
construction: base
lean:
  type: "TopologyByExample.ThetaSpace.TP (Filter.hyperfilter ℕ : Filter ℕ)"
  module: TopologyByExample.Spaces.ThetaSpace
forms:
  subject: the hyperfilter theta space
---
## Definition

Fix a free ultrafilter $\mathcal{U}$ on $\mathbb{N}$, that is, an [ultrafilter](../../glossary/filter-and-ultrafilter.md) containing every cofinite subset of $\mathbb{N}$. Let $X$ consist of two points $p_0 \ne p_1$ and the points $(i, t)$ with $i \in \mathbb{N}$ and $0 < t < 1$. For each $i$, the *arc* at $i$ is the set of points $(i, t)$. A set $U \subseteq X$ is open if the following hold.

- For each $i$, the set $\{t : (i, t) \in U\}$ is open in $(0, 1)$.
- If $p_0 \in U$, then for every $i$ there is $\varepsilon > 0$ such that $(i, t) \in U$ whenever $0 < t < \varepsilon$, and the set of $i$ such that $(i, t) \in U$ for all $0 < t \le 1/2$ belongs to $\mathcal{U}$.
- If $p_1 \in U$, then for every $i$ there is $\varepsilon > 0$ such that $(i, t) \in U$ whenever $1 - \varepsilon < t < 1$, and the set of $i$ such that $(i, t) \in U$ for all $1/2 \le t < 1$ belongs to $\mathcal{U}$.

## Description

The hyperfilter theta space is [locally injectively path connected](locally-injectively-path-connected.md), [has a countable dispersion set](has-countable-dispersion-set.md), and is [not sequential](sequential.md).
