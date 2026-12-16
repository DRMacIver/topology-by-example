---
name: Particular point topology on the double power set of the reals with an extra point
construction:
  operator: closed-extension
  args: [discrete-supercontinuum]
lean:
  type: TopologyByExample.ClosedExtension TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
  module: TopologyByExample.Operators.ConsolidatedPart01
forms:
  subject: the closed extension of the discrete double power set of the reals
---
## Definition

Let $D=\mathcal P(\mathcal P(\mathbb R))$ have the
[discrete topology](../discrete-supercontinuum/index.md).
In its [closed extension](../../operators/closed-extension.md)
$D^+=D\cup\{p\}$, a set is open if it is empty or contains $p$.
This is a [particular point topology](../../families/particular-point-topologies/index.md).

## Description

The singleton $\{p\}$ is dense, so $D^+$ is
[separable](../../theorems/closed-extension-separable.md) despite having
[cardinality greater than $2^{\mathfrak c}$](../../theorems/closed-extension-cardinality-at-most-2-to-c.md).
The point $p$ is also a
[dispersion point](../../theorems/closed-extension-dispersion-point.md),
since removing it leaves the discrete space $D$.

The space is [hyperconnected](../../theorems/closed-extension-hyperconnected.md).
It is [not countably metacompact](../../theorems/closed-extension-countably-metacompact.md),
since $D$ is not countably compact. Indeed, choose distinct $d_n\in D$.
Their singletons together with the complement of their range give a
countable open cover of $D$ without a finite subcover. Compare the
[uniform ultrafilter attachment to $D$](../uniform-attachment-discrete-supercontinuum/index.md).
