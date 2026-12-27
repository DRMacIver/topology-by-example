/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Training

/-!
# Coupling operator tests to target neighborhoods

Only finitely many orbit vectors have images of norm at least one
half. On this finite set, joint continuity suffices to absorb a
small displacement in the target group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup

universe u v w z

open TopologyByExample.Banach.Unitary

variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable {G : Type*} [Group G] [MetricSpace G]
variable {n k : ℕ} {π : Γ →* E ≃ₗᵢ[ℂ] E} {v : E} {τ : Γ →* G}

variable [IsTopologicalGroup G]

/-- An open neighborhood allowing given displacements for a finite
family of target points, simultaneously in both directions. -/
theorem targets {F : Set Γ} (hf : F.Finite) (τ : Γ →* G) (k : ℕ) :
    ∃ U : Set G, IsOpen U ∧ 1 ∈ U ∧ (F = ∅ → U = univ) ∧
      ∀ b : G, b ∈ U ∨ b⁻¹ ∈ U → ∀ w ∈ F, dist (b * τ w) (τ w) < 1 - factor k := by
  let W := fun w : Γ ↦ {b : G | dist (b * τ w) (τ w) < 1 - factor k}
  refine ⟨⋂ w ∈ F, W w ∩ Inv.inv ⁻¹' W w, hf.isOpen_biInter ?_, ?_, ?_, ?_⟩
  · intro w _
    have h : IsOpen (W w) :=
      isOpen_lt ((continuous_id.mul continuous_const).dist continuous_const) continuous_const
    exact h.inter (h.preimage continuous_inv)
  · simp [W, sub_pos.mpr (factor_lt k)]
  · intro h
    simp [h]
  intro b hb w hw
  rcases hb with hb | hb
  · exact (mem_iInter₂.mp hb w hw).1
  · have h : (b⁻¹)⁻¹ ∈ W w := (mem_iInter₂.mp hb w hw).2
    rwa [inv_inv] at h

/-- Each stage with a vanishing coefficient admits a test of any
earlier or current index. The initial test allows every target. -/
theorem exists_test (h : Vanishes (level n) π v) (hv : ‖v‖ = 1)
    (τ : Γ →* G) (hk : k ≤ n) : Nonempty (Test n π v τ k) := by
  obtain ⟨T, ht, he, hr⟩ := exists_ray_test h hv (train k) (train_level hk) k
  have hf := T.finite_large h self_mem_orbitSpan (show (0 : ℝ) < 1 / 2 by norm_num)
  obtain ⟨U, hu, h1, h0, hd⟩ := targets hf τ k
  refine ⟨⟨T, ht, he, U, hu, h1, ?_, ?_⟩⟩
  · rintro rfl
    apply h0
    refine eq_empty_of_forall_notMem fun w hw ↦ ?_
    have hb := ht (π w v)
    simp [factor] at hb
    have := hw.2
    norm_num [hb] at this
  intro b hb w hw
  refine ⟨w, hw, ?_⟩
  by_cases hs : 1 / 2 ≤ ‖T.op (π w v)‖
  · obtain ⟨r, ⟨h₀, h₁⟩, h₂⟩ := hr w hw
    have hr1 := h₁.trans (factor_lt k).le
    refine ⟨r, ⟨h₀, hr1⟩, by linarith, ?_⟩
    apply (mul_le_of_le_one_left dist_nonneg hr1).trans
    exact (hd b hb w ⟨hw, hs⟩).le.trans (sub_le_sub_left h₁ _)
  exact ⟨0, left_mem_Icc.mpr zero_le_one, by simpa using (not_le.mp hs).le, by simp⟩

end TopologyByExample.Banach.FreeStage
