---
name: A space that has a focal point and is proximal is $LC$
kind: implication
hypotheses:
- has-focal-point
- proximal
conclusion: lc
status: lean
lean: TopologyByExample.ForbiddenTriples.T139
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T139 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has a focal point](../properties/has-focal-point.md) and [is proximal](../properties/proximal.md), then $X$ [is $LC$](../properties/lc.md).

## Proof

$X$ [is ultraconnected](has-focal-point-implies-ultraconnected.md), [is strongly connected](ultraconnected-implies-strongly-connected.md), and [is completely regular](proximal-implies-completely-regular.md). It follows that $X$ [is indiscrete](strongly-connected-completely-regular-implies-indiscrete.md), [is hyperconnected](indiscrete-implies-hyperconnected.md), and [is perfectly normal](indiscrete-perfectly-normal.md).

It follows that $X$ [is completely normal](perfectly-normal-implies-completely-normal.md), [is hereditarily connected](hyperconnected-completely-normal-implies-hereditarily-connected.md), and [is locally contractible](hereditarily-connected-implies-locally-contractible.md). Thus $X$ [is $LC$](locally-contractible-implies-lc.md). $\blacksquare$

## Examples

* [Integer broom](../spaces/integer-broom/index.md) has a focal point and is not $LC$.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a focal point and is proximal.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not $LC$ and is proximal.
