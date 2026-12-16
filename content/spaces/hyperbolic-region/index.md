---
name: Closed hyperbolic region
cross_ids:
  steen-seebach: [33]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HyperbolicRegion
  module: TopologyByExample.Spaces.HyperbolicRegionProperties
references:
  - {source: steen-seebach-2e, locator: 'Example 33, item 1, p. 61'}
forms:
  subject: the closed hyperbolic region
---
## Definition

Give the region
$$
A = \{(x, y) \in \mathbb{R}^2 : xy \ge 1\}
$$
the subspace topology from the Euclidean plane $\mathbb{R}^2$.

## Description

The region $A$ is [closed in the plane](results/closed-subset.md), yet its [first-coordinate projection is not closed](results/nonclosed-projection.md). The map $(x, y) \mapsto (x, xy)$ is a [homeomorphism onto $(\mathbb{R} \setminus \{0\}) \times [1, \infty)$](results/product-homeomorphism.md).

The space is [disconnected](connected.md) and [locally injectively path connected](locally-injectively-path-connected.md), with [no isolated points](has-isolated-point.md). It is [metrizable](metrizable.md), [second countable](second-countable.md), and [weakly locally compact](weakly-locally-compact.md), but [not compact](compact.md), and it has [cardinality $\mathfrak{c}$](cardinality-c.md).
