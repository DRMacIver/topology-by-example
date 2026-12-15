---
name: Iterated two-pole extension of the cofinite naturals
construction:
  operator: two-pole-extension
  args: [cofinite-suspension]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoPoleExtension TopologyByExample.CofiniteSuspension.Space
  module: TopologyByExample.Spaces.TwoPoleExtension
forms:
  subject: the iterated two-pole extension of the cofinite naturals
---
## Definition

Take the [cofinite naturals with two excluded points](../cofinite-suspension/index.md)
and form their [two-pole extension](../../operators/two-pole-extension.md).
Each of the two new poles has a smallest neighbourhood containing all
the natural numbers and both of the first two excluded points.

## Description

Since the first extension is [path connected](../cofinite-suspension/path-connected.md),
the second is [simply connected](../../theorems/two-pole-extension-simply-connected.md).
Its [second homology is infinitely generated](results/second-homology.md),
although the space is [compact](../../theorems/two-pole-extension-compact.md)
and has [covering dimension at most one](../../theorems/two-pole-extension-dim-at-most-one.md).
