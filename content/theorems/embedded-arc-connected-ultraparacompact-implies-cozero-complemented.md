---
name: A space that is connected by embedded arcs and ultraparacompact is cozero complemented
kind: implication
hypotheses:
- embedded-arc-connected
- ultraparacompact
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.ForbiddenTriples.T516
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T516 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is cozero complemented](../properties/cozero-complemented.md).

## Proof

$X$ [is arc connected](embedded-arc-connected-implies-arc-connected.md), [is path connected](arc-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](embedded-arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is perfectly normal](indiscrete-perfectly-normal.md).

Thus $X$ [is cozero complemented](perfectly-normal-implies-cozero-complemented.md). $\blacksquare$

## Examples

* [The long circle](../spaces/long-circle/index.md) is not cozero complemented and is connected by embedded arcs.
* [The Michael line](../spaces/michael-line/index.md) is not cozero complemented and is ultraparacompact.
* [The empty space](../spaces/empty-space/index.md) is connected by embedded arcs and is ultraparacompact.
