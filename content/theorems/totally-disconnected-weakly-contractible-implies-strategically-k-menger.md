---
name: A space that is totally disconnected and weakly contractible is strategically k-Menger
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: strategically-k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T859
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T859 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is strategically k-Menger](../properties/strategically-k-menger.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is hemicompact.

It follows that $X$ [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md) and [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md). Thus $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not strategically k-Menger and is totally disconnected.
* [The countable power of the real line](../spaces/real-power/index.md) is not strategically k-Menger and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
