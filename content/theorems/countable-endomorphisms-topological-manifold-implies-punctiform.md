---
name: A space that has countably many continuous self-maps and is a topological manifold is punctiform
kind: implication
hypotheses:
- countable-endomorphisms
- topological-manifold
conclusion: punctiform
status: lean
lean: TopologyByExample.ForbiddenTriples.T826
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T826 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has countably many continuous self-maps](../properties/countable-endomorphisms.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [is punctiform](../properties/punctiform.md).

## Proof

$X$ [is countable](countable-endomorphisms-implies-countable.md), [is Hausdorff](topological-manifold-implies-t2.md), and [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md). It follows that $X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), and [is R₁](t2-implies-r1.md).

It follows that $X$ [is strongly Choquet](weakly-locally-compact-r1-implies-strongly-choquet.md), [is a Baire space](strongly-choquet-implies-baire.md), and [has a countable homeomorphism group](countable-endomorphisms-implies-countable-homeomorphism-group.md). It follows that $X$ [is finite](countable-t2-baire-countable-homeo-implies-finite.md), [is sober](t2-implies-sober.md), and [is T₀](sober-implies-t0.md).

It follows that $X$ [is scattered](finite-t0-implies-scattered.md), [is T₁](t2-implies-t1.md), and [is totally disconnected](scattered-t1-implies-totally-disconnected.md). Thus $X$ [is punctiform](totally-disconnected-implies-punctiform.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has countably many continuous self-maps and is not punctiform.
* [The one-point space](../spaces/one-point-space/index.md) has countably many continuous self-maps and is a topological manifold.
* [The circle](../spaces/circle/index.md) is not punctiform and is a topological manifold.
