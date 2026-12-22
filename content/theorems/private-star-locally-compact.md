---
name: Local compactness of private stars
kind: transfer
operator: private-star
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.PrivateStar.locallyCompact_iff
---
## Statement

The [private star](../operators/private-star.md) is locally compact
if and only if $X$ is locally compact.

## Proof

Suppose $X$ is locally compact. The open
[private extension](private-extension-locally-compact.md) supplies a
basis of compact neighbourhoods at each of its points. The set $R$ is
compact since any member of an open cover containing $r$ covers $R$.
Conversely, intersect a basis of compact neighbourhoods with the
closed subspace $X$. $\blacksquare$
