---
name: Discrete spaces
aliases: [discrete topology]
parameters: a set $X$
conditions:
  - {id: countable, statement: "$X$ is countable", lean: Countable X}
  - {id: infinite, statement: "$X$ is infinite", lean: Infinite X}
  - id: uncountable
    statement: "$X$ is uncountable"
    lean: Uncountable X
    implies: [infinite]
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

Every [discrete](values/discrete.md) space is
[metrizable](../../theorems/discrete-implies-metrizable.md) and
[weakly locally compact](../../theorems/discrete-implies-weakly-locally-compact.md),
so the separation axioms all hold. What distinguishes one discrete space from
another is only the size of $X$. An infinite discrete space is
[not finite](values/infinite.md), so it is not compact, since
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md).
A countable discrete space is [countable](values/countable.md), so it is σ-compact
and Lindelöf, since
[countable spaces are σ-compact](../../theorems/countable-implies-sigma-compact.md)
and [countable spaces are Lindelöf](../../theorems/countable-implies-lindelof.md).
An uncountable discrete space is [not countable](values/uncountable.md), so it
does not have countable extent, since
[discrete spaces with countable extent are countable](../../theorems/discrete-countable-extent-implies-countable.md),
and so it is not Lindelöf, since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md).
