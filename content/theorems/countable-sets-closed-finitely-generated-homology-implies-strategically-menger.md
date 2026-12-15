---
name: A space that has all countable subsets closed and has finitely generated total homology is strategically Menger
kind: implication
hypotheses:
- countable-sets-closed
- finitely-generated-homology
conclusion: strategically-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T611
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T611 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [has finitely generated total homology](../properties/finitely-generated-homology.md), then $X$ [is strategically Menger](../properties/strategically-menger.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md). It follows that $X$ [is countable](finite-implies-countable.md), [is Markov Rothberger](countable-implies-markov-rothberger.md), and [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md).

Thus $X$ [is strategically Menger](strategically-rothberger-implies-strategically-menger.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and has finitely generated total homology.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and is not strategically Menger.
* [The countable power of the real line](../spaces/real-power/index.md) has finitely generated total homology and is not strategically Menger.
