---
name: A space that has countably many continuous self-maps and is a topological manifold is compact
kind: implication
hypotheses:
- countable-endomorphisms
- topological-manifold
conclusion: compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T714
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T714 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has countably many continuous self-maps](../properties/countable-endomorphisms.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [is compact](../properties/compact.md).

## Proof

$X$ [is countable](countable-endomorphisms-implies-countable.md), [is Hausdorff](topological-manifold-implies-t2.md), and [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md). It follows that $X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), and [is R₁](t2-implies-r1.md).

It follows that $X$ [is strongly Choquet](weakly-locally-compact-r1-implies-strongly-choquet.md), [is a Baire space](strongly-choquet-implies-baire.md), and [has a countable homeomorphism group](countable-endomorphisms-implies-countable-homeomorphism-group.md). It follows that $X$ [is finite](countable-t2-baire-countable-homeo-implies-finite.md).

Thus $X$ [is compact](finite-implies-compact.md). $\blacksquare$

## Examples

* [The Kannan–Rajagopalan–Hart space](../spaces/kannan-rajagopalan-hart/index.md) is not compact and has countably many continuous self-maps.
* [The real line](../spaces/real-line/index.md) is not compact and is a topological manifold.
* [The one-point space](../spaces/one-point-space/index.md) has countably many continuous self-maps and is a topological manifold.
