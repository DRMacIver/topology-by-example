---
name: A space that is basically disconnected and hereditarily realcompact is countable-dimensional
kind: implication
hypotheses:
- basically-disconnected
- hereditarily-realcompact
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T866
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T866 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is hereditarily realcompact](../properties/hereditarily-realcompact.md), then $X$ [is countable-dimensional](../properties/countable-dimensional.md).

## Proof

$X$ [is realcompact](hereditarily-realcompact-implies-realcompact.md), [is completely regular](realcompact-implies-completely-regular.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md).

Thus $X$ [is countable-dimensional](zero-dimensional-implies-countable-dimensional.md). $\blacksquare$

## Examples

* [The Scott topology on the real line](../spaces/real-scott/index.md) is basically disconnected and is not countable-dimensional.
* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is hereditarily realcompact.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is not countable-dimensional and is hereditarily realcompact.
