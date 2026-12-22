/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalModels
public import TopologyByExample.Theorems.BelowMeasurable
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.SparseTwin008

/-!
# Cardinal intervals for Toronto chains

A hereditarily connected Artinian T₀ Toronto space has the lower topology
on an initial ordinal. Its Lindelöf property detects countable cofinality.
The first two relevant sizes above any infinite lower bound are its successor
and the supremum of its finite successors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Order
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.LowerOrdinal

universe u

/-- A Toronto chain of cardinality κ, with the Lindelöf property prescribed by L. -/
def TorontoCardinal (κ : Cardinal.{u}) (L : Prop) : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), ArtinianSpace X ∧ HereditarilyConnectedSpace X ∧
    T0Space X ∧ TorontoSpace X ∧ #X = κ ∧ (LindelofSpace X ↔ L)

/-- The cofinality criterion also determines necessity, since every Toronto
chain has the order type of its initial ordinal. -/
theorem torontoCardinal_iff {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (L : Prop) :
    TorontoCardinal κ L ↔ (κ.ord.cof = ℵ₀ ↔ L) := by
  obtain ⟨hc, ht, -, hl⟩ := initial hk
  constructor
  · rintro ⟨X, t, hA, hH, hT, htor, he, hL⟩
    have : ScatteredSpace X := ArtinianSpace.scattered
    obtain ⟨a, ⟨e⟩⟩ := exists_homeomorph X
    have hi := (toronto_iff a).mp ((TorontoSpace.invariant e).mp htor)
    have ha : κ.ord = a := by
      rw [← he, mk_congr e.toEquiv, cardinality]
      exact hi.ord_card
    rw [Homeomorph.lindelofSpace_iff e, ← ha] at hL
    exact hl.symm.trans hL
  intro h
  exact ⟨LowerOrdinal κ.ord, inferInstance, inferInstance, inferInstance, inferInstance,
    ht, hc, hl.trans h⟩

private theorem omega_cof (i : Ordinal.{u}) : (ℵ_ (i + ω)).ord.cof = ℵ₀ := by
  rw [ord_aleph, Ordinal.cof_omega (Ordinal.isSuccLimit_add _ Ordinal.isSuccLimit_omega0),
    Ordinal.cof_add _ omega0_pos.ne', cof_omega0]

private theorem next_limit {i : Ordinal.{u}} {κ : Cardinal.{u}} (hk : ℵ_ i < κ)
    (hc : κ.ord.cof = ℵ₀) : ℵ_ (i + ω) ≤ κ := by
  have hi := (aleph0_le_aleph _).trans_lt hk
  have hs : κ.IsSingular := ⟨hi.le, (hc.trans_lt hi).ne⟩
  obtain ⟨j, rfl⟩ := mem_range_aleph_iff.mpr hi.le
  have hij := aleph_lt_aleph.mp hk
  have hd := Ordinal.isSuccLimit_sub hs.isSuccLimit_of_aleph.isSuccPrelimit hij
  apply aleph_le_aleph.mpr
  exact (add_le_add_right (omega0_le_of_isSuccLimit hd) i).trans_eq
    (Ordinal.add_sub_cancel_of_le hij.le)

/-- In an open interval above an infinite cardinal, the first cardinality
of a non-Lindelöf Toronto chain is the successor, and the first cardinality
of a Lindelöf one is the supremum of the finite successors. -/
theorem toronto_intervals (i : Ordinal.{u}) (b : Cardinal.{u}) :
    ((∃ κ, ℵ_ i < κ ∧ κ < b ∧ TorontoCardinal κ False) ↔ ℵ_ (i + 1) < b) ∧
    ((∃ κ, ℵ_ i < κ ∧ κ < b ∧ TorontoCardinal κ True) ↔ ℵ_ (i + ω) < b) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨κ, hk, hb, -⟩
    rw [← succ_aleph]
    exact (succ_le_of_lt hk).trans_lt hb
  · intro h
    have hi : ℵ_ i < ℵ_ (i + 1) := by rw [← succ_aleph]; exact lt_succ _
    refine ⟨_, hi, h, (torontoCardinal_iff (aleph0_le_aleph _) _).mpr ?_⟩
    rw [(isRegular_aleph_add_one i).cof_ord]
    exact iff_false_intro ((aleph0_le_aleph _).trans_lt hi).ne'
  · rintro ⟨κ, hk, hb, ht⟩
    have he := ((torontoCardinal_iff ((aleph0_le_aleph _).trans hk.le) _).mp ht).mpr trivial
    exact (next_limit hk he).trans_lt hb
  intro h
  exact ⟨_, aleph_lt_aleph.mpr (lt_add_of_pos_right _ omega0_pos), h,
    (torontoCardinal_iff (aleph0_le_aleph _) _).mpr (iff_true_intro (omega_cof i))⟩

private theorem below_succ {κ : Cardinal.{u}} (h : BelowMeasurable κ.out) :
    BelowMeasurable (succ κ).out := by
  apply BelowMeasurable.of_le _ h.powerset
  rw [mk_out, mk_set, mk_out]
  exact succ_le_of_lt (cantor κ)

private theorem below_omega {i : Ordinal.{u}} (h : BelowMeasurable (ℵ_ i).out) :
    BelowMeasurable (ℵ_ (i + ω)).out := by
  let F (n : ℕ) := (ℵ_ (i + n)).out
  have small (n) : BelowMeasurable (F n) := by
    change BelowMeasurable (ℵ_ (i + (n : ℕ))).out
    induction n with
    | zero => simpa using h
    | succ n ih =>
      rw [Nat.cast_succ, ← add_assoc, ← succ_aleph]
      exact below_succ ih
  have hn (n) : Nonempty (F n) := mk_ne_zero_iff.mp (by
    change #(ℵ_ (i + (n : ℕ))).out ≠ 0
    rw [mk_out]
    exact (aleph0_pos.trans_le (aleph0_le_aleph _)).ne')
  have hle (n : ℕ) : ℵ_ (i + n) ≤ #(∀ n, F n) := by
    refine (mk_out _).symm.trans_le (mk_le_of_surjective (f := fun f : ∀ n, F n ↦ f n) ?_)
    intro x
    exact ⟨Function.update (fun n ↦ Classical.choice (hn n)) n x, Function.update_self ..⟩
  apply BelowMeasurable.of_le _ (BelowMeasurable.pi BelowMeasurable.of_countable small)
  rw [mk_out]
  obtain ⟨j, hj⟩ := mem_range_aleph_iff.mpr ((aleph0_le_aleph _).trans (hle 0))
  rw [← hj, aleph_le_aleph, Ordinal.add_le_iff_of_isSuccLimit Ordinal.isSuccLimit_omega0]
  intro o ho
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp ho
  exact aleph_le_aleph.mp ((hle n).trans_eq hj.symm)

/-- Above any infinite size one can choose the Lindelöf property freely
for a Toronto chain while staying on the same side of the first measurable
cardinal, if there is one. -/
theorem larger_toronto {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (L : Prop) :
    ∃ μ, κ < μ ∧ TorontoCardinal μ L ∧
      (BelowMeasurable μ.out ↔ BelowMeasurable κ.out) := by
  have reverse {μ : Cardinal.{u}} (h : κ < μ) (hb : BelowMeasurable μ.out) :
      BelowMeasurable κ.out := BelowMeasurable.of_le (by rw [mk_out, mk_out]; exact h.le) hb
  by_cases hl : L
  · obtain ⟨i, rfl⟩ := mem_range_aleph_iff.mpr hk
    have hi : ℵ_ i < ℵ_ (i + ω) := aleph_lt_aleph.mpr (lt_add_of_pos_right _ omega0_pos)
    exact ⟨_, hi, (torontoCardinal_iff (aleph0_le_aleph _) _).mpr
      (iff_of_true (omega_cof i) hl), reverse hi, below_omega⟩
  have hi := lt_succ κ
  refine ⟨_, hi, (torontoCardinal_iff (hk.trans hi.le) _).mpr ?_, reverse hi, below_succ⟩
  rw [(isRegular_succ hk).cof_ord]
  exact iff_of_false (hk.trans_lt hi).ne' hl

/-- The exact thresholds in the interval between the first uncountable
cardinal and the continuum. -/
theorem continuum_intervals :
    ((∃ κ : Cardinal.{u}, ℵ₁ < κ ∧ κ < 𝔠 ∧ TorontoCardinal κ False) ↔ (ℵ_ 2 : Cardinal.{u}) < 𝔠) ∧
    ((∃ κ : Cardinal.{u}, ℵ₁ < κ ∧ κ < 𝔠 ∧ TorontoCardinal κ True) ↔
      (ℵ_ ω : Cardinal.{u}) ≤ 𝔠) := by
  have ht := toronto_intervals.{u} 1 𝔠
  rw [one_add_omega0, show (1 + 1 : Ordinal.{u}) = 2 by norm_num] at ht
  refine ⟨ht.1, ht.2.trans ⟨LT.lt.le, fun h ↦ h.lt_of_ne ?_⟩⟩
  intro he
  have hc : ℵ₀ < (𝔠 : Cardinal.{u}).ord.cof := by
    rw [continuum]
    exact lt_cof_ord_power le_rfl Cardinal.one_lt_two
  have ho : (ℵ_ ω : Cardinal.{u}).ord.cof = ℵ₀ := by
    simp
  exact hc.ne' (he ▸ ho)

/-- Above the power of the continuum, both Lindelöf alternatives occur
below every measurable cardinal. Beyond a measurable cardinal either
alternative occurs exactly if such a cardinal exists. -/
theorem above_power (L : Prop) :
    (∃ μ : Cardinal.{u}, 2 ^ 𝔠 < μ ∧ TorontoCardinal μ L ∧ BelowMeasurable μ.out) ∧
    ((∃ μ : Cardinal.{u}, 2 ^ 𝔠 < μ ∧ TorontoCardinal μ L ∧ ¬BelowMeasurable μ.out) ↔
      ¬∀ X : Type u, BelowMeasurable X) := by
  have hk : ℵ₀ ≤ (2 : Cardinal.{u}) ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
  obtain ⟨μ, hm, ht, he⟩ := larger_toronto hk L
  refine ⟨⟨μ, hm, ht, he.mpr (BelowMeasurable.two_continuum (mk_out _).le)⟩, ?_⟩
  constructor
  · rintro ⟨κ, -, -, hn⟩ h
    exact hn (h _)
  intro h
  obtain ⟨Y, hy⟩ := not_forall.mp h
  have hY : 2 ^ 𝔠 < #Y := lt_of_not_ge (fun h' ↦ hy (BelowMeasurable.two_continuum h'))
  obtain ⟨ν, hv, ht', he'⟩ := larger_toronto (hk.trans hY.le) L
  exact ⟨ν, hY.trans hv, ht', fun h' ↦ hy
    (BelowMeasurable.of_le (mk_out _).ge (he'.mp h'))⟩

end TopologyByExample.LowerOrdinal
