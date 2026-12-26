/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationaryPsi
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Constant sections of closed sets on a club

A closed subset of ω₁ × ℝ has constant vertical section on a closed
unbounded set. Project its intersection with each basic horizontal strip.
A bounded projection misses some club and an unbounded projection is
dense along its closure, itself a club. Intersect these countably many
clubs and use closedness to compare any two sections there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.ClubSections

/-- A closed unbounded set of countable ordinals. -/
public abbrev Club := FirstCountableCorsonNonEberlein.IsClub

/-- Every countable intersection of clubs is a club. -/
public theorem club_iInter {I : Type} [Countable I] [Nonempty I]
    {C : I → Set OmegaOne} (h : ∀ i, Club (C i)) : Club (⋂ i, C i) := by
  obtain ⟨e, he⟩ := exists_surjective_nat I
  rw [← he.iInter_comp C]
  exact StationaryPsi.isClubIInter fun n ↦ h (e n)

/-- The intersection of two clubs is a club. -/
public theorem club_inter {C D : Set OmegaOne} (hc : Club C) (hd : Club D) : Club (C ∩ D) := by
  let U (b : Bool) := if b then C else D
  have hu (b) : Club (U b) := by cases b <;> simp [U, hc, hd]
  have h : (⋂ b, U b) = C ∩ D := by
    ext x
    simp [U, and_comm]
  exact h ▸ club_iInter hu

private theorem projection_test (P : Set OmegaOne) :
    ∃ C : Set OmegaOne, Club C ∧ ∀ a ∈ C, ∀ b ∈ C, a ∈ P → b ∈ closure P := by
  by_cases h : BddAbove P
  · obtain ⟨c, hc⟩ := h
    have ho : IsClosed (Ioi c) := by
      rw [← compl_Iic]
      exact (OmegaOne.isOpen_Iic c).isClosed_compl
    have hu : ¬ BddAbove (Ioi c) := by
      rw [not_bddAbove_iff]
      intro x
      obtain ⟨y, hy⟩ := exists_gt (max c x)
      exact ⟨y, (le_max_left _ _).trans_lt hy, (le_max_right _ _).trans_lt hy⟩
    exact ⟨_, ⟨ho, hu⟩, fun _ ha _ _ hp ↦ ((hc hp).not_gt ha).elim⟩
  exact ⟨closure P, ⟨isClosed_closure, fun h' ↦ h (h'.mono subset_closure)⟩,
    fun _ _ _ hb _ ↦ hb⟩

/-- The sections of a closed subset of ω₁ × ℝ agree on some club. -/
public theorem closed_sections {F : Set (OmegaOne × ℝ)} (hf : IsClosed F) :
    ∃ T : Set ℝ, IsClosed T ∧ ∃ C, Club C ∧ ∀ a ∈ C, ∀ x, (a, x) ∈ F ↔ x ∈ T := by
  let P (W : countableBasis ℝ) := {a | ∃ x ∈ W.val, (a, x) ∈ F}
  choose D hd ht using fun W ↦ projection_test (P W)
  have : Nonempty (countableBasis ℝ) := by
    obtain ⟨W, hw, -⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
      (mem_univ (0 : ℝ)) isOpen_univ
    exact ⟨⟨W, hw⟩⟩
  let C := ⋂ W, D W
  have hc : Club C := club_iInter hd
  have same (a b : OmegaOne) (ha : a ∈ C) (hb : b ∈ C) (x : ℝ)
      (hx : (a, x) ∈ F) : (b, x) ∈ F := by
    by_contra he
    obtain ⟨U, V, hu, hv, hbu, hxv, hs⟩ := isOpen_prod_iff.mp hf.isOpen_compl b x he
    obtain ⟨W, hw, hxw, hwv⟩ :=
      (isBasis_countableBasis ℝ).exists_subset_of_mem_open hxv hv
    have hm := ht ⟨W, hw⟩ a (mem_iInter.mp ha _) b (mem_iInter.mp hb _) ⟨x, hxw, hx⟩
    obtain ⟨c, hcu, y, hy, hcy⟩ := mem_closure_iff.mp hm U hu hbu
    exact hs (a := (c, y)) ⟨hcu, hwv hy⟩ hcy
  obtain ⟨b, hb, -⟩ := not_bddAbove_iff.mp hc.2 ⊥
  exact ⟨Prod.mk b ⁻¹' F, hf.preimage (continuous_const.prodMk continuous_id),
    C, hc, fun a ha x ↦ ⟨same a b ha hb x, same b a hb ha x⟩⟩

end TopologyByExample.ClubSections
