---
name: A space that is locally 1-Euclidean and Menger is σ-compact
kind: implication
hypotheses:
- locally-one-euclidean
- menger
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T605
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T605 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is locally 1-Euclidean](../properties/locally-one-euclidean.md) and [is Menger](../properties/menger.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

$X$ [is Lindelöf](menger-implies-lindelof.md), [is locally $n$-Euclidean](locally-one-euclidean-implies-locally-n-euclidean.md), and [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md). It follows that $X$ [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md).

Thus $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is locally 1-Euclidean and is Menger.
* [The long line](../spaces/long-line/index.md) is locally 1-Euclidean and is not σ-compact.
* [The Dieudonné plank on the reals](../spaces/dieudonne-plank/index.md) is Menger and is not σ-compact.
