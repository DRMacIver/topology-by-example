/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalModels
import Mathlib.Order.Hom.Lex
import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Uncountable closed sets in the lower set topology

A final segment starting at `x` is uncountable if and only if at least
`ω₁` further positions, counted from `x`, are available. This distinguishes
two noncompact Lindelöf spaces of any given uncountable size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.LowerOrdinal

universe u

variable (a : Ordinal.{u})

private theorem uncountable_Ici_iff (x : LowerOrdinal a) :
    ¬(Ici x).Countable ↔ typein LT.lt x + ω₁ ≤ a := by
  have ha : typein LT.lt x + typeLT (Ici x) = a := by
    have he : typeLT (Iio x ⊕ₗ Ici x) = typeLT (LowerOrdinal a) :=
      Ordinal.type_eq.mpr ⟨(OrderIso.sumLexIioIci x).toRelIsoLT⟩
    exact he.trans (type_eq a)
  conv_rhs => rhs; rw [← ha]
  rw [add_le_add_iff_left, ← ord_aleph, ord_le, aleph_one_le_iff]
  change ¬(Ici x).Countable ↔ ℵ₀ < #(Ici x)
  rw [← not_le, mk_le_aleph0_iff, Set.countable_coe_iff]

/-- Every nonempty closed set is uncountable exactly when each starting point
has a final segment of order type at least the first uncountable ordinal. -/
theorem uncountableClosed_iff :
    (∀ s : Set (LowerOrdinal a), IsClosed s → s.Nonempty → ¬s.Countable) ↔
      ∀ b < a, b + ω₁ ≤ a := by
  constructor
  · intro h b hb
    rw [← type_eq a] at hb
    obtain ⟨x, rfl⟩ := (mem_range_typein_iff (α := LowerOrdinal a) (· < ·)).mpr hb
    apply (uncountable_Ici_iff a x).mp
    apply h _ _ nonempty_Ici
    rw [← isOpen_compl_iff, compl_Ici]
    exact Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (IsLowerSet.Iio x)
  · rintro h s hs ⟨x, hx⟩ hc
    have sub : Ici x ⊆ s := fun y hy ↦
      (Topology.IsLowerSet.specializes_iff_le.mpr hy).mem_closed hs hx
    exact (uncountable_Ici_iff a x).mpr (h _ (typein_lt_self (show a.ToType from x)))
      (hc.mono sub)

/-- A lower set topology with a nonempty countable closed set is Lindelöf. -/
theorem uncountableClosed_of_not_lindelof (h : ¬ LindelofSpace (LowerOrdinal a)) :
    ∀ s : Set (LowerOrdinal a), IsClosed s → s.Nonempty → ¬s.Countable := by
  rintro s hs ⟨x, hx⟩ hc
  apply h
  apply Topology.IsLowerSet.lindelofSpace_iff.mpr
  refine ⟨s, hc, fun y ↦ ⟨max x y, ?_, le_max_right _ _⟩⟩
  exact (Topology.IsLowerSet.specializes_iff_le.mpr (le_max_left _ _)).mem_closed hs hx

/-- On an uncountable initial ordinal all nonempty closed sets are uncountable,
including at cardinals of countable cofinality. -/
theorem uncountableClosed_initial {κ : Cardinal.{u}} (hκ : ℵ₁ ≤ κ) :
    ∀ s : Set (LowerOrdinal κ.ord), IsClosed s → s.Nonempty → ¬s.Countable := by
  apply (uncountableClosed_iff _).mpr
  intro b hb
  apply (Ordinal.add_le_iff (isSuccLimit_omega 1).ne_zero).mpr
  intro d hd
  have hk : ω₁ ≤ κ.ord := by rwa [← ord_aleph, ord_le_ord]
  exact isPrincipal_add_ord (aleph0_lt_aleph_one.le.trans hκ) hb (hd.trans_le hk)

/-- Appending a nonempty countable ordinal gives a nonempty countable closed set. -/
theorem countableClosed_add_small {b : Ordinal.{u}} (hb : 0 < b) (hc : b < ω₁) :
    ∃ s : Set (LowerOrdinal (a + b)), IsClosed s ∧ s.Nonempty ∧ s.Countable := by
  by_contra! hn
  exact (add_lt_add_iff_left a |>.mpr hc).not_ge
    ((uncountableClosed_iff _).mp hn a (lt_add_of_pos_right a hb))

/-- Countably many consecutive copies of an uncountable initial ordinal
give a noncompact Lindelöf example of the same size, with every nonempty
closed set uncountable. -/
theorem countable_sum_initial {κ : Cardinal.{u}} (hκ : ℵ₁ ≤ κ) :
    #(LowerOrdinal (κ.ord * ω)) = κ ∧ ¬TorontoSpace (LowerOrdinal (κ.ord * ω)) ∧
      ¬LocallyCountableSpace (LowerOrdinal (κ.ord * ω)) ∧
      ¬CompactSpace (LowerOrdinal (κ.ord * ω)) ∧ LindelofSpace (LowerOrdinal (κ.ord * ω)) ∧
      ∀ s : Set (LowerOrdinal (κ.ord * ω)), IsClosed s → s.Nonempty → ¬s.Countable := by
  have h : ℵ₀ ≤ κ := aleph0_lt_aleph_one.le.trans hκ
  have hk : ω₁ ≤ κ.ord := by rwa [← ord_aleph, ord_le_ord]
  have hp : 0 < κ.ord := (omega0_pos.trans omega0_lt_omega_one).trans_le hk
  have ht : κ.ord < κ.ord * ω := by
    simpa using (Ordinal.isNormal_mul_right hp).strictMono one_lt_omega0
  have he : (κ.ord * ω).card = κ := by
    rw [card_mul, card_ord, card_omega0]
    exact Cardinal.mul_eq_left h h aleph0_ne_zero
  have hc : (κ.ord * ω).cof = ℵ₀ := by
    rw [cof_mul hp.ne' isSuccLimit_omega0.isSuccPrelimit, cof_omega0]
  rw [cardinality, toronto_iff, locallyCountable_iff, compact_iff, lindelof_iff, he, hc]
  refine ⟨rfl, fun h' ↦ ?_, (hk.trans_lt ht).not_ge, lt_irrefl _, le_rfl,
    (uncountableClosed_iff _).mpr ?_⟩
  · have h' := h'.ord_card
    rw [he] at h'
    exact ht.ne h'
  intro b hb
  obtain ⟨d, hd, hbd⟩ := (lt_mul_iff_of_isSuccLimit isSuccLimit_omega0).mp hb
  calc
    b + ω₁ ≤ κ.ord * d + κ.ord := add_le_add hbd.le hk
    _ = κ.ord * (d + 1) := (mul_add_one _ _).symm
    _ ≤ κ.ord * ω := (Ordinal.isNormal_mul_right hp).monotone (Order.succ_le_of_lt hd)

/-- Closed-set size tests for the initial ordinal and the three standard
final segments of an infinite cardinal. -/
theorem closed_tests {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    ((∀ s : Set (LowerOrdinal κ.ord), IsClosed s → s.Nonempty → ¬s.Countable) ↔ ℵ₁ ≤ κ) ∧
      (∃ s : Set (LowerOrdinal (κ.ord + 1)), IsClosed s ∧ s.Nonempty ∧ s.Countable) ∧
      (∃ s : Set (LowerOrdinal (κ.ord + ω)), IsClosed s ∧ s.Nonempty ∧ s.Countable) ∧
      (∀ s : Set (LowerOrdinal (κ.ord + ω₁)), IsClosed s → s.Nonempty → ¬s.Countable) := by
  refine ⟨⟨fun h ↦ ?_, uncountableClosed_initial⟩,
    countableClosed_add_small _ zero_lt_one (one_lt_omega0.trans omega0_lt_omega_one),
    countableClosed_add_small _ omega0_pos omega0_lt_omega_one,
    uncountableClosed_of_not_lindelof _ ?_⟩
  · have hp : 0 < κ.ord := omega0_pos.trans_le (omega0_le_ord.mpr hκ)
    have hn := (uncountableClosed_iff _).mp h 0 hp
    rwa [zero_add, ← ord_aleph, ord_le_ord] at hn
  · rw [lindelof_iff, cof_add _ (isSuccLimit_omega 1).ne_zero, cof_omega_one]
    exact aleph0_lt_aleph_one.not_ge

end TopologyByExample.LowerOrdinal
