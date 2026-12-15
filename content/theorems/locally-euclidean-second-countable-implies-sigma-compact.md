---
name: A space that is locally Euclidean and second countable is σ-compact
kind: implication
hypotheses:
- locally-euclidean
- second-countable
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T673
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T673 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is locally Euclidean](../properties/locally-euclidean.md) and [is second countable](../properties/second-countable.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

$X$ [is Lindelöf](second-countable-implies-lindelof.md) and [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md). Thus $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is locally Euclidean and is second countable.
* [The long line](../spaces/long-line/index.md) is locally Euclidean and is not σ-compact.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is second countable and is not σ-compact.
