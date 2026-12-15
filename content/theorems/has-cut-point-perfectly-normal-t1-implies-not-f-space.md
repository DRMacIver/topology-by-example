---
name: A space that has a cut point and is perfectly normal T₁ is not an F-space
kind: implication
hypotheses:
- has-cut-point
- perfectly-normal-t1
conclusion: ~f-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T092
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T092 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has a cut point](../properties/has-cut-point.md) and [is perfectly normal T₁](../properties/perfectly-normal-t1.md), then $X$ [is not an F-space](../properties/f-space.md).

## Proof

$X$ [is perfectly normal](perfectly-normal-t1-implies-perfectly-normal.md), [is cozero complemented](perfectly-normal-implies-cozero-complemented.md), and [is completely normal](perfectly-normal-implies-completely-normal.md). It follows that $X$ [is normal](completely-normal-implies-normal.md), [is R₀](perfectly-normal-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is T₁](perfectly-normal-t1-implies-t1.md), [is T₀](t1-implies-t0.md), and [is connected](has-cut-point-implies-connected.md). Every [space with at most one point](subsingleton-characterisation.md) has no cut point. Since $X$ has a cut point, it has at least two points.

It follows that $X$ [is not totally disconnected](connected-totally-disconnected-implies-subsingleton.md), [is not totally separated](totally-separated-implies-totally-disconnected.md), and [is not zero-dimensional](zero-dimensional-t0-implies-totally-separated.md). It follows that $X$ [is not strongly zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md) and [is not basically disconnected](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is not an F-space](f-space-cozero-complemented-implies-basically-disconnected.md). $\blacksquare$

## Examples

* [Integer broom](../spaces/integer-broom/index.md) is an F-space and has a cut point.
* [The empty space](../spaces/empty-space/index.md) is an F-space and is perfectly normal T₁.
* [The real line](../spaces/real-line/index.md) has a cut point and is perfectly normal T₁.
