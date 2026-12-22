---
name: Has a separable metrizable compression
aliases: [has a coarser separable metrizable topology]
role: secondary
cross_ids:
  pi-base: P000166
lean: TopologyByExample.SeparableCompression X
lean_invariant: TopologyByExample.Homeomorph.separableCompression_iff
forms:
  noun: a separable metrizable compression
  predicate: has a separable metrizable compression
  negation: does not have a separable metrizable compression
  plural: have a separable metrizable compression
  plural_negation: do not have a separable metrizable compression
---
## Definition

A space $(X,\tau)$ has a **separable metrizable compression** if there is a topology
$\sigma \subseteq \tau$ on $X$ for which $(X,\sigma)$ is both [separable](separable.md)
and [metrizable](metrizable.md).

## Motivation

Having a separable metrizable compression strengthens [submetrizability](submetrizable.md) by requiring the coarser [metrizable](metrizable.md) topology to be [separable](separable.md) (equivalently, [second countable](second-countable.md)). Equivalently, $X$ admits a continuous bijection onto a separable metrizable space, which immediately bounds its cardinality by $\mathfrak{c}$ and ensures it is functionally Hausdorff with a $G_\delta$-diagonal. Examples include the Sorgenfrey line, which refines the usual topology on $\mathbb{R}$, and many non-metrizable refinements of Euclidean spaces.
