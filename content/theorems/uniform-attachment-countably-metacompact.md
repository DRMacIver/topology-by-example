---
name: Countable metacompactness of uniform ultrafilter attachments
kind: transfer
operator: ultrafilter-attachment
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.UniformAttachment.countablyMetacompact_iff
---
## Statement

The [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ is [countably metacompact](../properties/countably-metacompact.md)
if and only if $X$ is countably metacompact.

## Proof

Take $g(\alpha,m)=m$ on the core $\omega_1\times\mathbb N$.
Every tail $\{a:g(a)\ge n\}$ belongs to the chosen ultrafilter,
so the [general attachment theorem](ultrafilter-attachment-countably-metacompact.md)
applies. $\blacksquare$
