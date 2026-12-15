---
name: A space that is connected by embedded arcs and ultraparacompact is a $k_1$-space
kind: implication
hypotheses:
- embedded-arc-connected
- ultraparacompact
conclusion: k1-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T533
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T533 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is a $k_1$-space](../properties/k1-space.md).

## Proof

$X$ [is arc connected](embedded-arc-connected-implies-arc-connected.md), [is path connected](arc-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](embedded-arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [has at most one point](indiscrete-t0-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is a $k_1$-space. $\blacksquare$

## Examples

* [The weak topology on separable Hilbert space](../spaces/weak-hilbert-space/index.md) is connected by embedded arcs and is not a $k_1$-space.
* [The empty space](../spaces/empty-space/index.md) is connected by embedded arcs and is ultraparacompact.
* [Appert space](../spaces/appert-space/index.md) is not a $k_1$-space and is ultraparacompact.
