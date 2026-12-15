---
name: Countable $\pi$-character on a separable space gives countable $\pi$-weight
kind: implication
hypotheses: [separable, countable-pi-character]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.Cardinals.countablePiWeight_of_separable
---
## Statement

Every [separable](../properties/separable.md) space of [countable $\pi$-character](../properties/countable-pi-character.md) has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Take a countable dense set $D$ and a countable local $\pi$-base at each point of $D$.
Their union is countable. Every nonempty open set meets $D$ at some point $x$,
so it contains a member of the local $\pi$-base at $x$. $\blacksquare$
