---
name: 'Cofinite-point extension of the large rigid dyadic continuum'
aliases: []
construction:
  operator: cofinite-point
  args: [large-rigid-dyadic-continuum]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: inseparable-point, status: lean, lean: TopologyByExample.rigidCube_inseparable}
lean:
  type: TopologyByExample.CofinitePoint TopologyByExample.RigidCubeQuotient.Continuum
  module: TopologyByExample.Spaces.InseparablePointExamples
forms:
  subject: 'the cofinite-point extension of the large rigid dyadic continuum'
---
## Definition

Let $X$ be [the large rigid dyadic continuum](../large-rigid-dyadic-continuum/index.md).
Form the [cofinite-point extension](../../operators/cofinite-point.md) by adjoining a point $p$. The open sets are the open subsets of $X$ together with the sets $U \cup \{p\}$ for which $U$ is open in $X$ and $X \setminus U$ is finite.

## Description

The extension is [compact](../../theorems/cofinite-point-compact.md). In any open cover, a member containing $p$ leaves only finitely many points to cover.
