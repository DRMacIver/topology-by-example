---
name: Anticompactness of uniform ultrafilter attachments
kind: transfer
operator: ultrafilter-attachment
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.UniformAttachment.anticompact_iff
---
## Statement

The [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ is [anticompact](../properties/anticompact.md)
if and only if $X$ is anticompact.

## Proof

Every compact subset of $X$ remains compact in the attachment.
Conversely, suppose $X$ is anticompact and $C$ is a compact subset
of $\mathcal U(X)$. Since [$X$ is closed](ultrafilter-attachment-closed-base.md),
$C\cap X$ is compact and hence finite. The
[projection onto the core](uniform-attachment-projection.md) maps
$C$ to a compact set containing every core point of $C$.
[Every compact subset of the core is finite](../spaces/uniform-ultrafilter-omega1/sigma-compact.md),
so $C$ is finite. $\blacksquare$
