/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Extension

/-!
# A binary operation from a transitive norm

Take the limiting norm of a fixed vector plus a scalar multiple of a
weakly null unit vector. Weak-ball extensions supply the limit, and
transitivity makes the choice of fixed vector immaterial at fixed norm.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Data for computing limits of norms along weakly null nets. -/
structure Geometry (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] where
  infinite : ¬ FiniteDimensional ℝ E
  transitive : SphereTransitive E
  extendsNorm : NormExtends E
  /-- Reference vector for the limiting norm. -/
  unit : E
  norm_unit : ‖unit‖ = 1

namespace Geometry

variable (G : Geometry E) {ι : Type*} {l : Filter ι} {u : ι → E}

/-- The asymptotic sum of two lengths, extended to signed arguments. -/
def combine (a b : ℝ) : ℝ :=
  (G.extendsNorm (a • G.unit) b).choose ⟨0, by simp⟩

include G in
theorem net : ∃ f : Finset (StrongDual ℝ E) → E,
    (∀ i, ‖f i‖ = 1) ∧ WeakTendsto f atTop 0 :=
  exists_weak_unit_net G.infinite (by simp)

theorem limit (a b : ℝ) (hu : ∀ i, ‖u i‖ = 1) (hw : WeakTendsto u l 0) :
    Tendsto (fun i ↦ ‖a • G.unit + b • u i‖) l (𝓝 (G.combine a b)) := by
  obtain ⟨hc, he⟩ := (G.extendsNorm (a • G.unit) b).choose_spec
  exact (tendsto_extension hc (w := ⟨0, by simp⟩) (u := fun i ↦ ⟨_, (hu i).le⟩) hw).congr
    (fun i ↦ he ⟨_, hu i⟩)

theorem limit_at (x : E) (b : ℝ) (hu : ∀ i, ‖u i‖ = 1) (hw : WeakTendsto u l 0) :
    Tendsto (fun i ↦ ‖x + b • u i‖) l (𝓝 (G.combine ‖x‖ b)) := by
  have he : ‖x‖ = ‖‖x‖ • G.unit‖ := by
    rw [norm_smul, Real.norm_of_nonneg (norm_nonneg _), G.norm_unit, mul_one]
  obtain ⟨g, hg⟩ := G.transitive.move he
  have hw' : WeakTendsto (fun i ↦ g (u i)) l 0 := by
    simpa only [map_zero] using! hw.map g.toContinuousLinearEquiv.toContinuousLinearMap
  apply (G.limit ‖x‖ b (fun i ↦ (g.norm_map _).trans (hu i)) hw').congr
  intro i
  rw [← hg, ← map_smul, ← map_add, g.norm_map]

theorem zero_right {a : ℝ} (ha : 0 ≤ a) : G.combine a 0 = a := by
  obtain ⟨u, hu, hw⟩ := G.net
  have hl := G.limit a 0 hu hw
  simp only [zero_smul, add_zero, norm_smul, G.norm_unit, mul_one, Real.norm_of_nonneg ha] at hl
  exact tendsto_nhds_unique hl tendsto_const_nhds

theorem zero_left {b : ℝ} (hb : 0 ≤ b) : G.combine 0 b = b := by
  obtain ⟨u, hu, hw⟩ := G.net
  have hl := G.limit 0 b hu hw
  simp only [zero_smul, zero_add, norm_smul, hu, mul_one, Real.norm_of_nonneg hb] at hl
  exact tendsto_nhds_unique hl tendsto_const_nhds

end Geometry

end TopologyByExample.Banach.Rotation
