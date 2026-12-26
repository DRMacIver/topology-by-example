---
name: Stone–Čech remainder of the half-strip
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HalfCylinder.Space (Fin 1 → unitInterval)
  module: TopologyByExample.Spaces.HalfCylinderExact
forms:
  subject: the Stone–Čech remainder of the half-strip
---
## Definition

Let $I=[0,1]$ and give the half-strip $H=[0,\infty)\times I$ the
product topology. Take the complement of $H$ in its
[Stone–Čech compactification](../../glossary/stone-cech-compactification.md),
with the subspace topology.

## Description

This is a [compact](compact.md) [connected](connected.md)
[Hausdorff](t2.md) [F-space](f-space.md) of
[dimension two](dim-at-most-one.md). It is one of a family of
remainders of [every positive finite dimension](../../theorems/half-cylinder-dimension-exact.md).
Their [disjoint union](../half-cylinder-sum/index.md) has unbounded
dimension.
