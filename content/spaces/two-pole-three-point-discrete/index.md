---
name: Two-pole extension of three discrete points
construction:
  operator: two-pole-extension
  args: [three-point-discrete]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: euler-minus-one, status: lean, lean: TopologyByExample.TwoPoleExtension.three_euler}
lean:
  type: TopologyByExample.TwoPoleExtension.Three
  module: TopologyByExample.Theorems.TwoPoleEuler
forms:
  subject: the two-pole extension of three discrete points
---
## Definition

Take the [two-pole extension](../../operators/two-pole-extension.md)
of the [three-point discrete space](../three-point-discrete/index.md).
The three original points are isolated. Every open set containing
either pole contains all three original points.

## Description

Deleting either pole gives a contractible open set.
The two sets meet in the original three-point space, so the
[Euler characteristic](../../theorems/two-pole-euler-characteristic.md)
is $1+1-3=-1$. Hence the [sum with a rationally acyclic space](../../theorems/sum-euler-minus-one.md)
has Euler characteristic zero.
