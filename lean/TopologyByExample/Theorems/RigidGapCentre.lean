/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidMetricBouquet
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Compact neighbourhoods in an infinite metric bouquet

A finite net in a bouquet has a coordinate at which all its points agree.
If every arm is a copy of the same nondegenerate connected compact metric
space, this prevents the centre from having a compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Metric
open scoped UniformConvergence

namespace TopologyByExample.MetricBouquet

variable {ι K : Type*} (p : ι → K) [MetricSpace K] [CompactSpace K]

private theorem arm_le [Nonempty ι] (i : ι) (x : K) :
    dist (arm p i x) (centre p) ≤ dist x (p i) := by
  classical
  have h : LipschitzWith 1 (fun z ↦ UniformFun.ofFun (update p i z)) := by
    refine UniformFun.lipschitzWith_iff.mpr fun j ↦ ?_
    by_cases hj : j = i
    · subst j
      simp only [UniformFun.toFun_ofFun, update_self]
      exact LipschitzWith.id
    · simp only [UniformFun.toFun_ofFun, update_of_ne hj]
      exact (LipschitzWith.const _).weaken zero_le_one
  have hd := h.dist_le_mul x (p i)
  rw [update_eq_self, NNReal.coe_one, one_mul] at hd
  exact hd

variable [Nontrivial K] [PreconnectedSpace K] [Infinite ι]

/-- In a uniform bouquet of infinitely many copies of a nondegenerate connected
compact metric space, the centre has no compact neighbourhood. -/
theorem not_compact_nhds {C : Set (Space p)} (hc : IsCompact C) : C ∉ 𝓝 (centre p) := by
  classical
  intro hm
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.mp hm
  obtain ⟨x, y, hxy⟩ := exists_pair_ne K
  obtain ⟨δ, hd, hd'⟩ := exists_between (lt_min hε (half_pos (dist_pos.mpr hxy)))
  obtain ⟨S, _, hs, hS⟩ := hc.finite_cover_balls hd
  choose k hk using fun f : Space p ↦ f.property
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset (hs.image k).toFinset
  have hfar : ∃ z, δ ≤ dist z (p i) := by
    by_contra! h
    have h1 := (lt_min_iff.mp hd').2
    have h2 := dist_triangle x (p i) y
    rw [dist_comm (p i) y] at h2
    linarith [h x, h y]
  obtain ⟨z, hz⟩ := hfar
  obtain ⟨w, hw⟩ := intermediate_value_univ (p i) z
    (continuous_id.dist (continuous_const (y := p i))) (show δ ∈ Icc (dist (p i) (p i))
      (dist z (p i)) by simpa using And.intro hd.le hz)
  change dist w (p i) = δ at hw
  have hin : arm p i w ∈ C := hb (mem_ball.mpr ((arm_le p _ _).trans_lt
    (hw.trans_lt (lt_min_iff.mp hd').1)))
  obtain ⟨f, hf, hdist⟩ := mem_iUnion₂.mp (hS hin)
  have hik : i ≠ k f := fun he ↦ hi ((hs.image k).mem_toFinset.mpr ⟨f, hf, he.symm⟩)
  have hbound := (UniformFun.lipschitzWith_eval i).dist_le_mul (arm p i w).val f.val
  rw [NNReal.coe_one, one_mul, hk f _ hik] at hbound
  have hv : UniformFun.toFun (arm p i w).val i = w := update_self _ _ _
  rw [hv, hw] at hbound
  exact (not_lt.mpr hbound) (mem_ball.mp hdist)

/-- Each punctured arm is locally compact, so homeomorphisms fix the centre. -/
theorem fixes_centre_of_infinite (h : Space p ≃ₜ Space p) : h (centre p) = centre p := by
  by_contra he
  obtain ⟨⟨i, x⟩, hx⟩ := (show h (centre p) ∈ range (incl p) by
    rw [range_incl]; exact he)
  have : LocallyCompactSpace (↥({p i}ᶜ : Set K)) := isOpen_compl_singleton.locallyCompactSpace
  obtain ⟨C, hc, hm⟩ := exists_compact_mem_nhds x
  let g := h.symm ∘ incl p ∘ Sigma.mk i
  have hgo : IsOpenMap g :=
    h.symm.isOpenMap.comp ((embedding p).isOpenMap.comp isOpenMap_sigmaMk)
  have hgc : Continuous g :=
    h.symm.continuous.comp ((embedding p).continuous.comp continuous_sigmaMk)
  have hg : g x = centre p := h.symm_apply_eq.mpr hx
  exact not_compact_nhds p (hc.image hgc) (hg ▸ hgo.image_mem_nhds hm)

end TopologyByExample.MetricBouquet
