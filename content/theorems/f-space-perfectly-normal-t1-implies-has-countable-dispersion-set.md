---
name: A space that is an F-space and perfectly normal T₁ has a countable dispersion set
kind: implication
hypotheses:
- f-space
- perfectly-normal-t1
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.ForbiddenTriples.T326
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T326 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is an F-space](../properties/f-space.md) and [is perfectly normal T₁](../properties/perfectly-normal-t1.md), then $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

$X$ [is perfectly normal](perfectly-normal-t1-implies-perfectly-normal.md), [is completely normal](perfectly-normal-implies-completely-normal.md), and [is normal](completely-normal-implies-normal.md). It follows that $X$ [is R₀](perfectly-normal-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is cozero complemented](perfectly-normal-implies-cozero-complemented.md).

It follows that $X$ [is basically disconnected](f-space-cozero-complemented-implies-basically-disconnected.md), [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). It follows that $X$ [is T₁](perfectly-normal-t1-implies-t1.md), [is T₀](t1-implies-t0.md), and [is totally separated](zero-dimensional-t0-implies-totally-separated.md).

It follows that $X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md). Thus $X$ [has a countable dispersion set](totally-disconnected-implies-countable-dispersion-set.md). $\blacksquare$

## Examples

* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is an F-space and has no countable dispersion set.
* [The empty space](../spaces/empty-space/index.md) is an F-space and is perfectly normal T₁.
* [The Euclidean plane](../spaces/plane/index.md) has no countable dispersion set and is perfectly normal T₁.
