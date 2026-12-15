---
name: A space that is locally Euclidean and totally disconnected is coherent
kind: implication
hypotheses:
- locally-euclidean
- totally-disconnected
conclusion: coherent
status: lean
lean: TopologyByExample.ForbiddenTriples.T539
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T539 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally Euclidean](../properties/locally-euclidean.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is coherent](../properties/coherent.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is locally contractible](locally-euclidean-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md).

It follows that $X$ [is metrizable](discrete-implies-metrizable.md) and [is regular](metrizable-implies-regular.md). Thus $X$ [is coherent](regular-implies-coherent.md). $\blacksquare$

## Examples

* [The line with two origins](../spaces/line-two-origins/index.md) is not coherent and is locally Euclidean.
* [The two-limit row fan](../spaces/multi-fan/index.md) is not coherent and is totally disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is locally Euclidean and is totally disconnected.
