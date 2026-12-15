---
name: A space that is biconnected and locally a Euclidean half-space is path connected
kind: implication
hypotheses:
- biconnected
- locally-euclidean-half-space
conclusion: path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T711
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T711 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is locally a Euclidean half-space](../properties/locally-euclidean-half-space.md), then $X$ [is path connected](../properties/path-connected.md).

## Proof

$X$ [is connected](biconnected-implies-connected.md), [is locally contractible](locally-euclidean-half-space-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md) and [is locally path connected](lc-one-implies-locally-path-connected.md).

Thus $X$ [is path connected](connected-locally-path-connected-implies-path-connected.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is biconnected and is locally a Euclidean half-space.
* [The Erdős star](../spaces/erdos-star/index.md) is biconnected and is not path connected.
* [The sum of two closed intervals](../spaces/two-closed-intervals/index.md) is locally a Euclidean half-space and is not path connected.
