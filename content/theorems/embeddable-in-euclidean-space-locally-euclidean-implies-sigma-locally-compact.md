---
name: A space that is embeddable in Euclidean space and locally Euclidean is σ-locally compact
kind: implication
hypotheses:
- embeddable-in-euclidean-space
- locally-euclidean
conclusion: sigma-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T647
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T647 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md) and [is locally Euclidean](../properties/locally-euclidean.md), then $X$ [is σ-locally compact](../properties/sigma-locally-compact.md).

## Proof

$X$ [is second countable](embeddable-in-euclidean-space-implies-second-countable.md), [is Lindelöf](second-countable-implies-lindelof.md), and [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md). It follows that $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md).

Thus $X$ [is σ-locally compact](sigma-compact-weakly-locally-compact-implies-sigma-locally-compact.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) is embeddable in Euclidean space and is locally Euclidean.
* [The space of rational numbers](../spaces/rationals/index.md) is embeddable in Euclidean space and is not σ-locally compact.
* [The long line](../spaces/long-line/index.md) is locally Euclidean and is not σ-locally compact.
