---
name: Markov Rothberger R₀ spaces with a countable dispersion set are countable
kind: implication
hypotheses: [r0, markov-rothberger, has-countable-dispersion-set]
conclusion: countable
status: lean
lean: TopologyByExample.DispersionTargets.countable_of_markov_dispersion
---
## Statement

Every [Markov Rothberger](../properties/markov-rothberger.md)
[R₀](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [countable](../properties/countable.md).

## Proof

Fix a winning strategy and a countable dispersion set $D$. For each
turn $n$ let $A_n$ consist of all points covered by the strategy on
that turn regardless of the current cover. These sets cover the space.
Otherwise one could choose independently on every turn a cover causing
the strategy to miss the same point.

No $A_n$ contains two topologically distinguishable points. Indeed, by
the R₀ axiom each of those points would have an open neighbourhood
missing the other. More generally, no point can lie in the closures of
both singletons, so the complements of those closures form an open
cover with no member containing the pair.

Thus each $A_n$ is indiscrete, and meets the totally disconnected
complement of $D$ in at most one point. This proves countability.
$\blacksquare$
