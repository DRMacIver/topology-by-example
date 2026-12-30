---
name: 'Almost discrete spaces with a nonclosed countable set have countable $\pi$-character'
kind: implication
hypotheses: [almost-discrete, ~countable-sets-closed]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.piCharacter_of_not_countableSetsClosed
---
## Statement

An [almost discrete](../properties/almost-discrete.md) space with a
[nonclosed countable set](../properties/countable-sets-closed.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

Let $p$ be the only nonisolated point and $A$ a countable set
that is not closed. An isolated point outside $A$ has an open
singleton disjoint from $A$, so $\overline A\setminus A=\{p\}$.
In particular $A$ consists of isolated points. Their singletons
form a countable family of nonempty open sets, one contained in
each neighbourhood of $p$. At any isolated point its own singleton
suffices. $\blacksquare$
