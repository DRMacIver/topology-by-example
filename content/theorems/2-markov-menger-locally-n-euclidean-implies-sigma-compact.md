---
name: A space that is 2-Markov Menger and locally $n$-Euclidean is σ-compact
kind: implication
hypotheses:
- 2-markov-menger
- locally-n-euclidean
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T292
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T292 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is 2-Markov Menger](../properties/2-markov-menger.md) and [is locally $n$-Euclidean](../properties/locally-n-euclidean.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

$X$ [is strategically Menger](2-markov-menger-implies-strategically-menger.md), [is Menger](strategically-menger-implies-menger.md), and [is Lindelöf](menger-implies-lindelof.md). It follows that $X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md) and [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md).

Thus $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is 2-Markov Menger and is locally $n$-Euclidean.
* [The fortissimo space of cardinality $\aleph_1$](../spaces/fortissimo-aleph-one/index.md) is 2-Markov Menger and is not σ-compact.
* [The long line](../spaces/long-line/index.md) is locally $n$-Euclidean and is not σ-compact.
