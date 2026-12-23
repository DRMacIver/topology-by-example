---
name: "Countable blade fan over the stratified product of the Cantor set and an interval"
construction:
  operator: countable-blade-fan
  args: [stratified-strip]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.BladeFan TopologyByExample.StratifiedStrip.Space (some false)"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the countable blade fan over the stratified product of the Cantor set and an interval"
---
## Definition

Let $X$ be [the stratified product of the Cantor set and an interval](../stratified-strip/index.md). The space is the [countable blade fan](../../operators/countable-blade-fan.md) $\Phi_{1}(X)$ over $X$. Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. The fan consists of an apex $\infty$ and one blade $\{y\}\times(0,1]$ for each $y\in X\times C$. The open sets are the unions of sets $U\setminus E$, where $U$ is open in the [uniform-height cone](../../operators/uniform-cone.md) over $X\times C$ and $E$ meets only countably many blades.

## Description

The space $\Phi_{1}(X)$ is [anticompact](../../theorems/countable-blade-fan-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. Since $X$ is [totally disconnected](../stratified-strip/totally-disconnected.md), the apex is a [dispersion point](../../theorems/countable-blade-fan-dispersion.md). The fan is not strongly connected.

The space $X$ is [functionally Hausdorff](../stratified-strip/functionally-hausdorff.md), and so is [the fan](../../theorems/countable-blade-fan-separation.md). Moreover, $X$ is [pseudocompact](../stratified-strip/pseudocompact.md), and it satisfies [the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md). [Both statements are also true of the fan](../../theorems/countable-blade-fan-open-sets.md).

The fan is [neither Lindelöf nor countably metacompact](../../theorems/countable-blade-fan-coverings.md). The space $X$ is [not of the second category](../stratified-strip/second-category.md), and [the same holds for the fan](../../theorems/countable-blade-fan-category.md). Since $X$ has [cardinality at most $\mathfrak c$](../../theorems/cardinality-c-implies-cardinality-at-most-c.md), the fan has [cardinality $\mathfrak c$](../../theorems/countable-blade-fan-cardinality.md).
