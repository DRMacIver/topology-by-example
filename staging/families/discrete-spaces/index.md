---
name: Discrete spaces
aliases: [discrete topology]
parameters: a set $X$
conditions:
  - {id: countable, statement: "$X$ is countable", lean: Countable X, property: countable}
  - {id: infinite, statement: "$X$ is infinite", lean: Infinite X, property: "~finite"}
  - id: uncountable
    statement: "$X$ is uncountable"
    lean: Uncountable X
    property: "~countable"
    implies: [infinite]
  - {id: finite, statement: "$X$ is finite", lean: Finite X, property: finite}
  - {id: nontrivial, statement: "$X$ has at least two points", lean: Nontrivial X, property: "~subsingleton"}
lean:
  binders: "(X : Type u) [TopologicalSpace X] [DiscreteTopology X]"
  space: X
references:
  - {source: steen-seebach-2e, locator: "Examples 1-3", note: "the discrete topology on finite, countably infinite and uncountable sets"}
forms:
  subject: a discrete space
---
## Definition

The **discrete topology** on a set $X$ is the topology in which every subset of
$X$ is open. A space with this topology is a **discrete space**.

## Description

A [discrete space](values/discrete.md) is
[metrizable](../../theorems/discrete-implies-metrizable.md) and
[weakly locally compact](../../theorems/discrete-implies-weakly-locally-compact.md),
whatever the size of $X$. Every bijection between two sets is a homeomorphism
of their discrete topologies, so the cardinality of $X$ decides everything else.

If $X$ is [finite](values/finite.md), the space is compact, since
[finite spaces are compact](../../theorems/finite-implies-compact.md). If $X$
[has at least two points](values/nontrivial.md), the space is not connected, since
[connected discrete spaces have at most one point](../../theorems/discrete-connected-implies-subsingleton.md).
A finite discrete space with at least two points is therefore compact but not
connected. If $X$ is
infinite, the space is [not finite](values/infinite.md), and so it is not compact,
since
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md).
If $X$ is countable, the space is [countable](values/countable.md), and so it is
σ-compact and Lindelöf, since
[countable spaces are σ-compact](../../theorems/countable-implies-sigma-compact.md)
and [countable spaces are Lindelöf](../../theorems/countable-implies-lindelof.md).
If $X$ is uncountable, the space is [not countable](values/uncountable.md), so it
does not have [countable extent](../../properties/countable-extent.md), since
[discrete spaces with countable extent are countable](../../theorems/discrete-countable-extent-implies-countable.md),
and so it is not Lindelöf, since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md).
An uncountable discrete space is therefore a metrizable space that is not
Lindelöf, and so, since
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md),
not second countable.
