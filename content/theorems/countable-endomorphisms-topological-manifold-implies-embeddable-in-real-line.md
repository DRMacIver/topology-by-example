---
name: A space that has countably many continuous self-maps and is a topological manifold is embeddable in the real line
kind: implication
hypotheses:
- countable-endomorphisms
- topological-manifold
conclusion: embeddable-in-real-line
status: lean
lean: TopologyByExample.ForbiddenTriples.T779
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T779 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has countably many continuous self-maps](../properties/countable-endomorphisms.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [is embeddable in the real line](../properties/embeddable-in-real-line.md).

## Proof

$X$ [is Hausdorff](topological-manifold-implies-t2.md), [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md), and [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md). It follows that $X$ [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is completely regular](regular-weakly-locally-compact-implies-completely-regular.md).

It follows that $X$ [is countable](countable-endomorphisms-implies-countable.md), [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md), and [is zero-dimensional](completely-regular-less-than-continuum-implies-zero-dimensional.md). It follows that $X$ [is second countable](topological-manifold-implies-second-countable.md) and [is T₁](t2-implies-t1.md).

Thus $X$ [is embeddable in the real line](zero-dimensional-second-countable-t1-implies-embeddable-in-real-line.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has countably many continuous self-maps and is not embeddable in the real line.
* [The one-point space](../spaces/one-point-space/index.md) has countably many continuous self-maps and is a topological manifold.
* [The circle](../spaces/circle/index.md) is not embeddable in the real line and is a topological manifold.
