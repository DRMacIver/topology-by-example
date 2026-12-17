---
name: Countable metacompactness and fence envelopes
kind: transfer
operator: fence-envelope
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.FenceEnvelope.countablyMetacompactSpace_iff
---
## Statement

The [fence envelope](../operators/fence-envelope.md) $E(X)$ is
[countably metacompact](../properties/countably-metacompact.md) if and
only if $X$ is countably metacompact.

## Proof

*If $X$ is countably metacompact.* For each $n\in\mathbb N$ the union of
columns $0$ through $2n$ is closed, since its complement satisfies the
fence condition. It is compact as a finite union of continuous images of
$X^*$, and hence countably metacompact. These initial segments and the
limit column form a [countable closed cover by countably metacompact
subspaces](countably-metacompact-countable-closed-cover.md), so the
envelope is countably metacompact.

*If $E(X)$ is countably metacompact.* Its
[limit column](fence-envelope-closed-subspace.md) is a closed copy of
$X$, so [countable metacompactness passes to it](closed-subspace-countably-metacompact.md). $\blacksquare$
