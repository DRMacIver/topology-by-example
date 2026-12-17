---
name: Plane with rational pairs removed
aliases: [irrational-coordinate plane]
cross_ids:
  steen-seebach: [33]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IrrationalCoordinatePlane
  module: TopologyByExample.Spaces.IrrationalCoordinateProperties
references:
  - {source: steen-seebach-2e, locator: 'Example 33, item 2, pp. 62–63'}
forms:
  subject: the plane with rational pairs removed
---
## Definition

Give
$$
X = \mathbb{R}^2 \setminus \mathbb{Q}^2 = \{(x, y) \in \mathbb{R}^2 : x \notin \mathbb{Q} \text{ or } y \notin \mathbb{Q}\}
$$
the subspace topology from the Euclidean plane $\mathbb{R}^2$.

## Description

This space is [injectively path connected](injectively-path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md). It is [second countable](second-countable.md) and [completely metrizable](completely-metrizable.md), and has [cardinality $\mathfrak{c}$](cardinality-c.md). Every [compact subset has empty interior](results/compact-interiors.md), so the space is [not weakly locally compact](weakly-locally-compact.md) and, since [completely metrizable spaces are Baire](../../theorems/completely-metrizable-implies-baire.md), [not σ-compact](sigma-compact.md).
