---
name: A space that is locally a Euclidean half-line and second countable is σ-compact
kind: implication
hypotheses:
- locally-half-line
- second-countable
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T465
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T465 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is locally a Euclidean half-line](../properties/locally-half-line.md) and [is second countable](../properties/second-countable.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

$X$ [is Lindelöf](second-countable-implies-lindelof.md), [is locally an $n$-dimensional Euclidean half-space](locally-half-line-implies-locally-n-euclidean-half-space.md), and [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md). It follows that $X$ [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md).

Thus $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is locally a Euclidean half-line and is second countable.
* [The long ray](../spaces/long-ray/index.md) is locally a Euclidean half-line and is not σ-compact.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is second countable and is not σ-compact.
