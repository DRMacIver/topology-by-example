---
name: Cofinite topology on a countably infinite set
aliases: [cofinite topology on the natural numbers, finite complement topology on a countable set, cofinite topology on ℕ]
family: cofinite-topology
hypothesis: [countable, infinite]
hypothesis_phrase: "$X$ is countably infinite"
order: 1
witness: {X: ℕ}
example: "the natural numbers $\\mathbb{N}$"
example_name: 'the cofinite topology on $\mathbb{N}$'
cross_ids:
  steen-seebach: [18]
  pi-base: S000015
construction: base
lean:
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
references:
  - {source: steen-seebach-2e, locator: "Example 18", note: "as the finite complement topology on a countable space"}
forms:
  subject: the cofinite topology on a countably infinite set
---
## Definition

A countably infinite set $X$ with the cofinite topology, whose open sets are
$\emptyset$ and the sets with finite complement. Any bijection of $X$ onto
$\mathbb{N}$ is a homeomorphism, so every such space is homeomorphic to the
cofinite topology on $\mathbb{N}$.

## Description

The space is [compact](../../families/cofinite-topology/values/compact.md),
[second countable](../../families/cofinite-topology/values/second-countable.md) and
[T₁](../../families/cofinite-topology/values/t1.md) but
[not Hausdorff](../../families/cofinite-topology/values/not-hausdorff.md), so these
three properties together do not give the Hausdorff property. It is
[connected](../../families/cofinite-topology/values/connected.md) and
[locally connected](../../families/cofinite-topology/values/locally-connected.md),
yet [not path connected](../../families/cofinite-topology/values/not-path-connected.md):
[the only point joined to a point $x$ by a path is $x$ itself](../../families/cofinite-topology/results/path-components-points.md).
So a connected, locally connected, second countable T₁ space need not be path
connected.
