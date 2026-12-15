---
name: A space that is locally Euclidean and σ-relatively compact is σ-locally compact
kind: implication
hypotheses:
- locally-euclidean
- sigma-relatively-compact
conclusion: sigma-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T487
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T487 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is locally Euclidean](../properties/locally-euclidean.md) and [is σ-relatively compact](../properties/sigma-relatively-compact.md), then $X$ [is σ-locally compact](../properties/sigma-locally-compact.md).

## Proof

$X$ [is Markov Menger](sigma-relatively-compact-implies-markov-menger.md), [is 2-Markov Menger](markov-menger-implies-2-markov-menger.md), and [is strategically Menger](2-markov-menger-implies-strategically-menger.md). It follows that $X$ [is Menger](strategically-menger-implies-menger.md), [is Lindelöf](menger-implies-lindelof.md), and [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md).

It follows that $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md). Thus $X$ [is σ-locally compact](sigma-compact-weakly-locally-compact-implies-sigma-locally-compact.md). $\blacksquare$

## Examples

* [The long line](../spaces/long-line/index.md) is locally Euclidean and is not σ-locally compact.
* [The circle](../spaces/circle/index.md) is locally Euclidean and is σ-relatively compact.
* [The space of rational numbers](../spaces/rationals/index.md) is not σ-locally compact and is σ-relatively compact.
