---
name: A space that is countably compact and a partition space is k-Menger
kind: implication
hypotheses:
- countably-compact
- partition-topology
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T652
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T652 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is countably compact](../properties/countably-compact.md) and [is a partition space](../properties/partition-topology.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

$X$ [is Alexandrov](partition-topology-implies-alexandrov.md), [is locally compact](alexandrov-implies-locally-compact.md), and [is weakly locally compact](locally-compact-implies-weakly-locally-compact.md). It follows that $X$ [is pseudometrizable](partition-topology-implies-pseudometrizable.md), [is paracompact](pseudometrizable-implies-paracompact.md), and [is compact](paracompact-countably-compact-implies-compact.md).

It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md). It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md) and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md).

Thus $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is countably compact and is not k-Menger.
* [The empty space](../spaces/empty-space/index.md) is countably compact and is a partition space.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not k-Menger and is a partition space.
