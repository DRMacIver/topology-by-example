---
name: Compactness of private stars
kind: transfer
operator: private-star
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.PrivateStar.compact_iff
---
## Statement

The [private star](../operators/private-star.md) is compact
if and only if $X$ is compact.

## Proof

If $X$ is compact, its [private extension](private-extension-compact.md)
is compact, and adjoining one point preserves compactness. Conversely,
$X$ is closed in the star. $\blacksquare$
