/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# The first jump of the countable power

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Cardinal Order

/-- A sequence indexed by a set smaller than the cofinality is bounded. -/
theorem above {L I : Type} [LinearOrder L] (h : #I < cof L) (f : I → L) :
    ∃ i, ∀ j, f j < i := by
  by_contra! hn
  exact h.not_ge ((cof_le (s := range f) (fun i ↦ by
    obtain ⟨j, hj⟩ := hn i
    exact ⟨_, mem_range_self j, hj⟩)).trans mk_range_le)

/-- The ordinal index for a set of cardinality κ. -/
abbrev Idx (κ : Cardinal.{0}) := κ.ord.ToType

theorem mk_idx (κ : Cardinal.{0}) : #(Idx κ) = κ := mk_ord_toType _

theorem mk_before {κ : Cardinal.{0}} (i : Idx κ) : #(Iio i) < κ :=
  (mk_Iio_lt i (by rw [mk_idx]; exact (Ordinal.type_toType _).symm)).trans_eq (mk_idx κ)

/-- At a cardinal of uncountable cofinality every countable sequence is accounted
for by one proper initial segment. -/
theorem bounded_power {μ κ : Cardinal.{0}} (hc : ℵ₀ < μ.ord.cof) (hm : μ ≤ κ)
    (hp : ∀ ν < μ, ν ^ ℵ₀ ≤ κ) : μ ^ ℵ₀ ≤ κ := by
  have hl := hc.le.trans (Ordinal.cof_le_card _)
  rw [card_ord] at hl
  let A (i : Idx μ) := {f : ℕ → Idx μ | ∀ n, f n < i}
  have hs (i) : #(A i) ≤ κ := by
    let g (z : A i) (n : ℕ) : Iio i := ⟨z.val n, z.property n⟩
    have hg : Function.Injective g :=
      fun _ _ he ↦ Subtype.ext (funext fun n ↦ congrArg Subtype.val (congrFun he n))
    exact (mk_le_of_injective hg).trans (by
      rw [← power_def, mk_nat]
      exact hp _ (mk_before i))
  have he : (univ : Set (ℕ → Idx μ)) ⊆ ⋃ i, A i := by
    intro f _
    exact mem_iUnion.mpr (above (by simpa only [mk_nat, Idx, Ordinal.cof_toType] using hc) f)
  have h := (mk_le_mk_of_subset he).trans ((mk_iUnion_le A).trans
    (mul_le_of_le (hl.trans hm) ((mk_idx _).le.trans hm) (ciSup_le' hs)))
  rwa [mk_univ, ← power_def, mk_idx, mk_nat] at h

/-- A jump past a fixed bound has to start at a singular cardinal of countable
cofinality, provided the bound is at least the continuum. -/
theorem jump {κ : Cardinal.{0}} (hk : 𝔠 < κ) (hj : ∃ μ < κ, κ ≤ μ ^ ℵ₀) :
    ∃ μ < κ, κ ≤ μ ^ ℵ₀ ∧ 𝔠 < μ ∧ μ.ord.cof = ℵ₀ ∧ μ.IsSingular := by
  let T := {μ : Cardinal.{0} | μ < κ ∧ κ ≤ μ ^ ℵ₀}
  have ht : T.Nonempty := hj
  let μ := wellFounded_lt.min T ht
  obtain ⟨hm, hp⟩ := (wellFounded_lt.min_mem T ht : μ ∈ T)
  have hl : 𝔠 < μ := lt_of_not_ge fun h ↦ hk.not_ge
    (hp.trans ((power_le_power_right h).trans_eq continuum_power_aleph0))
  have hω := aleph0_lt_continuum.trans hl
  have hu : μ.ord.cof ≤ ℵ₀ := by
    by_contra! hb
    have h (ν) (hν : ν < μ) : ν ^ ℵ₀ < κ :=
      lt_of_not_ge fun h ↦ wellFounded_lt.not_lt_min T (show ν ∈ T from ⟨hν.trans hm, h⟩) hν
    by_cases h' : ∀ ν < μ, ν ^ ℵ₀ ≤ μ
    · exact hm.not_ge (hp.trans (bounded_power hb le_rfl h'))
    obtain ⟨ν, hν, hn⟩ := not_forall₂.mp h'
    have hv := lt_of_not_ge hn
    exact (h ν hν).not_ge (hp.trans ((power_le_power_right hv.le).trans (by
      rw [← power_mul, mul_eq_self le_rfl])))
  have hs : μ.IsSingular := ⟨hω.le, (hu.trans_lt hω).ne⟩
  exact ⟨μ, hm, hp, hl, hu.antisymm (Ordinal.aleph0_le_cof_iff.mpr
    (Ordinal.one_lt_cof_iff.mpr (isSuccLimit_ord hω.le))), hs⟩

end TopologyByExample.CantorColouring
