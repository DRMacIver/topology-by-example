---
name: A space that has a finite homeomorphism group and is a partition space is k-Menger
kind: implication
hypotheses:
- finite-homeomorphism-group
- partition-topology
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T762
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T762 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has a finite homeomorphism group](../properties/finite-homeomorphism-group.md) and [is a partition space](../properties/partition-topology.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

$X$ [is Alexandrov](partition-topology-implies-alexandrov.md), [is locally compact](alexandrov-implies-locally-compact.md), and [is weakly locally compact](locally-compact-implies-weakly-locally-compact.md). It follows that $X$ [has a countable homeomorphism group](finite-homeo-implies-countable-homeo.md), [is pseudometrizable](partition-topology-implies-pseudometrizable.md), and [is locally pseudometrizable](pseudometrizable-implies-locally-pseudometrizable.md).

It follows that $X$ [is R₀](locally-pseudometrizable-implies-r0.md), [is finite](countable-homeo-alexandrov-r0-implies-finite.md), and [is compact](finite-implies-compact.md). It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md).

It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md) and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). Thus $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md). $\blacksquare$

## Examples

* [The rigid countable real power](../spaces/rigid-real-power/index.md) has a finite homeomorphism group and is not k-Menger.
* [The empty space](../spaces/empty-space/index.md) has a finite homeomorphism group and is a partition space.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not k-Menger and is a partition space.
