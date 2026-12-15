---
name: A space that has countably many continuous self-maps and is locally Euclidean is finite
kind: implication
hypotheses:
- countable-endomorphisms
- locally-euclidean
conclusion: finite
status: lean
lean: TopologyByExample.ForbiddenTriples.T392
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T392 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has countably many continuous self-maps](../properties/countable-endomorphisms.md) and [is locally Euclidean](../properties/locally-euclidean.md), then $X$ [is finite](../properties/finite.md).

## Proof

$X$ [is countable](countable-endomorphisms-implies-countable.md), [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), and [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md). It follows that $X$ [is T₁](locally-hausdorff-implies-t1.md), [is totally path disconnected](countable-t1-implies-totally-path-disconnected.md), and [is locally contractible](locally-euclidean-implies-locally-contractible.md).

It follows that $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), [is $LC^1$](locally-simply-connected-implies-lc-one.md), and [is locally path connected](lc-one-implies-locally-path-connected.md). It follows that $X$ [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md) and [has a countable homeomorphism group](countable-endomorphisms-implies-countable-homeomorphism-group.md).

Thus $X$ [is finite](discrete-countable-homeo-implies-finite.md). $\blacksquare$

## Examples

* [The Kannan–Rajagopalan–Hart space](../spaces/kannan-rajagopalan-hart/index.md) has countably many continuous self-maps and is not finite.
* [The one-point space](../spaces/one-point-space/index.md) has countably many continuous self-maps and is locally Euclidean.
* [The circle](../spaces/circle/index.md) is not finite and is locally Euclidean.
