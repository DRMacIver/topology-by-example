/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Grid
public import TopologyByExample.Theorems.FixedPointFaceChart
import Mathlib.Tactic.FunProp
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact pieces in coordinate planes

A subset of one coordinate plane has dense complement in the
ambient space. Its compact parts admit small supported motions
avoiding an arbitrary prescribed continuous map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X : Type} [MetricSpace X] {K D : Set X} {e : Space → X}

/-- A set lying in a single coordinate plane in a three-dimensional chart. -/
def Planar (D : Set X) : Prop :=
  ∃ e : Space → X, IsOpenEmbedding e ∧ D ⊆ e '' {x | x 2 = 0}

theorem Planar.mono (h : Planar D) (hs : K ⊆ D) : Planar K := by
  obtain ⟨e, he, hd⟩ := h
  exact ⟨_, he, hs.trans hd⟩

theorem Planar.dense (h : Planar D) : Dense Dᶜ := by
  obtain ⟨e, he, hd⟩ := h
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨x, hx⟩
  by_cases hm : x ∈ D
  · obtain ⟨y, hy, rfl⟩ := hd hm
    have hc : Continuous fun t : ℝ ↦ e (y + fun _ ↦ t) := by fun_prop
    have ht : ∀ᶠ t : ℝ in 𝓝 0, e (y + fun _ ↦ t) ∈ U :=
      hc.continuousAt.eventually (hu.eventually_mem (by
        change e (y + 0) ∈ U
        rwa [add_zero]))
    obtain ⟨t, hne, ht⟩ := (dense_compl_singleton (0 : ℝ)).inter_nhds_nonempty ht
    refine ⟨_, ht, fun hn ↦ hne ?_⟩
    have hz : y 2 + t = 0 := he.injective.mem_set_image.mp (hd hn)
    rwa [show y 2 = 0 from hy, zero_add] at hz
  exact ⟨x, hx, hm⟩

theorem compact_preimage (he : IsOpenEmbedding e) (hk : IsCompact K)
    (hs : K ⊆ range e) : IsCompact (e ⁻¹' K) :=
  he.isEmbedding.isCompact_iff.mpr (by rwa [image_preimage_eq_of_subset hs])

theorem Planar.avoidable (h : Planar D) (hk : IsCompact D) : IsotopyAvoidable D := by
  obtain ⟨e, he, hd⟩ := h
  have hs := hd.trans (image_subset_range _ _)
  have hc := compact_preimage he hk hs
  obtain ⟨r, hr, hr'⟩ := hc.isBounded.subset_ball_lt 0 0
  let g : Space ≃ₜ Space := Homeomorph.smulOfNeZero r⁻¹ (inv_ne_zero hr.ne')
  have hu : g '' (e ⁻¹' D) ⊆ ball 0 1 := by
    rintro _ ⟨x, hx, rfl⟩
    apply mem_ball_zero_iff.mpr
    change ‖r⁻¹ • x‖ < 1
    rw [norm_smul, Real.norm_of_nonneg (inv_pos.mpr hr).le, inv_mul_lt_iff₀ hr, mul_one]
    exact mem_ball_zero_iff.mp (hr' hx)
  have ha : OnFaces (g '' (e ⁻¹' D)) := by
    refine ⟨{(2, 0)}, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    have hz : x 2 = 0 := he.injective.mem_set_image.mp (hd hx)
    refine ⟨(2, 0), Finset.mem_singleton_self _, ?_⟩
    change r⁻¹ * x 2 = 0
    rw [hz, mul_zero]
  have hb := avoid_onFaces_chart (he.comp g.symm.isOpenEmbedding) (hc.image g.continuous) ha hu
  simpa only [image_image, comp_apply, Homeomorph.symm_apply_apply, image_preimage_eq_of_subset hs]
    using hb

end TopologyByExample.FixedPointIndex.PlaneReturns
