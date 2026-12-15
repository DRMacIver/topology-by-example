---
name: A space that is connected by embedded arcs and ultraparacompact has no closed discrete subset of cardinality $\mathfrak{c}$
kind: implication
hypotheses:
- embedded-arc-connected
- ultraparacompact
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.ForbiddenTriples.T186
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T186 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [has no closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md).

## Proof

$X$ [is arc connected](embedded-arc-connected-implies-arc-connected.md), [is path connected](arc-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](embedded-arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [has at most one point](indiscrete-t0-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has no closed discrete subset of cardinality $\mathfrak{c}$. $\blacksquare$

## Examples

* [Half-disc topology](../spaces/half-disc/index.md) has a closed discrete subset of cardinality $\mathfrak{c}$ and is connected by embedded arcs.
* [The Michael line](../spaces/michael-line/index.md) has a closed discrete subset of cardinality $\mathfrak{c}$ and is ultraparacompact.
* [The empty space](../spaces/empty-space/index.md) is connected by embedded arcs and is ultraparacompact.
