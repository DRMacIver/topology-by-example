---
name: A space that is countably infinite and locally Hausdorff is not weakly contractible
kind: implication
hypotheses:
- countably-infinite
- locally-hausdorff
conclusion: ~weakly-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T264
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T264 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is countably infinite](../properties/countably-infinite.md) and [is locally Hausdorff](../properties/locally-hausdorff.md), then $X$ [is not weakly contractible](../properties/weakly-contractible.md).

## Proof

$X$ [is countable](countably-infinite-implies-countable.md), [is T₁](locally-hausdorff-implies-t1.md), and [is totally path disconnected](countable-t1-implies-totally-path-disconnected.md). Every [space with at most one point](subsingleton-characterisation.md) is not countably infinite. Since $X$ is countably infinite, it has at least two points.

It follows that $X$ [is not path connected](totally-path-disconnected-path-connected-implies-subsingleton.md). Thus $X$ [is not weakly contractible](weakly-contractible-implies-path-connected.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is countably infinite and is locally Hausdorff.
* [Integer broom](../spaces/integer-broom/index.md) is countably infinite and is weakly contractible.
* [The real line](../spaces/real-line/index.md) is locally Hausdorff and is weakly contractible.
