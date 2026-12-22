---
name: The T₁ property of uniform ultrafilter attachments
kind: transfer
operator: ultrafilter-attachment
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.UniformAttachment.t1_iff
---
## Statement

The [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ is [T₁](../properties/t1.md) if and only if $X$ is T₁.

## Proof

The space $X$ is a [closed subspace](ultrafilter-attachment-closed-base.md).
Thus T₁ passes to $X$, and conversely every singleton closed in $X$
is closed in the attachment. For each point of the core the complement
of its singleton is open, since it contains $X$ and has cofinite trace
on the core. $\blacksquare$
