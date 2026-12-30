---
name: Compact intersections and subsequences under hereditary paracompactness
kind: general
concerns: {properties: [hereditarily-paracompact, sequential, compact]}
status: lean
lean: TopologyByExample.CompactRadialLayers.stable_hp
---
## Statement

Let $A$ be sequentially closed in a
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space $X$. Then $A\cap C$ is compact for every compact subset $C$ of
$X$. Also every sequence in $A$ has a subsequence all of whose cluster
points in $X$ lie in $A$.

## Proof

Every compact $C$ is
[sequentially compact](countably-compact-hereditarily-paracompact-implies-sequentially-compact.md).
A convergent subsequence of a sequence in $A\cap C$ with limit in $C$
also has its limit in $A$. Thus $A\cap C$ is sequentially compact,
hence [countably compact](sequentially-compact-implies-countably-compact.md).
It is [compact](paracompact-countably-compact-implies-compact.md)
because it is paracompact.

For a sequence in $A$, the closure of its range is separable and
hereditarily paracompact, hence
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
There we can pass to a [subsequence converging to all its cluster
points](sequentially-closed-compact-intersections.md). Every cluster
point in $X$ belongs to this closed subspace and remains a cluster
point there. Thus it lies in $A$ by sequential closedness. $\blacksquare$
