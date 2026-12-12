---
name: Sierpiński space
aliases: [Sierpinski space]
cross_ids:
  steen-seebach: [11]
  pi-base: S000010
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: Prop
  module: Mathlib.Topology.Order
forms:
  subject: the Sierpiński space
---
## Definition

Sierpiński space is the two-point set $\{0, 1\}$ whose open sets are
$\emptyset$, $\{1\}$ and $\{0, 1\}$. It is the
[closed extension](../../operators/closed-extension.md) of the one-point space
$\{0\}$, the new point being $1$, and so the
[particular point topology](../../families/particular-point-topologies/index.md)
with one ordinary point.

## Description

Being [finite](finite.md), it is
[countable](../../theorems/finite-implies-countable.md) and
[second countable](../../theorems/finite-implies-second-countable.md), and hence
first countable, separable and Lindelöf, since
[second countable spaces are first countable](../../theorems/second-countable-implies-first-countable.md),
[separable](../../theorems/second-countable-implies-separable.md) and
[Lindelöf](../../theorems/second-countable-implies-lindelof.md). It is not
Hausdorff, since it is not even T₁ (below) and
[Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md), and therefore, since
[metrizable spaces are Hausdorff](../../theorems/metrizable-implies-t2.md), not
metrizable. So a finite space need not be Hausdorff.

Among the separation properties, it is [T₀](t0.md) and
[completely normal](completely-normal.md), hence normal, since
[completely normal spaces are normal](../../theorems/completely-normal-implies-normal.md),
but [not T₁](t1.md). It is not regular, since
[regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and
[Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md). So a normal
T₀ space need not be regular.

The point $1$ lies in every nonempty open set, so the space is
[path connected](path-connected.md) and
[locally path connected](locally-path-connected.md), hence connected and locally
connected. It is not totally disconnected, since
[totally disconnected spaces are T₁](../../theorems/totally-disconnected-implies-t1.md),
and not zero-dimensional, since
[zero-dimensional T₀ spaces are totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md)
and [totally separated spaces are totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md).
