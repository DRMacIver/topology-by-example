/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.bracket_star_square: the pair cardinal is below the square

The item asserts, for every cardinal, that the pair cardinal `[𝔪]²` is `≤*` the square `𝔪²`, and leaves the
verification to the reader. It is stated as one theorem below, using the glossary's `pairCard` for `[𝔪]²`,
`CardStarLE` for `≤*`, and the cardinal product `m * m` for `𝔪²` (Chapter 5, `cardinal_double_square`). The
statement is about arbitrary cardinals, so it is universe-polymorphic. The book's remark comparing the claim with
its Proposition 8.32 is a reference only and is not formalized. No hypothesis is added, and no degenerate case
needs one: the empty cardinal is covered by the empty-set clause of `≤*`.

The proof goes through a linear order on the underlying set: a two-element subset is determined by its two
elements in increasing order, which gives an injection of `[𝔪]²` into the product `𝔪 × 𝔪`. The relation
`≤*` then reduces to the ordinary cardinal inequality (`cardStarLE_iff_le`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Two finite sets of size `2` in a linear order with the same two increasing elements are equal: a
two-element set is the range of its increasing enumeration. -/
private theorem finset_eq_of_orderEmbOfFin_eq {α : Type u} [LinearOrder α] (s t : Finset α)
    (hs : s.card = 2) (ht : t.card = 2)
    (h0 : s.orderEmbOfFin hs 0 = t.orderEmbOfFin ht 0)
    (h1 : s.orderEmbOfFin hs 1 = t.orderEmbOfFin ht 1) : s = t := by
  apply Finset.coe_injective
  rw [← s.range_orderEmbOfFin hs, ← t.range_orderEmbOfFin ht]
  ext x
  simp only [Set.mem_range, Fin.exists_fin_two, h0, h1]

/-- A member of `finSubsets univ 2` has exactly two elements. -/
private theorem card_eq_two_of_mem_finSubsets {α : Type u} {s : Finset α}
    (hs : s ∈ finSubsets (Set.univ : Set α) 2) : s.card = 2 :=
  hs.2

/-- The two-element subsets of a linearly ordered type inject into its ordered pairs, by sending a subset
to its increasing enumeration. -/
private theorem card_finSubsets_two_le_mk_prod {α : Type u} [LinearOrder α] :
    Cardinal.mk (finSubsets (Set.univ : Set α) 2) ≤ Cardinal.mk (α × α) := by
  refine Cardinal.mk_le_of_injective
    (f := fun s => (s.1.orderEmbOfFin (card_eq_two_of_mem_finSubsets s.2) 0,
      s.1.orderEmbOfFin (card_eq_two_of_mem_finSubsets s.2) 1)) ?_
  rintro ⟨s, hs⟩ ⟨t, ht⟩ h
  obtain ⟨h0, h1⟩ := Prod.mk.inj h
  exact Subtype.ext (finset_eq_of_orderEmbOfFin_eq s t (card_eq_two_of_mem_finSubsets hs)
    (card_eq_two_of_mem_finSubsets ht) h0 h1)

/-- Halbeisen 5.S.bracket_star_square. For every cardinal `𝔪`, the pair cardinal `[𝔪]²` is `≤*` the
square `𝔪²`. -/
theorem cardStarLE_pairCard_mul_self (m : Cardinal.{u}) : CardStarLE (pairCard m) (m * m) := by
  rw [cardStarLE_iff_le]
  classical
  let _ : LinearOrder m.out := linearOrderOfSTO (WellOrderingRel : m.out → m.out → Prop)
  have h1 : pairCard m ≤ Cardinal.mk (m.out × m.out) := card_finSubsets_two_le_mk_prod
  have h2 : Cardinal.mk (m.out × m.out) = m * m := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_out]
  exact h1.trans h2.le

end Halbeisen
