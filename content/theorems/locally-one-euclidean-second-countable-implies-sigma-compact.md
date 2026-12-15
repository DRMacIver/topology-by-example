---
name: A space that is locally 1-Euclidean and second countable is σ-compact
kind: implication
hypotheses:
- locally-one-euclidean
- second-countable
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T478
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T478 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is locally 1-Euclidean](../properties/locally-one-euclidean.md) and [is second countable](../properties/second-countable.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

$X$ [is Lindelöf](second-countable-implies-lindelof.md), [is locally $n$-Euclidean](locally-one-euclidean-implies-locally-n-euclidean.md), and [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md). It follows that $X$ [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md).

Thus $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is locally 1-Euclidean and is second countable.
* [The long line](../spaces/long-line/index.md) is locally 1-Euclidean and is not σ-compact.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is second countable and is not σ-compact.
