---
name: "Layered blade fan over the space of rational numbers"
construction:
  operator: layered-blade-fan
  args: [rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.BladeFan ℚ (some true)"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the layered blade fan over the space of rational numbers"
---
## Definition

Let $X$ be [the space of rational numbers](../rationals/index.md). The space is the [layered blade fan](../../operators/layered-blade-fan.md) $\Phi_{1}^{\ast}(X)$ over $X$. Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. The fan consists of an apex $\infty$ and one blade $\{y\}\times(0,1]$ for each $y\in X\times C$. Each blade has a level, which is a natural number. The open sets are the unions of sets $U\setminus E$, where $U$ is open in the [uniform-height cone](../../operators/uniform-cone.md) over $X\times C$ and, for some $n$, the set $E$ meets only countably many blades of level at least $n$.

## Description

The space $\Phi_{1}^{\ast}(X)$ is [anticompact](../../theorems/layered-blade-fan-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. Since $X$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the apex is a [dispersion point](../../theorems/layered-blade-fan-dispersion.md). The fan is not strongly connected.

The space $X$ is [functionally Hausdorff](../../theorems/submetrizable-implies-functionally-hausdorff.md), and so is [the fan](../../theorems/layered-blade-fan-separation.md). Moreover, $X$ is [not pseudocompact](../../theorems/fully-t4-pseudocompact-implies-compact.md), and it satisfies [the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md). [Both statements are also true of the fan](../../theorems/layered-blade-fan-open-sets.md).

The fan is [countably metacompact](../../theorems/layered-blade-fan-coverings.md), but it is neither metacompact nor Lindelöf. It is [meagre in itself](../../theorems/layered-blade-fan-category.md). Since $X$ has [cardinality at most $\mathfrak c$](../../theorems/cardinality-less-than-c-implies-cardinality-at-most-c.md), the fan has [cardinality $\mathfrak c$](../../theorems/layered-blade-fan-cardinality.md).
