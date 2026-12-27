---
name: 'Countable π-character in Knaster–Kuratowski bouquets'
kind: transfer
operator: knaster-bouquet
clauses:
  - [result.countable-pi-character]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.countable_pi_character
---
## Statement

Every [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

The bouquet over the empty space is a singleton. Otherwise each
point lies [in the closure of a fixed open petal](knaster-bouquet-petal-closure.md).
A countable base of nonempty sets in that petal is a local
$\pi$-base at the point. $\blacksquare$
