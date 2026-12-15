---
name: A space that is basically disconnected and a continuum is countable-dimensional
kind: implication
hypotheses:
- basically-disconnected
- continuum-space
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T785
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T785 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is a continuum](../properties/continuum-space.md), then $X$ [is countable-dimensional](../properties/countable-dimensional.md).

## Proof

$X$ [is compact](continuum-space-implies-compact.md), [is Hausdorff](continuum-space-implies-t2.md), and [is realcompact](compact-hausdorff-implies-realcompact.md). It follows that $X$ [is completely regular](realcompact-implies-completely-regular.md), [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md).

Thus $X$ [is countable-dimensional](zero-dimensional-implies-countable-dimensional.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is a continuum.
* [The Scott topology on the real line](../spaces/real-scott/index.md) is basically disconnected and is not countable-dimensional.
* [The Hilbert cube](../spaces/hilbert-cube/index.md) is a continuum and is not countable-dimensional.
