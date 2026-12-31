---
name: Natural numbers with a supercontinuum of cofinite limit points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.NatPlusSupercontinuumCofinite.nontrivial}
lean:
  type: TopologyByExample.NatPlusSupercontinuumCofinite
  module: TopologyByExample.Spaces.FrontierSpaces2
forms:
  subject: the natural numbers with a supercontinuum of cofinite limit points
---
## Definition

Take the disjoint union $\mathbb{N} \sqcup \mathcal{P}(\mathcal{P}(\mathbb{R}))$. A subset $U$ is open if and only if either $U \subseteq \mathbb{N}$ or $\mathbb{N} \setminus U$ is finite. Thus every point of $\mathbb{N}$ is isolated, while every point of $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ has neighbourhoods that are cofinite on $\mathbb{N}$ and arbitrary on $\mathcal{P}(\mathcal{P}(\mathbb{R}))$.

## Description

This space is [T₁](t1.md), has [countable $\pi$-weight](countable-pi-weight.md) and is [totally disconnected](totally-disconnected.md), yet has cardinality strictly greater than $2^{\mathfrak{c}}$, so it fails [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
