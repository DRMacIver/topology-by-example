---
name: One-point space
aliases: [singleton, the point]
cross_ids:
  pi-base: S000162
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: Unit
  module: Mathlib.Topology.Order
references:
  - {source: steen-seebach-2e, locator: "Example 1", note: "the finite discrete topology, a family that includes this space"}
forms:
  subject: the one-point space
---
## Definition

The one-point space is the set $\{\ast\}$ with its only topology,
$\{\emptyset, \{\ast\}\}$.

## Description

The space [has at most one point](subsingleton.md), so it is
[finite](../../theorems/subsingleton-implies-finite.md),
[discrete](../../theorems/subsingleton-implies-discrete.md) and
[indiscrete](../../theorems/subsingleton-implies-indiscrete.md). Being discrete,
it is metrizable, since
[discrete spaces are metrizable](../../theorems/discrete-implies-metrizable.md).
