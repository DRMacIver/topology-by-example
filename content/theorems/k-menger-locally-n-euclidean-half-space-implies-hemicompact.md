---
name: A space that is k-Menger and locally an $n$-dimensional Euclidean half-space is hemicompact
kind: implication
hypotheses:
- k-menger
- locally-n-euclidean-half-space
conclusion: hemicompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T680
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T680 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is k-Menger](../properties/k-menger.md) and [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md), then $X$ [is hemicompact](../properties/hemicompact.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md), and [is k-Lindelöf](k-menger-implies-k-lindelof.md). It follows that $X$ [is Lindelöf](k-lindelof-implies-lindelof.md) and [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md).

Thus $X$ [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md). $\blacksquare$

## Examples

* [The fortissimo space of cardinality $\aleph_1$](../spaces/fortissimo-aleph-one/index.md) is not hemicompact and is k-Menger.
* [The long ray](../spaces/long-ray/index.md) is not hemicompact and is locally an $n$-dimensional Euclidean half-space.
* [The real line](../spaces/real-line/index.md) is k-Menger and is locally an $n$-dimensional Euclidean half-space.
