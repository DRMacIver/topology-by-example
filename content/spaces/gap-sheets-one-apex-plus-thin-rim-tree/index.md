---
name: "Sum of the space of two sheets over a Hausdorff gap with one apex and the thin bridge tree on the rim of a punctured fan"
construction:
  operator: sum
  args: [gap-sheets-one-apex, thin-rim-tree]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "(TopologyByExample.GapSheets {true}) ⊕ TopologyByExample.ThinRim.Thin"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the disjoint sum of the space of two sheets over a Hausdorff gap with one apex and the thin bridge tree on the rim of a punctured fan"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with one apex](../gap-sheets-one-apex/index.md), and let $Y$ be the [thin bridge tree on the rim of a punctured fan](../thin-rim-tree/index.md). The space is the [disjoint sum](../../operators/sum.md) $X\sqcup Y$.

## Description

The space $X$ is [totally separated](../gap-sheets-one-apex/totally-separated.md), hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). The space $Y$ is [T₁](../thin-rim-tree/t1.md) and [perfectly normal](../thin-rim-tree/perfectly-normal.md). So it is [completely regular](../../theorems/normal-r0-implies-completely-regular.md), and hence it is also [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md). Therefore [the sum is functionally Hausdorff](../../theorems/sum-functionally-hausdorff.md). It is [not regular](../../theorems/sum-regular.md), because [$X$ is not regular](../gap-sheets-one-apex/regular.md). The space $X$ is [semiregular](../gap-sheets-one-apex/semiregular.md), and so is $Y$, since [regular spaces are semiregular](../../theorems/regular-implies-semiregular.md). Hence [the sum is semiregular](../../theorems/sum-semiregular.md).

The space $X$ is [countably paracompact](../gap-sheets-one-apex/countably-paracompact.md), and so is $Y$, as [perfectly normal spaces are countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md). Hence [the sum is countably paracompact](../../theorems/sum-countably-paracompact.md). It is [separable](../../theorems/sum-separable.md), since [$X$](../gap-sheets-one-apex/separable.md) and [$Y$](../thin-rim-tree/separable.md) are.

The space $X$ is [Fréchet–Urysohn](../gap-sheets-one-apex/frechet-urysohn.md), hence [sequential](../../theorems/frechet-urysohn-implies-sequential.md), and so it has [countable tightness](../../theorems/sequential-implies-countable-tightness.md). The space $Y$ also has [countable tightness](../thin-rim-tree/countable-tightness.md), but is [not sequential](../thin-rim-tree/sequential.md). So the sum has [countable tightness](../../theorems/sum-countable-tightness.md) but is [not sequential](../../theorems/sum-sequential.md).
