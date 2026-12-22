/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseStrata
public import TopologyByExample.Theorems.TwinDenseExpansion

/-!
# The refinement by two dense open sets as a stratification

Declaring two disjoint dense sets with dense complement open is the same as refining by the
stratification with one least stratum and two maximal ones.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TwinDense

/-- A least element with two incomparable elements above it. -/
inductive Fork
  /-- The least element. -/
  | stem
  /-- A maximal element. -/
  | tine (i : Bool)

namespace Fork

/-- The order of the fork. -/
protected def le : Fork → Fork → Prop
  | stem, _ => True
  | tine i, tine j => i = j
  | tine _, stem => False

instance : PartialOrder Fork where
  le := Fork.le
  le_refl a := by cases a <;> simp [Fork.le]
  le_trans a b c := by cases a <;> cases b <;> cases c <;> simp [Fork.le]; grind
  le_antisymm a b := by cases a <;> cases b <;> simp [Fork.le]; grind

instance : OrderBot Fork where
  bot := stem
  bot_le _ := trivial

instance : Nontrivial Fork := ⟨stem, tine true, Fork.noConfusion⟩

theorem tine_le {i : Bool} {a : Fork} : tine i ≤ a ↔ a = tine i := by
  cases a with
  | stem => exact ⟨False.elim, fun h ↦ Fork.noConfusion h⟩
  | tine j => exact ⟨fun h ↦ congrArg tine (Eq.symm h), fun h ↦ h ▸ le_rfl⟩

end Fork

variable {X : Type*} [TopologicalSpace X] (D : TwinDense X)

open Classical in
/-- The stratum of a point. -/
noncomputable def rank (x : X) : Fork :=
  if h : ∃ i, x ∈ D.part i then .tine h.choose else .stem

theorem rank_eq_tine {x : X} {i : Bool} : D.rank x = .tine i ↔ x ∈ D.part i := by
  by_cases h : ∃ i, x ∈ D.part i
  · rw [rank, dite_eq_left h, Fork.tine.injEq]
    refine ⟨fun hi ↦ hi ▸ h.choose_spec, fun hx ↦ ?_⟩
    by_contra hne
    have hc := h.choose_spec
    cases i <;> cases hj : h.choose <;> rw [hj] at hc hne
    exacts [hne rfl, disjoint_left.1 D.disjoint hx hc, disjoint_left.1 D.disjoint hc hx, hne rfl]
  · rw [rank, dite_eq_right h]
    exact ⟨fun h ↦ Fork.noConfusion h, fun hx ↦ (h ⟨i, hx⟩).elim⟩

theorem rank_eq_stem {x : X} : D.rank x = .stem ↔ x ∉ ⋃ i, D.part i := by
  rw [mem_iUnion]
  by_cases h : ∃ i, x ∈ D.part i
  · rw [rank, dite_eq_left h]
    exact ⟨fun h ↦ Fork.noConfusion h, fun h' ↦ (h' h).elim⟩
  · rw [rank, dite_eq_right h]
    exact ⟨fun _ ↦ h, fun _ ↦ rfl⟩

/-- The stratification with the two dense sets as maximal strata. -/
noncomputable def strata : DenseStrata X Fork where
  rank := D.rank
  dense_fibre p := by
    cases p with
    | stem => exact D.dense_rest.mono fun _ hx ↦ D.rank_eq_stem.2 hx
    | tine i => exact (D.dense_part i).mono fun _ hx ↦ D.rank_eq_tine.2 hx

theorem mem_star_iff {x y : X} : y ∈ D.star x ↔ D.rank x ≤ D.rank y := by
  cases h : D.rank x with
  | stem => exact ⟨fun _ ↦ trivial, fun _ ↦ D.mem_star_rest (D.rank_eq_stem.1 h) y⟩
  | tine i => rw [D.mem_star_part (D.rank_eq_tine.1 h), Fork.tine_le, D.rank_eq_tine]

/-- The refinement by two dense open sets is the refinement by the stratification. -/
noncomputable def homeomorphStrata : D.Space ≃ₜ D.strata.Space where
  toEquiv := D.forget.trans D.strata.forget.symm
  continuous_toFun := continuous_iff_continuousAt.2 fun x s hs ↦ by
    obtain ⟨U, hU, hxU, hUs⟩ := D.strata.mem_nhds_iff.1 hs
    exact D.mem_nhds_iff.2 ⟨U, hU, hxU, fun y hy h ↦ hUs _ hy (D.mem_star_iff.1 h)⟩
  continuous_invFun := continuous_iff_continuousAt.2 fun x s hs ↦ by
    obtain ⟨U, hU, hxU, hUs⟩ := D.mem_nhds_iff.1 hs
    exact D.strata.mem_nhds_iff.2 ⟨U, hU, hxU, fun y hy h ↦ hUs _ hy (D.mem_star_iff.2 h)⟩

end TopologyByExample.TwinDense
