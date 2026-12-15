---
name: A space that is basically disconnected and hereditarily realcompact is zero-dimensional
kind: implication
hypotheses:
- basically-disconnected
- hereditarily-realcompact
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T591
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T591 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is hereditarily realcompact](../properties/hereditarily-realcompact.md), then $X$ [is zero-dimensional](../properties/zero-dimensional.md).

## Proof

$X$ [is realcompact](hereditarily-realcompact-implies-realcompact.md), [is completely regular](realcompact-implies-completely-regular.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). Thus $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is hereditarily realcompact.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is basically disconnected and is not zero-dimensional.
* [The circle](../spaces/circle/index.md) is hereditarily realcompact and is not zero-dimensional.
