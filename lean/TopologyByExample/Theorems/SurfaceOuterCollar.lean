/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceAngularLift
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Tactic.Linarith

/-!
# Outer collars of a plane circle

Every neighbourhood of the circle contains a full outer collar.
Its open part is connected as a continuous image of an interval
times a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

/-- A thin exterior annulus including its inner circle. -/
def collar (r : ℝ) := {z : ℂ | 1 ≤ ‖z‖ ∧ ‖z‖ < r}

/-- The open part of the exterior collar. -/
def outside (r : ℝ) := {z : ℂ | 1 < ‖z‖ ∧ ‖z‖ < r}

theorem outside_subset (r : ℝ) : outside r ⊆ collar r := fun _ hz ↦ ⟨hz.1.le, hz.2⟩

theorem sphere_subset_collar {r : ℝ} (hr : 1 < r) :
    sphere (0 : ℂ) 1 ⊆ collar r := by
  intro z hz
  exact ⟨(mem_sphere_zero_iff_norm.mp hz).ge, (mem_sphere_zero_iff_norm.mp hz).trans_lt hr⟩

theorem exists_collar {U : Set ℂ} (hu : IsOpen U) (hs : sphere (0 : ℂ) 1 ⊆ U) :
    ∃ r : ℝ, 1 < r ∧ collar r ⊆ U := by
  let f := fun p : ℝ × ℂ ↦ p.1 • p.2
  have hf : Continuous f := continuous_fst.smul continuous_snd
  have hn : ({1} : Set ℝ) ×ˢ sphere (0 : ℂ) 1 ⊆ f ⁻¹' U := by
    rintro ⟨t, z⟩ ⟨rfl : t = 1, hz⟩
    simpa only [mem_preimage, f, one_smul] using hs hz
  obtain ⟨T, V, ht, _, hT, hV, hm⟩ := generalized_tube_lemma isCompact_singleton
    (isCompact_sphere _ _) (hu.preimage hf) hn
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp (ht.mem_nhds (singleton_subset_iff.mp hT))
  refine ⟨1 + δ, lt_add_of_pos_right _ hδ, fun z hz ↦ ?_⟩
  have he : ‖z‖ ∈ T := by
    apply hd
    rw [Real.ball_eq_Ioo]
    exact ⟨lt_of_lt_of_le (sub_lt_self _ hδ) hz.1, hz.2⟩
  have h : f (‖z‖, ray z) ∈ U := hm ⟨he, hV (ray z).property⟩
  exact ray_smul z ▸ h

theorem preconnected_outside (r : ℝ) : IsPreconnected (outside r) := by
  let f := fun p : ℝ × ℂ ↦ p.1 • p.2
  have hf : Continuous f := continuous_fst.smul continuous_snd
  have he : outside r = f '' (Ioo 1 r ×ˢ sphere (0 : ℂ) 1) := by
    ext z
    constructor
    · intro hz
      exact ⟨(‖z‖, ray z), ⟨hz, (ray z).property⟩, ray_smul z⟩
    rintro ⟨⟨t, w⟩, ⟨ht, hw⟩, rfl⟩
    have hn : ‖f (t, w)‖ = t := by
      rw [show f (t, w) = t • w from rfl, norm_smul, mem_sphere_zero_iff_norm.mp hw, mul_one,
        Real.norm_of_nonneg (zero_le_one.trans ht.1.le)]
    exact ⟨ht.1.trans_eq hn.symm, hn.trans_lt ht.2⟩
  have hr : 1 < Module.rank ℝ ℂ := by rw [Complex.rank_real_complex]; norm_num
  rw [he]
  exact (isPreconnected_Ioo.prod (isPreconnected_sphere hr _ _)).image _ hf.continuousOn

end TopologyByExample.FixedPointIndex.Surface
