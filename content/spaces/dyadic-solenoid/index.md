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

Let $\mathbb{T} = \{z \in \mathbb{C} : |z| = 1\}$ be the unit circle with its usual Euclidean
subspace topology, and let $q : \mathbb{T} \to \mathbb{T}$ be the squaring map $q(z) = z^2$.
The **dyadic solenoid** is the sequential inverse limit
$$\Sigma_2 = \{(z_n)_{n \in \mathbb{N}} \in \mathbb{T}^{\mathbb{N}} :
z_{n+1}^2 = z_n \text{ for every } n \in \mathbb{N}\},$$
equipped with the subspace topology inherited from the product $\mathbb{T}^{\mathbb{N}}$. For
each $n \in \mathbb{N}$, write $\pi_n : \Sigma_2 \to \mathbb{T}$ for the $n$-th coordinate
projection $\pi_n((z_k)_{k \in \mathbb{N}}) = z_n$.

## Description

The dyadic solenoid $\Sigma_2$ is [compact](compact.md), [connected](connected.md),
[metrizable](metrizable.md), and [second countable](second-countable.md), so it is a metric
*continuum* (a compact connected Hausdorff space). It is
[indecomposable](results/indecomposable.md), meaning it cannot be written as the union of two
proper compact connected subsets, yet every proper nondegenerate subcontinuum is
[homeomorphic to $I = [0, 1]$](results/proper-subcontinua.md). It is
[not locally connected](locally-connected.md), [not path connected](path-connected.md), and
[not biconnected](biconnected.md), yet
[not totally path disconnected](totally-path-disconnected.md), as it contains nonconstant arcs.

Coordinatewise multiplication and inversion make $\Sigma_2$ a compact abelian topological
group, and its translations show that $\Sigma_2$ is [homogeneous](results/homogeneous.md).
