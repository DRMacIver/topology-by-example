---
name: A space that is locally $n$-Euclidean and has a real TVS topology is k-Menger
kind: implication
hypotheses:
- locally-n-euclidean
- real-tvs-topology
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T538
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T538 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [has a real TVS topology](../properties/real-tvs-topology.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

$X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), and [is injectively path connected](real-tvs-topology-implies-injectively-path-connected.md). It follows that $X$ [is path connected](injectively-path-connected-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [admits a topological group structure](real-tvs-topology-implies-admits-topological-group-structure.md).

It follows that $X$ [is completely regular](admits-group-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md). It follows that $X$ [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), [is first countable](locally-metrizable-implies-first-countable.md), and [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md).

It follows that $X$ [is T₁](locally-hausdorff-implies-t1.md), [is T₀](t1-implies-t0.md), and [is metrizable](first-countable-t0-admits-group-implies-metrizable.md). It follows that $X$ [is σ-compact](connected-locally-compact-metrizable-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md).

It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md) and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). Thus $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md). $\blacksquare$

## Examples

* [The long line](../spaces/long-line/index.md) is not k-Menger and is locally $n$-Euclidean.
* [The countable power of the real line](../spaces/real-power/index.md) is not k-Menger and has a real TVS topology.
* [The real line](../spaces/real-line/index.md) is locally $n$-Euclidean and has a real TVS topology.
