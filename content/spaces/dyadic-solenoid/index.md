---
name: Dyadic solenoid
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.DyadicSolenoid.Space
  module: TopologyByExample.Spaces.IndecomposableExamples
references:
- source: nadler-continuum-theory
  locator: 2.8 and 2.16, pp. 21–25
forms:
  subject: the dyadic solenoid
---
## Definition


Let $\mathbb T=\{z\in\mathbb C:|z|=1\}$ with its usual topology.
The *dyadic solenoid* is
$$\Sigma_2=\{(z_n)_{n\in\mathbb N}\in\mathbb T^{\mathbb N}:
              z_{n+1}^{\,2}=z_n\text{ for every }n\},$$
with the subspace topology from $\mathbb T^{\mathbb N}$.

## Description


The space is [compact](compact.md), [connected](connected.md),
[metrizable](metrizable.md), and [second countable](second-countable.md).
It is [indecomposable](results/indecomposable.md), although every proper
nondegenerate subcontinuum is [an arc](results/proper-subcontinua.md).
It is [not locally connected](locally-connected.md) and
[not path connected](path-connected.md), but it does contain
[nonconstant arcs](totally-path-disconnected.md).

Coordinatewise multiplication and inversion give it a compact abelian
topological group structure. Its translations make it
[homogeneous](results/homogeneous.md).
