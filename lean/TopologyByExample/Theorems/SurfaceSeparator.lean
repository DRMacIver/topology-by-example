/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfacePatch
import Mathlib.Tactic.Linarith

/-!
# A smooth separator on the domain of a surface atlas

Sum finitely many chart bumps to obtain a smooth function at least
two on a compact set and zero off a prescribed neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Atlas

variable {X : Type*} [TopologicalSpace X] {A : Atlas X}

theorem patches [T2Space X] {K O : Set X} (hk : IsCompact K)
    (ha : K ⊆ A.domain) (ho : IsOpen O) (h : K ⊆ O) :
    ∃ F : Set (Patch A), F.Finite ∧ (∀ P ∈ F, ∀ x ∉ O, P.w x = 0) ∧
      K ⊆ ⋃ P ∈ F, P.core := by
  let B := {P : Patch A | ∀ x ∉ O, P.w x = 0}
  have hc : K ⊆ ⋃ P ∈ B, interior P.core := by
    intro x hx
    obtain ⟨P, hp, hw⟩ := exists_patch (ha hx) (ho.mem_nhds (h hx))
    exact mem_iUnion₂.mpr ⟨P, hw, hp⟩
  obtain ⟨F, hf, hf', hc'⟩ := hk.elim_finite_subcover_image (fun _ _ ↦ isOpen_interior) hc
  exact ⟨F, hf', fun _ hp ↦ hf hp, hc'.trans (iUnion₂_mono fun _ _ ↦ interior_subset)⟩

private theorem sum_bumps {F : Set (Patch A)} (hF : F.Finite) {O : Set X}
    (h : ∀ P ∈ F, ∀ x ∉ O, P.w x = 0) :
    ∃ f, A.Smooth f ∧ (∀ x, 0 ≤ f x) ∧ (∀ x ∉ O, f x = 0) ∧
      ∀ x ∈ ⋃ P ∈ F, P.core, 2 ≤ f x := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨fun _ ↦ 0, Smooth.const _, fun _ ↦ le_rfl, fun _ _ ↦ rfl, by simp⟩
  | @insert P F _ _ ih =>
    obtain ⟨f, hf, hn, h0, h2⟩ := ih fun Q hQ ↦ h Q (mem_insert_of_mem _ hQ)
    have hp := h P (mem_insert _ _)
    refine ⟨_, hf.add (P.hw.scale 2), fun x ↦ add_nonneg (hn x)
      (mul_nonneg zero_le_two (P.nonneg x)), ?_, ?_⟩
    · intro x hx
      simp only [h0 x hx, hp x hx, mul_zero, zero_add]
    intro x hx
    rw [biUnion_insert] at hx
    rcases hx with hx | hx
    · rw [(P.germs x hx).self_of_nhds.2.2, mul_one]
      exact le_add_of_nonneg_left (hn x)
    · exact (h2 x hx).trans (le_add_of_nonneg_right (mul_nonneg zero_le_two (P.nonneg x)))

/-- Separate a compact part of the atlas domain from the complement of an open set. -/
theorem separator [T2Space X] {K O : Set X} (hk : IsCompact K)
    (ha : K ⊆ A.domain) (ho : IsOpen O) (h : K ⊆ O) :
    ∃ f, A.Smooth f ∧ (∀ x ∉ O, f x = 0) ∧ ∀ x ∈ K, 2 ≤ f x := by
  obtain ⟨F, hf, h0, hc⟩ := patches hk ha ho h
  obtain ⟨f, hs, _, h0', h2⟩ := sum_bumps hf h0
  exact ⟨f, hs, h0', fun x hx ↦ h2 x (hc hx)⟩

end Atlas

end TopologyByExample.FixedPointIndex.Surface
