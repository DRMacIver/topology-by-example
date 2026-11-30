---
name: Empty space
aliases: [the empty set]
cross_ids:
  pi-base: S000163
construction: base
lean:
  type: Empty
  module: Mathlib.Topology.Order
forms:
  subject: the empty space
---
## Definition

The empty space is the empty set $\emptyset$ with its only topology,
$\{\emptyset\}$.

## Description

The space [has at most one point](subsingleton.md), so it is
[discrete](../../theorems/subsingleton-implies-discrete.md),
[indiscrete](../../theorems/subsingleton-implies-indiscrete.md) and
[finite](../../theorems/subsingleton-implies-finite.md). Since the empty set
counts as connected, it is
[connected](../../theorems/indiscrete-connected.md). It is the only space
with no points. It is [not of second category](second-category.md), being the
union of the empty family of nowhere dense sets.
