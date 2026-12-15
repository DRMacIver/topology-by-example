---
name: A space that has all countable subsets closed and is sequentially compact is Markov Menger
kind: implication
hypotheses:
- countable-sets-closed
- sequentially-compact
conclusion: markov-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T488
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T488 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [is Markov Menger](../properties/markov-menger.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is finite](sequentially-discrete-sequentially-compact-implies-finite.md), and [is countable](finite-implies-countable.md). It follows that $X$ [is Markov Rothberger](countable-implies-markov-rothberger.md).

Thus $X$ [is Markov Menger](markov-rothberger-implies-markov-menger.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and is not Markov Menger.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is sequentially compact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not Markov Menger and is sequentially compact.
