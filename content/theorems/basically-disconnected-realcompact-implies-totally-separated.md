---
name: A space that is basically disconnected and realcompact is totally separated
kind: implication
hypotheses:
- basically-disconnected
- realcompact
conclusion: totally-separated
status: lean
lean: TopologyByExample.ForbiddenTriples.T309
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T309 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is realcompact](../properties/realcompact.md), then $X$ [is totally separated](../properties/totally-separated.md).

## Proof

$X$ [is completely regular](realcompact-implies-completely-regular.md), [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). It follows that $X$ [is Hausdorff](realcompact-implies-hausdorff.md), [is sober](t2-implies-sober.md), and [is T₀](sober-implies-t0.md).

Thus $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is realcompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is basically disconnected and is not totally separated.
* [The circle](../spaces/circle/index.md) is realcompact and is not totally separated.
