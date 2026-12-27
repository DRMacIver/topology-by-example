/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Distortion

/-!
# Distortion of isolated sphere orbits

The left completion cannot introduce new points into a uniformly
discrete orbit. Coloring the antipodal pairs then gives a uniform
oscillation gap on every right ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {x : E} {δ : ℝ}

/-- A single isolation radius works at every point of an isometric orbit. -/
theorem separated_orbit (hx : ∀ g : E ≃ₗᵢ[ℝ] E, dist (g x) x < δ → g x = x)
    (g h : E ≃ₗᵢ[ℝ] E) (he : dist (g x) (h x) < δ) : g x = h x := by
  apply h.symm.injective
  rw [h.symm_apply_apply]
  apply hx (h.symm * g)
  change dist (h.symm (g x)) x < δ
  rwa [← h.isometry.dist_eq, h.apply_symm_apply]

theorem InLeftCompletion.eval_of_isolated {T : E →ₗᵢ[ℝ] E}
    (hT : InLeftCompletion T) (hδ : 0 < δ)
    (hx : ∀ g : E ≃ₗᵢ[ℝ] E, dist (g x) x < δ → g x = x) :
    ∃ g : E ≃ₗᵢ[ℝ] E, g x = T x := by
  obtain ⟨g, hg⟩ := hT {x} _ (half_pos hδ)
  have hg' := hg x (Finset.mem_singleton_self _)
  refine ⟨g, ?_⟩
  by_contra h
  have hd := dist_pos.mpr h
  obtain ⟨u, hu⟩ := hT {x} _ hd
  have hu' := hu x (Finset.mem_singleton_self _)
  have he : dist (u x) (g x) < δ :=
    (dist_triangle_right _ _ (T x)).trans_lt (by linarith)
  exact hu'.ne (congrArg (dist · (T x)) (separated_orbit hx _ _ he))

/-- Every isolated nonzero orbit has distortion. -/
theorem orbitDistortion_of_isolated (hne : x ≠ 0) (hδ : 0 < δ)
    (hx : ∀ g : E ≃ₗᵢ[ℝ] E, dist (g x) x < δ → g x = x) : OrbitDistortion x := by
  classical
  let c (y : E) : ℝ := if embeddingToCardinal y < embeddingToCardinal (-y) then 1 else 0
  refine ⟨fun T ↦ c (T x), ⟨⟨1, fun T _ ↦ ?_⟩, ?_, fun _ _ h ↦ congrArg c h⟩,
    1, zero_lt_one, fun J hJ ↦ ?_⟩
  · change |c (T x)| ≤ 1
    unfold c
    split <;> norm_num
  · intro ε hε
    refine ⟨{x}, δ, hδ, fun T U hT hU h ↦ ?_⟩
    obtain ⟨g, hg⟩ := hT.eval_of_isolated hδ hx
    obtain ⟨u, hu⟩ := hU.eval_of_isolated hδ hx
    have hd := h x (Finset.mem_singleton_self _)
    rw [← hg, ← hu] at hd
    change |c (T x) - c (U x)| < ε
    rwa [← hg, ← hu, separated_orbit hx _ _ hd, sub_self, abs_zero]
  obtain ⟨T, hT⟩ := hJ.1
  let a : E ≃ₗᵢ[ℝ] E := .neg ℝ
  refine ⟨T, hT, _, hJ.2.2 T hT _ (inLeftCompletion_equiv a), ?_⟩
  change 1 ≤ |c (T x) - c (T (-x))|
  have hn : embeddingToCardinal (T x) ≠ embeddingToCardinal (-(T x)) := by
    intro he
    have hy := embeddingToCardinal.injective he
    apply hne
    apply T.injective
    rw [map_zero]
    apply (smul_eq_zero.mp (show (2 : ℝ) • T x = 0 by
      rw [two_smul, ← sub_neg_eq_add, sub_eq_zero]; exact hy)).resolve_left
    norm_num
  rw [map_neg]
  unfold c
  rw [neg_neg]
  rcases hn.lt_or_gt with h | h
  · norm_num [h, h.not_gt]
  · norm_num [h, h.not_gt]

end TopologyByExample.Banach.Oscillation
