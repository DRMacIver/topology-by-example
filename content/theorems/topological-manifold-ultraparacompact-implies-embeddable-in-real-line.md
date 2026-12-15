---
name: A space that is a topological manifold and ultraparacompact is embeddable in the real line
kind: implication
hypotheses:
- topological-manifold
- ultraparacompact
conclusion: embeddable-in-real-line
status: lean
lean: TopologyByExample.ForbiddenTriples.T655
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T655 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a topological manifold](../properties/topological-manifold.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is embeddable in the real line](../properties/embeddable-in-real-line.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is Hausdorff](topological-manifold-implies-t2.md). It follows that $X$ [is R₁](t2-implies-r1.md), [is R₀](r1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is second countable](topological-manifold-implies-second-countable.md). It follows that $X$ [is T₁](t2-implies-t1.md).

Thus $X$ [is embeddable in the real line](zero-dimensional-second-countable-t1-implies-embeddable-in-real-line.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is not embeddable in the real line and is a topological manifold.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not embeddable in the real line and is ultraparacompact.
* [The one-point space](../spaces/one-point-space/index.md) is a topological manifold and is ultraparacompact.
