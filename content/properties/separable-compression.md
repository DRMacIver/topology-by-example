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

This is the case of [submetrizability](../theorems/separable-compression-implies-submetrizable.md) in which the coarser metrizable topology is [separable](separable.md). It says that there is a continuous bijection onto a subset of the Hilbert cube, and so the space has [cardinality at most $\mathfrak c$](../theorems/separable-compression-implies-cardinality-at-most-c.md). A [submetrizable](submetrizable.md) space has a separable metrizable compression exactly when its [density is at most $\mathfrak c$](../theorems/submetrizable-density-at-most-c-implies-separable-compression.md). This covers [separable](../theorems/submetrizable-separable-implies-separable-compression.md) and [Lindelöf](../theorems/submetrizable-lindelof-implies-separable-compression.md) submetrizable spaces. The [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) and the [Niemytzki plane](../spaces/niemytzki-plane/index.md) are examples that are not metrizable.
