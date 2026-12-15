---
name: 'Countable tightness gives countable $\pi$-character in scattered spaces'
kind: implication
hypotheses: [scattered, countable-tightness]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.Cardinals.Standard.countablePiCharacter_of_scattered
---
## Statement

Every [scattered](../properties/scattered.md) space of [countable tightness](../properties/countable-tightness.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

The set $D$ of isolated points is dense. Indeed, every nonempty open set has a point isolated
in that set, which is then isolated in the space. For each $x$, countable tightness gives a
countable $A\subseteq D$ with $x\in\overline A$. Every neighbourhood of $x$ contains one of
the open singletons $\{a\}$ with $a\in A$. $\blacksquare$
