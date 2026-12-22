---
name: "Refined Dijkstra dispersion-point space"
construction: base
lean:
  type: TopologyByExample.Dijkstra.RefinedSpace
  module: TopologyByExample.Spaces.Dijkstra
forms:
  subject: the refined Dijkstra dispersion-point space
---
## Definition

Let $w \colon \mathbb{R} \to [0, 1]$ be given by $w(0) = 1$ and $w(t) = |2\{1/t\} - 1|$ for $t \ne 0$, where $\{\cdot\}$ is the fractional part, and for $n \ge 0$ let $w^n$ be the $n$-fold iterate of $w$, with $w^0(t) = t$. Let $K$ be the set of pairs $(p, t) \in \mathbb{N}^{\mathbb{N}} \times \mathbb{R}$ with all pairs $(p, 0)$ identified to a single point, the *apex*. Give $K$ the coarsest topology for which the functions $(p, t) \mapsto w^n(t)$ for $n \ge 0$, and the functions sending $(p, t)$ to $t$ if $p_i = m$ and to $0$ otherwise, for $i, m \in \mathbb{N}$, are continuous. Then $K$ is separable and metrizable. The *height* of $(p, t)$ is $t$, and its *label* is $p$, the apex being given the label $0$.

By a diagonal construction there is a dense set $S \subseteq K$ containing the apex, with only countably many points of each label, that meets every closed subset of $K$ on which $\mathfrak{c}$ many labels occur. Refine the subspace topology of $S$ as follows: a set $A \subseteq S$ is open if for every $x \in A$ there are an open set $V \ni x$ of the subspace $S$ and a countable set $E \subseteq \mathbb{R}$ such that every point of $V$ whose height is not in $E$ belongs to $A$.

## Description

The space [has a dispersion point](has-dispersion-point.md), is [sequentially discrete](sequentially-discrete.md) and [anticompact](anticompact.md), and is [not pseudocompact](pseudocompact.md).
