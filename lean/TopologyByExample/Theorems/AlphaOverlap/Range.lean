/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Union
import all TopologyByExample.Theorems.AlphaInjection
import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# The range of hereditary tests inside the first gap

The possible persistence profiles are the initial segments bounded
by a countable ordinal, and the entire chain. No one family gives
all the countable levels without the endpoint ω₁. Consequently
compact-incidence selection cannot be represented by any single
hereditary test under 𝔭 = 𝔠.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

open Cardinal CardinalCharacteristics

variable {κ : Ordinal.{0}} {R : Family} {A : Set Ordinal.{0}}

/-- The persistence levels relevant inside the first gap. -/
def levels (R : Family) : Set Ordinal.{0} := {κ | GapLevel κ ∧ Persistent R κ}

/-- A downward closed subset of the possible critical ordinals. -/
def InitialLevels (A : Set Ordinal.{0}) : Prop :=
  ∀ κ ∈ A, GapLevel κ ∧ ∀ β, GapLevel β → β ≤ κ → β ∈ A

/-- The profile is bounded by a countable ordinal. -/
def CountablyBounded (A : Set Ordinal.{0}) : Prop :=
  ∃ β < ω₁, ∀ κ ∈ A, κ ≤ β

/-- Every critical ordinal in the gap is infinite. -/
theorem GapLevel.omega_le (h : GapLevel κ) : ω ≤ κ := by
  rcases h with rfl | ⟨ξ, hξ, -, rfl⟩
  · exact Ordinal.omega0_lt_omega_one.le
  exact Ordinal.left_le_opow _ hξ

/-- The last possible critical ordinal is ω₁. -/
theorem GapLevel.le_omega_one (h : GapLevel κ) : κ ≤ ω₁ := by
  rcases h with rfl | ⟨ξ, -, hc, rfl⟩
  · exact le_rfl
  exact (Ordinal.isPrincipal_opow_omega 1 Ordinal.omega0_lt_omega_one hc).le

/-- An infinite clique contributes every level. -/
theorem HasClique.levels_eq (h : HasClique R) (hr : Antitone R) (h0 : R ∅) :
    levels R = {κ | GapLevel κ} :=
  Set.ext fun _ ↦ ⟨And.left, fun hk ↦ ⟨hk,
    ((persistent_omega_one hr h0).mpr h).mono (GapLevel.le_omega_one hk)⟩⟩

/-- A family with no infinite clique has bounded profile. -/
theorem levels_bounded (hr : Antitone R) (h0 : R ∅) (hn : ¬ HasClique R) :
    CountablyBounded (levels R) := by
  obtain ⟨β, hb, he⟩ := (no_clique_iff hr h0).mp hn
  refine ⟨β, hb, ?_⟩
  rintro κ ⟨-, M, hi, hm⟩
  exact le_of_not_gt fun h ↦
    hm M Subset.rfl hi β h (nerveRank_antitone β (fun _ h ↦ h.2) he)

/-- Realize any bounded initial segment by one union on disjoint blocks. -/
theorem realize_bounded (ha : InitialLevels A) (hb : CountablyBounded A) :
    ∃ R : Family, Antitone R ∧ R ∅ ∧ levels R = A := by
  obtain ⟨β, hb, hu⟩ := hb
  have hc : A.Countable :=
    (countable_Iio_of_lt_omega_one ((isSuccLimit_omega 1).succ_lt hb)).mono
      fun κ hk ↦ mem_Iio.mpr (Order.lt_succ_of_le (hu κ hk))
  have : Countable A := hc.to_subtype
  obtain ⟨c, hf⟩ := Countable.exists_injective_nat A
  choose T ht using fun i : A ↦ exists_universal ((hu i.val i.property).trans_lt hb)
  have hh (i) := (ht i).hereditary
  refine ⟨blockUnion c T, blockUnion_antitone c hh, .inl rfl, Set.ext fun κ ↦ ?_⟩
  constructor
  · rintro ⟨hk, hm⟩
    obtain ⟨i, hi⟩ := blockUnion_bound (α := Subtype.val) hf hh (fun i ↦ (ht i).upper)
      hk.omega_le hm
    exact (ha i.val i.property).2 κ hk hi
  intro hk
  exact ⟨(ha κ hk).1, persistent_blockUnion c ⟨κ, hk⟩ (ht ⟨κ, hk⟩).lower⟩

/-- Exact ZFC range of persistence profiles. -/
theorem levels_range (A : Set Ordinal.{0}) :
    (∃ R : Family, Antitone R ∧ R ∅ ∧ levels R = A) ↔
      InitialLevels A ∧ (CountablyBounded A ∨ A = {κ | GapLevel κ}) := by
  constructor
  · rintro ⟨R, hr, h0, rfl⟩
    refine ⟨fun _ hk ↦ ⟨hk.1, fun β hb he ↦ ⟨hb, hk.2.mono he⟩⟩, ?_⟩
    by_cases h : HasClique R
    · exact .inr (h.levels_eq hr h0)
    exact .inl (levels_bounded hr h0 h)
  rintro ⟨ha, hb | rfl⟩
  · exact realize_bounded ha hb
  have hr : Antitone (fun _ : Finset ℕ ↦ True) := fun _ _ _ _ ↦ trivial
  have hc : HasClique (fun _ ↦ True) := ⟨_, infinite_univ, fun _ _ ↦ trivial⟩
  exact ⟨_, hr, trivial, hc.levels_eq hr trivial⟩

/-- No one hereditary test gives exactly compact-incidence selection,
even when tested just on the stated countable first-gap examples. -/
theorem compact_not_one_family (h : pseudoIntersectionNumber = 𝔠)
    (hr : Antitone R) (h0 : R ∅) :
    ∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧
      ¬ ((∀ x : X, HalfFor x CompactIncidence) ↔ ∀ x : X, HalfFor x (OnFamily R)) := by
  by_cases hh : HasClique R
  · obtain ⟨X, t, hw, hp⟩ := upper_separation h
    exact ⟨X, t, hw, fun he ↦ hw.not_one ⟨fun x ↦ hh.halfFor_iff.mp (he.mp hp x)⟩⟩
  obtain ⟨β, hb, he⟩ := (no_clique_iff hr h0).mp hh
  have hβ : 0 < Order.succ β := Order.lt_succ_of_le zero_le
  obtain ⟨X, t, hw, hp, x, hx⟩ := realize_power h hβ ((isSuccLimit_omega 1).succ_lt hb)
  have hl : β < ω ^ Order.succ β :=
    (Order.lt_succ β).trans_le (Ordinal.right_le_opow _ Ordinal.one_lt_omega0)
  refine ⟨X, t, hw, fun hi ↦ exists_firstFailure.mp ⟨_, hx⟩ (hi.mpr ?_ x)⟩
  exact fun y ↦ (hp y β hl).mono fun _ hs ↦ hs.ranked he

end TopologyByExample.Alpha.Overlap
