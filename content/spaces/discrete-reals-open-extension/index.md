---
name: Open extension of the uncountable discrete space
construction:
  operator: open-extension
  args: [discrete-reals]
lean:
  type: "TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)"
  module: TopologyByExample.Operators.SparseTwin001
forms:
  subject: the open extension of the uncountable discrete space
---
## Definition

The space is the [open extension](../../operators/open-extension.md) of the [uncountable discrete space](../discrete-reals/index.md): the set $\mathbb{R} \cup \{p\}$ whose open sets are the subsets of $\mathbb{R}$ together with the whole space.

## Description

The uncountable discrete space is anticompact, extremally disconnected, locally injectively path connected and has a $\sigma$-locally finite base, while it is neither Lindelöf nor $\sigma$-compact. Its open extension is [compact](../../theorems/open-extension-compact.md) (hence Lindelöf and $\sigma$-compact), infinite (hence not anticompact), [not extremally disconnected](../../theorems/open-extension-extremally-disconnected.md), [not locally injectively path connected](../../theorems/open-extension-locally-injectively-path-connected.md) and [does not have a $\sigma$-locally finite base](../../theorems/open-extension-sigma-locally-finite-base.md).
