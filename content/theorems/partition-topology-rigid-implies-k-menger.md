---
name: A space that is a partition space and rigid is k-Menger
kind: implication
hypotheses:
- partition-topology
- rigid
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T835
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T835 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is a partition space](../properties/partition-topology.md) and [is rigid](../properties/rigid.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

$X$ [has a finite homeomorphism group](rigid-implies-finite-homeomorphism-group.md), [has a countable homeomorphism group](finite-homeo-implies-countable-homeo.md), and [is Alexandrov](partition-topology-implies-alexandrov.md). It follows that $X$ [is pseudometrizable](partition-topology-implies-pseudometrizable.md), [is locally pseudometrizable](pseudometrizable-implies-locally-pseudometrizable.md), and [is R₀](locally-pseudometrizable-implies-r0.md).

It follows that $X$ [is finite](countable-homeo-alexandrov-r0-implies-finite.md), [is T₀](rigid-implies-t0.md), and [is scattered](finite-t0-implies-scattered.md). It follows that $X$ [is T₁](r0-t0-implies-t1.md) and [has at most one point](scattered-t1-rigid-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is hemicompact. It follows that $X$ [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md).

Thus $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not k-Menger and is a partition space.
* [The rigid countable real power](../spaces/rigid-real-power/index.md) is not k-Menger and is rigid.
* [The empty space](../spaces/empty-space/index.md) is a partition space and is rigid.
