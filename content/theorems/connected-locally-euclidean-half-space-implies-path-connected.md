---
name: A space that is connected and locally a Euclidean half-space is path connected
kind: implication
hypotheses:
- connected
- locally-euclidean-half-space
conclusion: path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T183
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T183 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is connected](../properties/connected.md) and [is locally a Euclidean half-space](../properties/locally-euclidean-half-space.md), then $X$ [is path connected](../properties/path-connected.md).

## Proof

$X$ [is locally contractible](locally-euclidean-half-space-implies-locally-contractible.md), [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), and [is $LC^1$](locally-simply-connected-implies-lc-one.md). It follows that $X$ [is locally path connected](lc-one-implies-locally-path-connected.md).

Thus $X$ [is path connected](connected-locally-path-connected-implies-path-connected.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is connected and is locally a Euclidean half-space.
* [The Erdős star](../spaces/erdos-star/index.md) is connected and is not path connected.
* [The sum of two closed intervals](../spaces/two-closed-intervals/index.md) is locally a Euclidean half-space and is not path connected.
