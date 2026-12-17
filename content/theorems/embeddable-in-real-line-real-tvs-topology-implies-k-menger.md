---
name: A space that is embeddable in the real line and has a real TVS topology is k-Menger
kind: implication
hypotheses:
- embeddable-in-real-line
- real-tvs-topology
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T378
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T378 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is embeddable in the real line](../properties/embeddable-in-real-line.md) and [has a real TVS topology](../properties/real-tvs-topology.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

$X$ [is injectively path connected](real-tvs-topology-implies-injectively-path-connected.md), [is path connected](injectively-path-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is locally compact](connected-embeddable-in-real-line-implies-locally-compact.md), [is weakly locally compact](locally-compact-implies-weakly-locally-compact.md), and [is metrizable](embeddable-in-real-line-implies-metrizable.md).

It follows that $X$ [is σ-compact](connected-locally-compact-metrizable-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md). It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md) and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md).

Thus $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is embeddable in the real line and is not k-Menger.
* [The real line](../spaces/real-line/index.md) is embeddable in the real line and has a real TVS topology.
* [The countable power of the real line](../spaces/real-power/index.md) is not k-Menger and has a real TVS topology.
