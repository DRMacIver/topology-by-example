---
name: A space that has a cut point and is pseudometrizable is not an F-space
kind: implication
hypotheses:
- has-cut-point
- pseudometrizable
conclusion: ~f-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T223
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T223 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [has a cut point](../properties/has-cut-point.md) and [is pseudometrizable](../properties/pseudometrizable.md), then $X$ [is not an F-space](../properties/f-space.md).

## Proof

$X$ [is perfectly normal](pseudometrizable-implies-perfectly-normal.md), [is cozero complemented](perfectly-normal-implies-cozero-complemented.md), and [embeds in a topological $W$-group](pseudometrizable-implies-embeds-in-w-group.md). It follows that $X$ [is completely regular](embeds-in-w-group-implies-completely-regular.md), [is connected](has-cut-point-implies-connected.md), and [is completely normal](perfectly-normal-implies-completely-normal.md).

It follows that $X$ [is not hereditarily connected](hereditarily-connected-implies-no-cut-point.md), [is not hyperconnected](hyperconnected-completely-normal-implies-hereditarily-connected.md), and [is not indiscrete](indiscrete-implies-hyperconnected.md). It follows that $X$ [is not zero-dimensional](connected-zero-dimensional-implies-indiscrete.md), [is not strongly zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is not basically disconnected](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is not an F-space](f-space-cozero-complemented-implies-basically-disconnected.md). $\blacksquare$

## Examples

* [Integer broom](../spaces/integer-broom/index.md) is an F-space and has a cut point.
* [The empty space](../spaces/empty-space/index.md) is an F-space and is pseudometrizable.
* [The real line](../spaces/real-line/index.md) has a cut point and is pseudometrizable.
