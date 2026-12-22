---
name: 'Size of a Knaster–Kuratowski bouquet'
kind: transfer
operator: knaster-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.card
lean_proof: "⟨fun h ↦ (TopologyByExample.KnasterDowkerBouquet.card.trans (max_eq_right h)), fun h ↦ by rw [TopologyByExample.KnasterDowkerBouquet.card]; exact max_le h (Cardinal.cantor _).le, fun h ↦ by rw [TopologyByExample.KnasterDowkerBouquet.card] at h; exact (le_max_left _ _).trans h, fun h ↦ by rw [TopologyByExample.KnasterDowkerBouquet.card] at h; exact (le_max_left _ _).trans h⟩"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) over a nonempty $X$ has cardinality
$\max\{|X|,\mathfrak c\}$.

## Proof

Each petal lies in the plane and has continuum many points already
on a segment over a nonendpoint, where the irrational heights occur.
There is one petal per base point, together with the base itself
and the common apex. Infinite cardinal multiplication gives the formula. $\blacksquare$
