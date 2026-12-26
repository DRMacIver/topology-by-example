/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Concentration

/-!
# Compact actions of strong isometry groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

open scoped Strong

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {X Y : Type*} [TopologicalSpace X] [CompactSpace X] [MetricSpace Y]

/-- Identity neighborhoods for the strong topology are detected by a finite
list of small displacements. -/
theorem small_on_finite {U : Set (E ≃ₗᵢ[ℝ] E)} (hU : U ∈ 𝓝 (1 : E ≃ₗᵢ[ℝ] E)) :
    ∃ F : Finset E, ∃ δ : ℝ, 0 < δ ∧
      ∀ g : E ≃ₗᵢ[ℝ] E, (∀ x ∈ F, dist (g x) x < δ) → g ∈ U := by
  classical
  rw [Strong.evaluation_embedding.isInducing.nhds_eq_comap, Filter.mem_comap] at hU
  obtain ⟨B, hB, hBU⟩ := hU
  rw [nhds_pi, Filter.mem_pi'] at hB
  obtain ⟨F, W, hw, hwB⟩ := hB
  choose d hd hsub using fun x ↦ Metric.mem_nhds_iff.mp (hw x)
  obtain ⟨z, -, hz⟩ := (insert 0 F).exists_min_image d (Finset.insert_nonempty _ _)
  refine ⟨F, d z, hd z, fun g hg ↦ hBU (hwB ?_)⟩
  exact fun x hx ↦ hsub x ((hg x hx).trans_le (hz x (Finset.mem_insert_of_mem hx)))

/-- Compactness turns a continuous action into left uniformly continuous
observations on inverse orbits. -/
theorem strongUniform_orbit (a : (E ≃ₗᵢ[ℝ] E) → X → X)
    (ha : Continuous (uncurry a)) (h₁ : ∀ x, a 1 x = x)
    (hm : ∀ g h x, a (g * h) x = a g (a h x)) {φ : X → Y} (hφ : Continuous φ) (y : X) :
    StrongUniform fun g ↦ φ (a g⁻¹ y) := by
  intro ε hε
  let U : Set ((E ≃ₗᵢ[ℝ] E) × X) := {p | dist (φ (a p.1 p.2)) (φ p.2) < ε}
  have ho : IsOpen U := isOpen_lt ((hφ.comp ha).dist (hφ.comp continuous_snd)) continuous_const
  have h : {1} ×ˢ (univ : Set X) ⊆ U := by
    rintro ⟨g, x⟩ ⟨rfl : g = 1, -⟩
    change dist (φ (a 1 x)) (φ x) < ε
    rwa [h₁, dist_self]
  obtain ⟨B, C, hb, -, hb₁, hc, hbc⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ ho h
  obtain ⟨F, δ, hδ, hd⟩ := small_on_finite (hb.mem_nhds (hb₁ rfl))
  refine ⟨F, δ, hδ, fun u v huv ↦ ?_⟩
  have hg : u⁻¹ * v ∈ B := by
    apply hd
    intro x hx
    change dist (u.symm (v x)) x < δ
    rw [← u.isometry.dist_eq, u.apply_symm_apply, dist_comm]
    exact huv x hx
  have he : dist (φ (a (u⁻¹ * v) (a v⁻¹ y))) (φ (a v⁻¹ y)) < ε :=
    hbc (a := (_, _)) ⟨hg, hc (mem_univ _)⟩
  rwa [← hm, mul_inv_cancel_right] at he

end TopologyByExample.Banach.Oscillation
