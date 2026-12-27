---
name: 'The cofinite layer extension has uncountable $\pi$-character'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.countable-pi-character]
status: lean
lean: TopologyByExample.CofiniteLayer.not_countablePiCharacter
---
## Statement

No [cofinite layer extension](../operators/cofinite-layer.md) has
[countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

Fix a point $y$ of the uncountable added layer. Each member of a
countable family of nonempty open sets omits only finitely many of
the added points. Thus some other added point $z$ lies in all of them.
The open complement of $\{z\}$ contains $y$ but includes none of the
family as a subset. The family cannot be a local $\pi$-base at $y$. $\blacksquare$
