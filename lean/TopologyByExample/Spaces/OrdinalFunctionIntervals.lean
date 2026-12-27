/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionPetals

/-!
# Large intervals avoiding finitely many points

A set of more than ℵ₁ points of a well order has an uncountable part
in some bounded interval, even if the interval must avoid a prescribed
finite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

theorem regular_two : (aleph 2 : Cardinal.{0}).IsRegular := by
  rw [← one_add_one_eq_two]
  exact isRegular_aleph_add_one _

theorem one_lt_two_card : (ℵ₁ : Cardinal.{0}) < aleph 2 :=
  aleph_lt_aleph.mpr one_lt_two

/-- In a well order with more than ℵ₁ points, some element has
uncountably many predecessors. -/
theorem many_predecessors {A : Type} [LinearOrder A] [WellFoundedLT A]
    (h : ℵ₁ < #A) : ∃ b : A, ¬ (Iio b).Countable := by
  have hlt : (ℵ₁ : Cardinal.{0}).ord < Ordinal.type ((· < ·) : A → A → Prop) :=
    (ord_lt_ord.mpr h).trans_le (ord_le_type _)
  obtain ⟨b, hb⟩ := Ordinal.typein_surj (α := A) (· < ·) hlt
  have he : #(Iio b) = ℵ₁ := by
    simpa only [Ordinal.card_typein, card_ord] using! congrArg Ordinal.card hb
  exact ⟨b, fun hc ↦ aleph0_lt_aleph_one.not_ge (he ▸ le_aleph0_iff_set_countable.mpr hc)⟩

/-- The interval can be chosen to miss any finite set. -/
theorem avoid_finite {A : Type} [LinearOrder A] [WellFoundedLT A] {T : Set A}
    (ht : aleph 2 ≤ #T) {D : Set A} (hd : D.Finite) :
    ∃ a b, Disjoint (Ioc a b) D ∧ ¬ (T ∩ Ioc a b).Countable := by
  classical
  have : Finite D := hd
  let c (x : A) (d : D) := d.val ≤ x
  obtain ⟨r, hr⟩ := Morita.exists_fiber_card_le regular_two ht c
    (mk_le_aleph0.trans_lt (aleph0_lt_aleph_one.trans one_lt_two_card))
  let U := T ∩ c ⁻¹' {r}
  obtain ⟨b, hb⟩ := many_predecessors (A := U) (one_lt_two_card.trans_le hr)
  have : Nonempty U := ⟨b⟩
  let := WellFoundedLT.toOrderBot U
  let a : U := ⊥
  refine ⟨a.val, b.val, disjoint_left.mpr ?_, ?_⟩
  · intro d hmem hd
    have he : c b.val = c a.val := (show c b.val = r from b.property.2).trans
      (show c a.val = r from a.property.2).symm
    have h : c b.val ⟨d, hd⟩ := hmem.2
    rw [he] at h
    exact hmem.1.not_ge h
  intro hc
  apply hb
  refine ((hc.insert a.val).preimage (Subtype.val_injective (p := (· ∈ U)))).mono ?_
  intro x hx
  by_cases h : x = a
  · exact Or.inl (congrArg Subtype.val h)
  have ha : a < x := lt_of_le_of_ne bot_le (Ne.symm h)
  exact Or.inr ⟨x.property.1, ha, (show x < b from hx).le⟩

end TopologyByExample.OrdinalFunction
