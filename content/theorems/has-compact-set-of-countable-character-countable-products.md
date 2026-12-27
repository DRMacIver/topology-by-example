---
name: Nonempty compact sets of countable character in countable products
kind: general
concerns:
  properties: [has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.pi
---
## Statement

A countable product of spaces each of which has [a nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
has such a set.

## Proof

In each factor choose a nonempty compact set $L_i$ of countable character.
The product of the $L_i$ is compact and nonempty.
It has countable character by the
[product theorem for compact sets](compact-countable-character-product-lemma.md). $\blacksquare$
