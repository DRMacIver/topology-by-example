---
name: Uniform ultrafilter attachment to the diagonal sequence line
construction:
  operator: ultrafilter-attachment
  args: [diagonal-sequence-line]
lean:
  type: TopologyByExample.UniformAttachment TopologyByExample.DiagonalSequenceLine
  module: TopologyByExample.Operators.UniformAttachment
forms:
  subject: the uniform ultrafilter attachment to the diagonal sequence line
---
## Definition

Let $D$ be the [diagonal sequence line](../diagonal-sequence-line/index.md)
and $A=\omega_1\times\mathbb N$ the
[uniform ultrafilter space](../uniform-ultrafilter-omega1/index.md).
In the [uniform ultrafilter attachment](../../operators/ultrafilter-attachment.md)
$\mathcal U(D)$, a nonempty subset of $A\sqcup D$ is open exactly when
its trace on $D$ is open in $D$ and its trace on $A$ belongs to the
chosen ultrafilter.

## Description

The [clopen base](../diagonal-sequence-line/zero-dimensional.md)
of the Hausdorff space $D$ separates any two points, so $D$ is
[totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md).
Thus $\mathcal U(D)$ is [biconnected](../../theorems/uniform-attachment-biconnected.md).
It is [T₁](../../theorems/uniform-attachment-t1.md) and has
[no countable dispersion set](../../theorems/uniform-attachment-no-countable-dispersion.md).

The [failure of countable metacompactness in $D$](../diagonal-sequence-line/countably-metacompact.md)
[persists in the attachment](../../theorems/uniform-attachment-countably-metacompact.md).
Replacing $D$ by the
[discrete double power set of the reals](../uniform-attachment-discrete-supercontinuum/index.md)
gives a countably metacompact example.
