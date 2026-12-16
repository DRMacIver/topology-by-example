---
name: Continuum power of the real line
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RealsContinuumPower
  module: TopologyByExample.Spaces.RealAndMetric.Bundle11
forms:
  subject: the continuum power of the real line
---
## Definition

Let $I = [0, 1]$. The **continuum power of the real line** is the product
$\mathbb{R}^I$ with the product topology. Its points are all functions
$I \to \mathbb{R}$, and a basic open set restricts only finitely many
coordinates to open subsets of $\mathbb{R}$.

## Description

The space is [Hausdorff](t2.md), [completely regular](completely-regular.md),
[separable](separable.md), [Baire](baire.md), [path connected](path-connected.md)
and [locally path connected](locally-path-connected.md). The coordinatewise
inclusion of $\mathbb{N}^I$ embeds the
[continuum power of the discrete naturals](../naturals-continuum-power/index.md)
as a closed subspace, which shows that $\mathbb{R}^I$ is
[not normal](normal.md), [not countably metacompact](countably-metacompact.md),
[not first countable](first-countable.md) and
[not weakly locally compact](weakly-locally-compact.md). It is also
[not pseudocompact](pseudocompact.md), [admits a topological group structure](admits-topological-group-structure.md)
under coordinatewise addition, and has cardinality $2^{\mathfrak{c}}$,
so it does [not have cardinality $\mathfrak{c}$](cardinality-c.md).
