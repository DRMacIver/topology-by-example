---
name: A space that is connected by embedded arcs and ultraparacompact is ω-Menger
kind: implication
hypotheses:
- embedded-arc-connected
- ultraparacompact
conclusion: omega-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T749
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T749 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is ω-Menger](../properties/omega-menger.md).

## Proof

$X$ [is T₁](embedded-arc-connected-implies-t1.md), [is T₀](t1-implies-t0.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md). It follows that $X$ [is normal](ultranormal-implies-normal.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is countable-dimensional](zero-dimensional-implies-countable-dimensional.md). It follows that $X$ [is arc connected](embedded-arc-connected-implies-arc-connected.md), [is path connected](arc-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md).

It follows that $X$ [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), [is Noetherian](indiscrete-implies-noetherian.md), and [is countable](t0-countable-dimensional-noetherian-implies-countable.md). It follows that $X$ [is ω-Rothberger](countable-implies-omega-rothberger.md).

Thus $X$ [is ω-Menger](omega-rothberger-implies-omega-menger.md). $\blacksquare$

## Examples

* [Deleted radius topology](../spaces/deleted-radius/index.md) is connected by embedded arcs and is not ω-Menger.
* [The empty space](../spaces/empty-space/index.md) is connected by embedded arcs and is ultraparacompact.
* [The Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is not ω-Menger and is ultraparacompact.
