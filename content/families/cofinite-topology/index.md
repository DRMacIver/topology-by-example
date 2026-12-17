---
name: Cofinite topologies
aliases: [finite complement topology]
parameters: a set $X$
conditions:
  - {id: countable, statement: "$X$ is countable", lean: Countable X, property: countable}
  - {id: infinite, statement: "$X$ is infinite", lean: Infinite X, property: "~finite"}
  - id: uncountable
    statement: "$X$ is uncountable"
    lean: Uncountable X
    property: "~countable"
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

If $X$ is finite, every subset is closed and the topology is discrete, so the
interest lies in infinite sets.

Whatever the size of $X$, every singleton is closed, so the space is
[T₁](values/t1.md). It is [compact](values/compact.md), indeed
[every subset is compact](results/every-subset-compact.md),
[sequentially compact](values/sequentially-compact.md), [separable](values/separable.md) and
[locally connected](values/locally-connected.md).

When $X$ is infinite, [any two nonempty open sets meet](results/open-sets-meet.md).
So the space is [not Hausdorff](values/not-hausdorff.md), it is
[connected](values/connected.md),
and [every continuous map from it to a Hausdorff space is constant](results/maps-to-hausdorff-constant.md).
Being T₁ but not Hausdorff, it is not regular, since
[T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and
[Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md); so it is not
[completely regular](../../theorems/completely-regular-implies-regular.md), and it is
not normal, since [T₁ spaces are R₀](../../theorems/t1-implies-r0.md) and
[normal R₀ spaces are completely regular](../../theorems/normal-r0-implies-completely-regular.md).
[Every infinite subset is dense](results/infinite-sets-dense.md), and
[an injective sequence converges to every point](results/injective-sequences-converge-everywhere.md).

The size of $X$ decides the countability properties and path connectedness. If
$X$ is countable, the space is [second countable](values/second-countable.md),
but [the only point joined to a point $x$ by a path is $x$ itself](results/path-components-points.md),
so for infinite $X$ the space is [not path connected](values/not-path-connected.md). If
$X$ is uncountable, the space is [not first countable](values/not-first-countable.md).
Since [every injective map from a T₁ space into the space is continuous](results/injective-maps-continuous.md),
any injection of $[0, 1]$ into $X$ is an injective path. So when $X$ has at least the
cardinality of the continuum, the space is [injectively path connected](values/injectively-path-connected.md)
and [locally injectively path connected](values/locally-injectively-path-connected.md), and hence
[path connected](../../theorems/injectively-path-connected-implies-path-connected.md)
and [locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md). Thus a countably
infinite set gives a second countable, connected, locally connected space with no
nonconstant paths, and a set of the cardinality of the continuum gives an
injectively path connected, locally injectively path connected space that is not first countable.
