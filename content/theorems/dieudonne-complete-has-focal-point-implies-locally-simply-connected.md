---
name: A space that is Dieudonné complete and has a focal point is locally simply connected
kind: implication
hypotheses:
- dieudonne-complete
- has-focal-point
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T285
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T285 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is Dieudonné complete](../properties/dieudonne-complete.md) and [has a focal point](../properties/has-focal-point.md), then $X$ [is locally simply connected](../properties/locally-simply-connected.md).

## Proof

$X$ [is ultraconnected](has-focal-point-implies-ultraconnected.md), [is strongly connected](ultraconnected-implies-strongly-connected.md), and [is completely regular](dieudonne-complete-implies-completely-regular.md). It follows that $X$ [is indiscrete](strongly-connected-completely-regular-implies-indiscrete.md), [is hyperconnected](indiscrete-implies-hyperconnected.md), and [is perfectly normal](indiscrete-perfectly-normal.md).

It follows that $X$ [is completely normal](perfectly-normal-implies-completely-normal.md), [is hereditarily connected](hyperconnected-completely-normal-implies-hereditarily-connected.md), and [is locally contractible](hereditarily-connected-implies-locally-contractible.md). Thus $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is Dieudonné complete and has a focal point.
* [The space of rational numbers](../spaces/rationals/index.md) is Dieudonné complete and is not locally simply connected.
* [Integer broom](../spaces/integer-broom/index.md) has a focal point and is not locally simply connected.
