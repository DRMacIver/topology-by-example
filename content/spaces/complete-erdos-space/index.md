---
name: Complete Erdős space
aliases: [Dyadic Erdős space]
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.CompleteErdos
  module: TopologyByExample.Spaces.ErdosProfile
references:
- source: erdos-1940
  locator: pp. 734–736
- source: dijkstra-2005
  locator: Corollary 2 and Theorem 3, pp. 598–600
---
## Definition

Let $H = \ell^2(\mathbb{N}, \mathbb{R})$ with its norm metric
$$d(x, y) = \lVert x - y \rVert_2 = \left(\sum_{i=0}^\infty (x_i - y_i)^2\right)^{1/2},$$
and put $A = \{0\} \cup \{1/(n+1) : n \in \mathbb{N}\}$. **Complete Erdős space** is the subspace
$$E_c = \{x \in H : x_i \in A \text{ for every } i \in \mathbb{N}\},$$
equipped with the subspace topology inherited from $H$. Its distinguished point $0$ is the zero sequence.

Putting $C = \{0\} \cup \{2^{-m} : m \in \mathbb{N}\}$, the *dyadic presentation* is the related subspace
$$E_d = \{x \in H : x_i \in C \text{ for every } i \in \mathbb{N}\}$$
with the same inherited norm metric from $H$. Statements below using the dyadic coordinates refer to $E_d$ explicitly.

## Description

The space is [completely metrizable](completely-metrizable.md), [separable](separable.md) and [totally separated](totally-separated.md), but [not zero-dimensional](zero-dimensional.md). Its [small inductive dimension is one](results/dimension-one.md). It has [cardinality continuum](cardinality-c.md) and is [not σ-compact](sigma-compact.md).

It is the [closure of the strictly positive reciprocal-coordinate sequences](results/positive-closure.md), has [no isolated points](results/no-isolated-points.md), and is [homeomorphic to its square](results/square.md). Every [metric sphere is zero-dimensional](results/spheres.md), while every [compact subset has empty interior](results/compact-interior.md). In the dyadic presentation $E_d$, [every nonempty clopen subset is norm-unbounded](results/clopen-unbounded.md).

In suitable [Boolean coordinates](results/boolean-coordinates.md) the space consists of all square-summable families whose coordinates each take one of two values. Flipping coordinates then shows that any two points can be [exchanged by a homeomorphism](bihomogeneous.md), and the space is [countable dense homogeneous](countable-dense-homogeneous.md).
