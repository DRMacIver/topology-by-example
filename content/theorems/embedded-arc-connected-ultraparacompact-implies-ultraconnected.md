---
name: A space that is connected by embedded arcs and ultraparacompact is ultraconnected
kind: implication
hypotheses:
- embedded-arc-connected
- ultraparacompact
conclusion: ultraconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T851
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T851 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is ultraconnected](../properties/ultraconnected.md).

## Proof

$X$ [is arc connected](embedded-arc-connected-implies-arc-connected.md), [is path connected](arc-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](embedded-arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md) and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md).

Thus $X$ [is ultraconnected](indiscrete-implies-ultraconnected.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is connected by embedded arcs and is not ultraconnected.
* [The empty space](../spaces/empty-space/index.md) is connected by embedded arcs and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) is not ultraconnected and is ultraparacompact.
