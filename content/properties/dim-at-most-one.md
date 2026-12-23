---
name: Dimension at most one
aliases: [covering dimension at most $1$]
role: secondary
lean: TopologyByExample.DimAtMostOneSpace X
lean_invariant: TopologyByExample.Homeomorph.dimAtMostOneSpace_iff
forms:
  adjective: of dimension at most one
  predicate: has dimension at most one
  negation: does not have dimension at most one
  plural: have dimension at most one
  plural_negation: do not have dimension at most one
---
## Definition

A space $X$ has **covering dimension at most $n$** ($\dim X \le n$) if every
finite open cover $(U_i)_{i < m}$ of $X$ admits an open shrinking
$(V_i)_{i < m}$ with $V_i \subseteq U_i$ and $\bigcup_{i < m} V_i = X$ such
that every point $x \in X$ belongs to at most $n + 1$ of the sets $V_i$.

A space $X$ has **dimension at most one** if $\dim X \le 1$, that is, every
finite open cover admits an open shrinking of order at most $2$.

## Motivation

Covering dimension is the standard topological notion of dimension, and $\dim X \le 1$ is the first step beyond [strongly zero-dimensional](strongly-zero-dimensional.md) spaces ($\dim X \le 0$). It captures curves, graphs, the real line, and circles while remaining inside the class of [finite-dimensional](finite-dimensional.md) spaces. By the Menger–Nöbeling embedding theorem, every separable metrizable space of dimension at most one is [embeddable in Euclidean space](embeddable-in-euclidean-space.md) $\mathbb{R}^3$.
