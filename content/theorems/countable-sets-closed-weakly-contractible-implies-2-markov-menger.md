---
name: A space that has all countable subsets closed and is weakly contractible is 2-Markov Menger
kind: implication
hypotheses:
- countable-sets-closed
- weakly-contractible
conclusion: 2-markov-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T455
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T455 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is 2-Markov Menger](../properties/2-markov-menger.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is 2-Markov Menger. $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not 2-Markov Menger and has all countable subsets closed.
* [The countable power of the real line](../spaces/real-power/index.md) is not 2-Markov Menger and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is weakly contractible.
