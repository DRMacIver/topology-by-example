/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.omega1_and_c_recalled: the continuum and ω₁ recalled

This item recalls that four familiar sets have the cardinality of the continuum and that ω₁ can be identified
with a set of order types of well-orderings of the rationals. The book omits the proofs as obvious; each claim
is proved here directly. The continuum is
`Cardinal.continuum`, which is `2 ^ ℵ₀`; ω₁ is `Cardinal.aleph 1`, and its ordinal form is
`(Cardinal.aleph 1).ord`. The four sets are the closed unit interval, the Cantor space `ℕ → Fin 2`, the Baire
space `ℕ → ℕ`, and the irrational numbers in the unit interval. Each claim is stated directly, with no
hypothesis; the results of the book that it refers back to are not used.

The book's order-type claim speaks of well-orderings of the rationals, which read literally is false: a
well-ordering of the whole of the rationals has infinite order type, while `0` lies below ω₁. The lemma the book
refers to embeds each countable ordinal, finite ones included, into the rationals with their usual order, so we
read the claim as: the ordinals below ω₁ are exactly the order types of the subsets of the rationals that the
usual order well-orders.

The background definitions in the opening sentence of the item are not restated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The order type of the carrier of a well-order is the cardinality of that carrier, read as an ordinal's
cardinal. Private helper used by the last result. -/
private theorem mk_toType_eq_card (o : Ordinal.{0}) : Cardinal.mk o.ToType = o.card := by
  conv_rhs => rw [← o.type_toType]
  exact (Ordinal.card_type _).symm

/-- Halbeisen 9.S.omega1_and_c_recalled. The continuum equals `2 ^ ℵ₀`. -/
theorem continuum_eq_two_pow_aleph0 :
    Cardinal.continuum.{0} = (2 : Cardinal.{0}) ^ Cardinal.aleph0.{0} :=
  Cardinal.two_power_aleph0.symm

/-- Halbeisen 9.S.omega1_and_c_recalled. The closed unit interval of the reals has the cardinality of the
continuum. -/
theorem mk_unit_interval_eq_continuum :
    Cardinal.mk ↥(Set.Icc (0 : ℝ) 1) = Cardinal.continuum.{0} :=
  Cardinal.mk_Icc_real zero_lt_one

/-- Halbeisen 9.S.omega1_and_c_recalled. The space of all functions from the naturals to a two-element set has
the cardinality of the continuum. -/
theorem mk_cantor_space_eq_continuum :
    Cardinal.mk (ℕ → Fin 2) = Cardinal.continuum.{0} := by
  rw [← Cardinal.power_def, Cardinal.mk_fin, Cardinal.mk_nat]
  simp [Cardinal.two_power_aleph0]

/-- Halbeisen 9.S.omega1_and_c_recalled. The space of all functions from the naturals to the naturals has the
cardinality of the continuum. -/
theorem mk_baire_space_eq_continuum :
    Cardinal.mk (ℕ → ℕ) = Cardinal.continuum.{0} := by
  rw [← Cardinal.power_def, Cardinal.mk_nat]
  exact Cardinal.aleph0_power_aleph0

/-- Halbeisen 9.S.omega1_and_c_recalled. The irrational numbers in the closed unit interval have the cardinality
of the continuum. -/
theorem mk_irrational_unit_interval_eq_continuum :
    Cardinal.mk ↥(Set.Icc (0 : ℝ) 1 \ Set.range (Rat.cast : ℚ → ℝ)) = Cardinal.continuum.{0} := by
  set S : Set ℝ := Set.Icc (0 : ℝ) 1 with hS
  set R : Set ℝ := Set.range (Rat.cast : ℚ → ℝ) with hR
  have hSc : Cardinal.mk S = Cardinal.continuum.{0} := Cardinal.mk_Icc_real zero_lt_one
  have hC : Cardinal.mk ↥(S ∩ R) ≤ Cardinal.aleph0.{0} :=
    Cardinal.le_aleph0_iff_set_countable.2 ((Set.countable_range _).mono Set.inter_subset_right)
  have hU : Cardinal.mk ↥(S \ R ∪ S ∩ R) ≤ Cardinal.mk ↥(S \ R) + Cardinal.mk ↥(S ∩ R) :=
    Cardinal.mk_union_le _ _
  rw [Set.sdiff_union_inter, hSc] at hU
  have hle : Cardinal.mk ↥(S \ R) ≤ Cardinal.continuum.{0} := by
    rw [← hSc]
    exact Cardinal.mk_le_mk_of_subset Set.sdiff_subset
  refine le_antisymm hle ?_
  by_contra hlt
  have hlt' := not_le.1 hlt
  have hC' : Cardinal.mk ↥(S ∩ R) < Cardinal.continuum.{0} :=
    lt_of_le_of_lt hC Cardinal.aleph0_lt_continuum
  exact absurd (lt_of_le_of_lt hU (Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le hlt' hC'))
    (lt_irrefl _)

/-- Halbeisen 9.S.omega1_and_c_recalled. The ordinals below ω₁ are exactly the order types of the sets of
rationals that the usual order well-orders. The book's statement says well-orderings of the rationals; we assume
subsets of the rationals in their usual order, as in the lemma it refers to (see the module docstring). -/
theorem omega1_eq_set_of_rat_order_types :
    Set.Iio (Cardinal.aleph.{0} 1).ord =
      {o : Ordinal.{0} | ∃ (Q : Set ℚ) (h : IsWellOrder Q (· < ·)), @Ordinal.type Q (· < ·) h = o} := by
  ext o
  simp only [Set.mem_Iio, Set.mem_ofPred_eq]
  constructor
  · intro ho
    have hcount : Countable o.ToType := by
      rw [← Cardinal.mk_le_aleph0_iff, mk_toType_eq_card]
      exact Cardinal.lt_aleph_one_iff.1 (Cardinal.lt_ord.1 ho)
    obtain ⟨f⟩ := Order.embedding_from_countable_to_dense (α := o.ToType) (β := ℚ)
    let f' : o.ToType ↪o Set.range f :=
      OrderEmbedding.ofStrictMono (fun a => ⟨f a, a, rfl⟩) (fun a b h => Subtype.mk_lt_mk.2 (f.strictMono h))
    have hsurj : Function.Surjective f' := by
      rintro ⟨y, a, ha⟩
      exact ⟨a, Subtype.ext ha⟩
    let e : o.ToType ≃o Set.range f := OrderIso.ofSurjective f' hsurj
    have : IsWellOrder (Set.range f) (· < ·) := e.symm.toRelIsoLT.toRelEmbedding.isWellOrder
    exact ⟨Set.range f, this, (Ordinal.type_eq.2 ⟨e.symm.toRelIsoLT⟩).trans o.type_toType⟩
  · rintro ⟨Q, h, rfl⟩
    have hcard := @Ordinal.card_type Q (· < ·) h
    rw [Cardinal.lt_ord, hcard]
    exact Cardinal.lt_aleph_one_iff.2 Cardinal.mk_le_aleph0

end Halbeisen
