---
name: A thin Hurewicz set of reals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThinHurewicz.Space
  module: TopologyByExample.Spaces.ThinHurewicz
forms:
  subject: the thin Hurewicz set
---
## Definition

Choose a subset $A$ of the [real line](../real-line/index.md) of size
[$\mathfrak b$](../../axioms/bounding-number-aleph-one.md) which is
[Hurewicz in every finite power](../../properties/omega-hurewicz.md)
and contains no nonempty perfect subset. Here a perfect set is a
closed subset of the line without isolated points. Such a choice is
[possible using a bounding scale](../../theorems/hurewicz-finite-power-real-example.md).
Give $A$ the subspace topology.

## Description

The space is [uncountable](countable.md), yet its
[compact subsets are countable](compact-sets-countable.md).
It cannot be [K-analytic](../../properties/k-analytic.md), since
[functional countability would follow](../../theorems/k-analytic-compact-sets-countable-imply-functionally-countable.md)
and the inclusion into the line has uncountable range.
