/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Club
public import TopologyByExample.Theorems.DowkerBounded.Shifts

/-!
# Stationary thinning of the deletion data

The lower-trace prefixes and the disagreements of the upper functions are finite.
After pressing down two bounds, there are only countably many finite profile lists.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}

open Classical in
/-- The finite list of profiles, with repetitions suppressed. -/
def profiles (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (r b : Ω) (F : Finset Ω) :
    Finset Profile := F.image (profile e L r b)

theorem mem_profiles {b r : Ω} {F : Finset Ω} {p : Profile} :
    p ∈ profiles e L r b F ↔ ∃ t ∈ F, profile e L r b t = p := by
  classical
  exact Finset.mem_image

theorem profiles_le (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (r b : Ω) (F : Finset Ω) :
    (profiles e L r b F).card ≤ F.card := by
  classical
  exact Finset.card_image_le

private theorem countable_profiles (he : CoherentFTO e) (r : Ω) :
    {P : Finset Profile | ∀ p ∈ P, (∀ y ∈ p.1, y < r) ∧ p.2 ∈ range (restr e r)}.Countable := by
  have h := (countable_finset_lt r).prod (countable_range_restr he r)
  refine ((countable_ofPred_finite_subset h).preimage Finset.coe_injective).mono ?_
  intro P hp
  exact ⟨P.finite_toSet, fun p h ↦ hp p h⟩

/-- The cutoff and later ordinals at a proposed failure. -/
def Failure (bad : Ω → Ω → Finset Ω → Prop) (b : Ω) : Prop :=
  IsSuccLimit b ∧ ∃ θ < b, ∃ F : Finset Ω, (∀ t ∈ F, b < t) ∧ bad b θ F

/-- Uniform bounds for prefix data and for the cutoff. -/
structure Bounds (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (b r q : Ω) (F : Finset Ω) : Prop where
  /-- The parent is a nonzero limit. -/
  limit : IsSuccLimit b
  /-- The cutoff is strictly below the parent. -/
  lt : q < b
  /-- The prefix bound is at most the cutoff. -/
  le : r ≤ q
  /-- Each later trace starts with a fixed prefix below the bound. -/
  later : ∀ t ∈ F, b < t ∧ Below e L r b t
  /-- The main trace is strictly above the prefix bound. -/
  high : ∀ a, q < a → a < b → ∀ y ∈ L a b, r < y

variable {bad : Ω → Ω → Finset Ω → Prop}

private theorem bound_single (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {b : Ω} (h : Failure bad b) :
    ∃ r < b, ∃ q < b, ∃ F : Finset Ω, Bounds e L b r q F ∧ ∃ θ ≤ q, bad b θ F := by
  obtain ⟨hl, θ, ht, F, hf, hb⟩ := h
  let S (t : Ω) := (L b t : Set Ω) ∪ {y | y < b ∧ e t y ≠ e b y}
  have hs : (⋃ t ∈ (F : Set Ω), S t).Finite :=
    F.finite_toSet.biUnion fun t h ↦ (L b t).finite_toSet.union (he.finite_ne _ _ (hf t h))
  obtain ⟨r, hr, hu⟩ := exists_gt_of_finite hl hs (by
    intro y hy
    obtain ⟨t, _, h | h⟩ := mem_iUnion₂.mp hy
    · exact hL.lt_of_mem hl.bot_lt h
    exact h.1)
  obtain ⟨q, hq, hv⟩ := hL.limit b hl r hr
  refine ⟨r, hr, max r (max θ q), max_lt hr (max_lt ht hq), F,
    ⟨hl, max_lt hr (max_lt ht hq), le_max_left _ _, ?_, ?_⟩,
    θ, (le_max_left _ _).trans (le_max_right _ _), hb⟩
  · intro t ht
    refine ⟨hf t ht, fun y hy ↦ hu _ (mem_iUnion₂.mpr ⟨t, ht, Or.inl hy⟩), ?_⟩
    intro y hy hyb
    by_contra hn
    exact hy.not_gt (hu _ (mem_iUnion₂.mpr ⟨t, ht, Or.inr ⟨hyb, hn⟩⟩))
  intro a ha
  exact hv a (((le_max_right _ _).trans (le_max_right _ _)).trans_lt ha)

/-- Any stationary set of failures has a common pair of bounds and common profiles. -/
theorem prepare (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (h : IsStationary {b | Failure bad b}) :
    ∃ r q : Ω, ∃ P : Finset Profile, IsStationary {b | ∃ F : Finset Ω,
      Bounds e L b r q F ∧ profiles e L r b F = P ∧ ∃ θ ≤ q, bad b θ F} := by
  obtain ⟨r, hr⟩ := press h fun _ hb ↦ bound_single he hL hb
  obtain ⟨q, hq⟩ := press hr fun _ hb ↦ hb.2.2
  let T (b : Ω) (P : Finset Profile) := ∃ F : Finset Ω,
    Bounds e L b r q F ∧ profiles e L r b F = P ∧ ∃ θ ≤ q, bad b θ F
  obtain ⟨P, _, hp⟩ := thin hq (countable_profiles he r) (P := T) (by
    intro b hb
    obtain ⟨F, hF, hi⟩ := hb.2.2
    refine ⟨profiles e L r b F, ?_, F, hF, rfl, hi⟩
    intro p h
    obtain ⟨t, ht, rfl⟩ := mem_profiles.mp h
    exact ⟨(hF.later _ ht).2.1, restr_mem_range _ _ _⟩)
  exact ⟨r, q, P, hp.mono fun _ hb ↦ hb.2⟩

end TopologyByExample.DowkerBounded
