---
name: A space that is locally Euclidean and Polish is σ-relatively compact
kind: implication
hypotheses:
- locally-euclidean
- polish
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T640
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T640 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is locally Euclidean](../properties/locally-euclidean.md) and [is Polish](../properties/polish.md), then $X$ [is σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

$X$ [is completely metrizable](polish-implies-completely-metrizable.md), [is metrizable](completely-metrizable-implies-metrizable.md), and [is paracompact](metrizable-implies-paracompact.md). It follows that $X$ [is separable](polish-implies-separable.md), [satisfies the countable chain condition](separable-implies-countable-chain-condition.md), and [is Lindelöf](paracompact-countable-chain-condition-implies-lindelof.md).

It follows that $X$ [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md) and [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md). Thus $X$ [is σ-relatively compact](sigma-compact-implies-sigma-relatively-compact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is locally Euclidean and is Polish.
* [The long line](../spaces/long-line/index.md) is locally Euclidean and is not σ-relatively compact.
* [The countable power of the real line](../spaces/real-power/index.md) is Polish and is not σ-relatively compact.
