---
name: Lines attached to the cofinite real line
construction:
  operator: attached-lines
  args: [cofinite-reals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AttachedLines (CofiniteTopology ℝ)
  module: TopologyByExample.Theorems.AttachedLineArcs
forms:
  subject: the space of lines attached to the cofinite real line
---
## Definition

Give $X=\mathbb{R}$ the [cofinite topology](../cofinite-reals/index.md).
[Attach a real line](../../operators/attached-lines.md) at each point
of $X$. Thus a set in $X\times\mathbb{R}$ is open precisely when
its trace on the zero section is open in $X$ and its trace on each
attached line is open in the usual topology of $\mathbb{R}$.

## Description

The cofinite real line is
[locally contractible](../../families/cofinite-topology/values/locally-contractible.md)
and [locally injectively path connected](../../families/cofinite-topology/values/locally-injectively-path-connected.md).
Attaching lines preserves
[local contractibility](../../theorems/attached-lines-locally-contractible.md)
and [local injective path connectedness](../../theorems/attached-lines-locally-injectively-path-connected.md).
Yet the resulting space is [not locally arc connected](locally-arc-connected.md).
It is [T₁](../../theorems/attached-lines-t1.md) and
[semiregular](../../theorems/attached-lines-semiregular.md), hence
[semi-Hausdorff](../../theorems/t1-semiregular-implies-semi-hausdorff.md).
