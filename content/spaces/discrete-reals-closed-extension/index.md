---
name: Closed extension of the uncountable discrete space
construction:
  operator: closed-extension
  args: [discrete-reals]
lean:
  type: "TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)"
  module: TopologyByExample.Operators.ConsolidatedPart01
forms:
  subject: the closed extension of the uncountable discrete space
---
## Definition

The space is the [closed extension](../../operators/closed-extension.md) of the [uncountable discrete space](../discrete-reals/index.md): the set $\mathbb{R} \cup \{p\}$ whose nonempty open sets are the subsets containing $p$.

## Description

The uncountable discrete space is paracompact, metacompact, countably paracompact, countably metacompact and has a $\sigma$-locally finite base, while it is not pseudocompact. Its closed extension is [hyperconnected](../../theorems/closed-extension-hyperconnected.md) (hence pseudocompact), while it is [not paracompact](../../theorems/closed-extension-paracompact.md), [not metacompact](../../theorems/closed-extension-metacompact.md), [not countably paracompact](../../theorems/closed-extension-countably-paracompact.md), [not countably metacompact](../../theorems/closed-extension-countably-metacompact.md) and [does not have a $\sigma$-locally finite base](../../theorems/closed-extension-sigma-locally-finite-base.md).
