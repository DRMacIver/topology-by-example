---
name: 'Strong star-Lindelöfness of private extensions'
kind: transfer
operator: private-extension
rule: iff-all
property: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.PointStar.private_iff
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ of $X$
is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md) if and only if $X$ is.

## Proof

*From $X$ to $P(X)$.* Restrict an open cover to the original copy of
$X$ and choose a countable set $A$ of points of $X$ with full star in the restricted cover.
Each original point $x$ lies in a cover member meeting $A$.
This member also contains both leaves of $x$.

*From $P(X)$ to $X$.* The projection sending each leaf to its owner is a
[continuous surjection](point-star-continuous-images.md). $\blacksquare$
