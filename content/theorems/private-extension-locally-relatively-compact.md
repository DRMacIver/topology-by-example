---
name: Local relative compactness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: locally-relatively-compact
status: lean
lean: TopologyByExample.PrivateExtension.locallyRelativelyCompact_iff
---
## Statement

The [private extension](../operators/private-extension.md) is locally relatively compact
if and only if $X$ is locally relatively compact.

## Proof

If $K$ is a closed compact neighbourhood of $\pi(z)$ in $X$, then
$E(K)$ is a closed neighbourhood of $z$ by continuity of $\pi$ and is
[compact](private-extension-compact.md). Conversely, restrict closed
compact neighbourhoods to the closed copy of $X$. $\blacksquare$
