---
name: A space that is injectively path connected and zero-dimensional is locally simply connected
kind: implication
hypotheses:
- injectively-path-connected
- zero-dimensional
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T656
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T656 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is injectively path connected](../properties/injectively-path-connected.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is locally simply connected](../properties/locally-simply-connected.md).

## Proof

$X$ [is path connected](injectively-path-connected-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is hyperconnected](indiscrete-implies-hyperconnected.md), [is perfectly normal](indiscrete-perfectly-normal.md), and [is completely normal](perfectly-normal-implies-completely-normal.md).

It follows that $X$ [is hereditarily connected](hyperconnected-completely-normal-implies-hereditarily-connected.md) and [is locally contractible](hereditarily-connected-implies-locally-contractible.md). Thus $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). $\blacksquare$

## Examples

* [The comb space](../spaces/comb-space/index.md) is injectively path connected and is not locally simply connected.
* [The empty space](../spaces/empty-space/index.md) is injectively path connected and is zero-dimensional.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not locally simply connected and is zero-dimensional.
