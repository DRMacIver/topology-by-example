---
name: A space that is arc connected and ultraparacompact is locally connected
kind: implication
hypotheses:
- arc-connected
- ultraparacompact
conclusion: locally-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T556
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T556 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is arc connected](../properties/arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is locally connected](../properties/locally-connected.md).

## Proof

$X$ [is injectively path connected](arc-connected-implies-injectively-path-connected.md), [is path connected](injectively-path-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is hyperconnected](indiscrete-implies-hyperconnected.md).

Thus $X$ [is locally connected](open-sets-meet-locally-connected.md). $\blacksquare$

## Examples

* [The comb space](../spaces/comb-space/index.md) is arc connected and is not locally connected.
* [The empty space](../spaces/empty-space/index.md) is arc connected and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally connected and is ultraparacompact.
