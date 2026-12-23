---
name: "Finite blade fan over the Cantor set with one dense set declared open"
construction:
  operator: finite-blade-fan
  args: [one-dense-cantor-set]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.BladeFan TopologyByExample.OneDenseCantor.Space none"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the finite blade fan over the Cantor set with one dense set declared open"
---
## Definition

Let $X$ be [the Cantor set with one dense set declared open](../one-dense-cantor-set/index.md). The space is the [finite blade fan](../../operators/finite-blade-fan.md) $\Phi_{0}(X)$ over $X$. Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. The fan consists of an apex $\infty$ and one blade $\{y\}\times(0,1]$ for each $y\in X\times C$. The open sets are the unions of sets $U\setminus E$, where $U$ is open in the [uniform-height cone](../../operators/uniform-cone.md) over $X\times C$ and $E$ is contained in the union of finitely many blades and contains only points $(y,t)$ with $t\ge\varepsilon$ for some $\varepsilon>0$.

## Description

The space $\Phi_{0}(X)$ is [neither semiregular nor countably paracompact](../../theorems/finite-blade-fan-not-semiregular.md). Since $X$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the apex is a [dispersion point](../../theorems/finite-blade-fan-dispersion.md). The fan is not strongly connected.

The space $X$ is [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md), and so is [the fan](../../theorems/finite-blade-fan-separation.md). Moreover, $X$ is [pseudocompact](../one-dense-cantor-set/pseudocompact.md), and it satisfies [the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md). [Both statements are also true of the fan](../../theorems/finite-blade-fan-open-sets.md).

The fan is [neither metacompact nor Lindelöf](../../theorems/finite-blade-fan-coverings.md). Since $X$ is [second countable](../one-dense-cantor-set/second-countable.md) and [a $G_\delta$ space](../one-dense-cantor-set/gdelta-space.md), the fan is a $G_\delta$ space too, and so it is [countably metacompact](../../theorems/gdelta-space-implies-countably-metacompact.md). As $X$ is [separable](../../theorems/second-countable-implies-separable.md) and [first countable](../../theorems/second-countable-implies-first-countable.md), [so is the fan](../../theorems/finite-blade-fan-bases.md). The space $X$ is [not of the second category](../one-dense-cantor-set/second-category.md), and [the same holds for the fan](../../theorems/finite-blade-fan-category.md). Since $X$ has [cardinality at most $\mathfrak c$](../../theorems/cardinality-c-implies-cardinality-at-most-c.md), the fan has [cardinality $\mathfrak c$](../../theorems/finite-blade-fan-cardinality.md).
