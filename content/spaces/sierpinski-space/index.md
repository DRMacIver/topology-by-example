---
name: Sierpiński space
aliases: [Sierpinski space]
cross_ids:
  steen-seebach: [11]
  pi-base: S000010
construction: base
lean:
  type: Prop
  module: Mathlib.Topology.Order
forms:
  subject: the Sierpiński space
---
## Definition

Sierpiński space is the two-point set $\{0, 1\}$ whose open sets are
$\emptyset$, $\{1\}$ and $\{0, 1\}$.

## Description

Being [finite](finite.md), it is
[countable](../../theorems/finite-implies-countable.md) and
[second countable](../../theorems/finite-implies-second-countable.md), and hence
first countable, separable and Lindelöf, since
[second countable spaces are first countable](../../theorems/second-countable-implies-first-countable.md),
[separable](../../theorems/second-countable-implies-separable.md) and
[Lindelöf](../../theorems/second-countable-implies-lindelof.md). It is not
[Hausdorff](t2.md), and therefore, since
[metrizable spaces are Hausdorff](../../theorems/metrizable-implies-t2.md), not
metrizable. So a finite space need not be Hausdorff.
