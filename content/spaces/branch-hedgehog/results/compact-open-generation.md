---
name: The homeomorphism group and the space of self-maps are not compactly generated
status: lean
lean: TopologyByExample.BranchHedgehog.not_generated
---
## Statement

Let $X$ be the [hedgehog with branch-dependent neighbourhoods](../index.md)
and let $G$ be its homeomorphism group with the subspace topology from
$C(X,X)$. In the compact-open topology neither $G$ nor $C(X,X)$ is
[compactly generated](../../../properties/k2-space.md).

## Proof

If $G$ were compactly generated, use its inclusion into
$C(X,X)$ for both maps in the
[composition theorem for families](../../../theorems/compact-open-composition-families.md).
Squaring would then be continuous as a map into $C(X,X)$,
hence also as a map into $G$. This contradicts the
[discontinuity of squaring](compact-open-squaring.md).

If $C(X,X)$ were compactly generated, the same theorem
with both families equal to the identity would make squaring
continuous on $C(X,X)$. Restricting to $G$ gives the same
contradiction. $\blacksquare$
