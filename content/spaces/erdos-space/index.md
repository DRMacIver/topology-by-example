---
name: Erdős space
cross_ids:
  pi-base: S000142
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ErdosSpace
  module: TopologyByExample.Spaces.RationalErdosDimension
references:
  - {source: pi-base, locator: S000142}
  - {source: erdos-1940, locator: "pp. 734–735"}
forms:
  subject: Erdős space
---
## Definition

**Erdős space** is the set of square-summable rational sequences,
$$E = \left\{x = (x_n)_{n \in \mathbb{N}} \in \mathbb{Q}^{\mathbb{N}} : \sum_{n=0}^\infty x_n^2 < \infty\right\},$$
with the metric
$$d(x, y) = \left(\sum_{n=0}^\infty (x_n - y_n)^2\right)^{1/2}$$
and norm $\lVert x \rVert = d(x, 0)$. This is the [norm subspace topology](results/hilbert-inclusion.md) inherited from the real Hilbert space $\ell^2(\mathbb{N}, \mathbb{R})$.

## Description

Erdős space is [metrizable](metrizable.md) and
[second countable](second-countable.md). It is
[totally separated](totally-separated.md), but
[not zero-dimensional](zero-dimensional.md).
It has [no isolated points](has-isolated-point.md), is
[meagre in itself](second-category.md), and is
[not σ-compact](sigma-compact.md).
Its cardinality is [the continuum](cardinality-c.md).

Its [small inductive dimension is one](results/dimension-one.md), and every
[metric sphere is zero-dimensional](results/spheres.md).
