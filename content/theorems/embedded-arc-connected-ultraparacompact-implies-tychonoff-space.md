---
name: A space that is connected by embedded arcs and ultraparacompact is Tychonoff
kind: implication
hypotheses:
- embedded-arc-connected
- ultraparacompact
conclusion: tychonoff-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T331
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T331 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is Tychonoff](../properties/tychonoff-space.md).

## Proof

$X$ [is arc connected](embedded-arc-connected-implies-arc-connected.md), [is path connected](arc-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](embedded-arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [has at most one point](indiscrete-t0-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is Tychonoff. $\blacksquare$

## Examples

* [Half-disc topology](../spaces/half-disc/index.md) is connected by embedded arcs and is not Tychonoff.
* [The empty space](../spaces/empty-space/index.md) is connected by embedded arcs and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not Tychonoff and is ultraparacompact.
