---
name: A space that is locally Euclidean and separable has countable $\pi$-weight
kind: implication
hypotheses:
- locally-euclidean
- separable
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.ForbiddenTriples.T682
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T682 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally Euclidean](../properties/locally-euclidean.md) and [is separable](../properties/separable.md), then $X$ [has countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

$X$ [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), [is first countable](locally-metrizable-implies-first-countable.md), and [has countable $\pi$-character](first-countable-implies-countable-pi-character.md). Thus $X$ [has countable $\pi$-weight](countable-pi-character-separable-implies-countable-pi-weight.md). $\blacksquare$

## Examples

* [The long line](../spaces/long-line/index.md) does not have countable $\pi$-weight and is locally Euclidean.
* [The Cantor cube of weight $\aleph_1$](../spaces/cantor-cube-omega-one/index.md) does not have countable $\pi$-weight and is separable.
* [The circle](../spaces/circle/index.md) is locally Euclidean and is separable.
