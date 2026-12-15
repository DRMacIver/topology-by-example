---
name: A space that is acyclic and has all countable subsets closed is 2-Markov Menger
kind: implication
hypotheses:
- acyclic
- countable-sets-closed
conclusion: 2-markov-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T612
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T612 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is acyclic](../properties/acyclic.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [is 2-Markov Menger](../properties/2-markov-menger.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [has finitely generated total homology](acyclic-implies-finitely-generated-homology.md). It follows that $X$ [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md), [is Alexandrov](finite-implies-alexandrov.md), and [is T₁](totally-path-disconnected-implies-t1.md).

It follows that $X$ [is discrete](alexandrov-t1-implies-discrete.md), [is connected](acyclic-implies-connected.md), and [has at most one point](discrete-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is 2-Markov Menger. $\blacksquare$

## Examples

* [The countable power of the real line](../spaces/real-power/index.md) is not 2-Markov Menger and is acyclic.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not 2-Markov Menger and has all countable subsets closed.
* [The one-point space](../spaces/one-point-space/index.md) is acyclic and has all countable subsets closed.
