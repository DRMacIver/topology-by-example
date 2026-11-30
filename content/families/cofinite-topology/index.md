---
name: Cofinite topologies
aliases: [finite complement topology]
parameters: a set $X$
conditions:
  - {id: countable, statement: "$X$ is countable", lean: Countable X}
  - {id: infinite, statement: "$X$ is infinite", lean: Infinite X}
  - id: uncountable
    statement: "$X$ is uncountable"
    lean: Uncountable X
    implies: [infinite]
  - id: continuum
    statement: "$X$ has at least the cardinality $\\mathfrak{c}$ of the continuum"
    lean: "𝔠 ≤ #X"
    implies: [uncountable]
    implies_proof: "TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum"
lean:
  binders: "(X : Type u)"
  space: CofiniteTopology X
  module: TopologyByExample.Theorems.CofiniteTopology
references:
  - {source: steen-seebach-2e, locator: "Examples 18-19", note: "as the finite complement topology on a countable and on an uncountable set"}
forms:
  subject: a cofinite topology
---
## Definition

The **cofinite topology** on a set $X$ has as open sets $\emptyset$ and the sets
$U \subseteq X$ with $X \setminus U$ finite. These form a topology: a union of
such sets is empty or contains one of them, and the complement of an intersection
of two of them is the union of their two finite complements. The closed sets are
the finite sets and $X$ itself.

## Description

Every singleton is closed, so the space is [T₁](values/t1.md), and it is
[compact](values/compact.md), indeed
[every subset is compact](results/every-subset-compact.md). It is also
[sequentially compact](values/sequentially-compact.md), whatever the size of $X$.

When $X$ is infinite, [any two nonempty open sets meet](results/open-sets-meet.md),
so the space is [not Hausdorff](values/not-hausdorff.md), and it is
[connected](values/connected.md) and [locally connected](values/locally-connected.md).
[Every infinite subset is dense](results/infinite-sets-dense.md), so the space is
[separable](values/separable.md), and
[every continuous map to a Hausdorff space is constant](results/maps-to-hausdorff-constant.md).

The size of $X$ decides the rest. If $X$ is countable, the space is
[second countable](values/second-countable.md), but
[the only point joined to a point $x$ by a path is $x$ itself](results/path-components-points.md),
so for infinite $X$ the space is [not path connected](values/not-path-connected.md).
If $X$ is uncountable, the space is [not first countable](values/not-first-countable.md).
Since [every injective map from a T₁ space is continuous](results/injective-maps-continuous.md),
any injection of $[0, 1]$ is a path; so once $X$ has at least the cardinality of
the continuum the space is [path connected](values/path-connected.md) and
[locally path connected](values/locally-path-connected.md).
