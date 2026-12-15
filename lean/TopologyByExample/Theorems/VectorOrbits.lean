/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.PairVectors
import TopologyByExample.Theorems.CompatibleGroupSeparation
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Topology.Order.Compact

/-!
# Strong local homogeneity of real topological vector spaces

A scalar bump can be regularised in the direction of any sufficiently
small displacement. The resulting perturbation of the identity has
an inverse given by a contraction on the real line, independently of
completeness or local convexity of the ambient vector space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RealVectorTopologySpace

variable {E : Type*} [TopologicalSpace E]

section Moves

variable [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

/-- Adding a variable scalar multiple of v is a homeomorphism if the scalar has
Lipschitz constant at most one half along lines parametrised by v. -/
theorem bump (v : E) (f : E → ℝ) (hf : Continuous f)
    (hl : ∀ (x : E) (t s : ℝ), |f (x - t • v) - f (x - s • v)| ≤ |t - s| / 2) :
    ∃ h : E ≃ₜ E, ∀ x, h x = x + f x • v := by
  let T (y : E) (t : ℝ) := f (y - t • v)
  have ht (y : E) : ContractingWith (1 / 2 : NNReal) (T y) := by
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun t s ↦ ?_⟩
    rw [Real.dist_eq, Real.dist_eq]
    push_cast
    simpa only [T, div_eq_mul_inv, one_mul, mul_comm] using hl y t s
  let u (y : E) := ContractingWith.fixedPoint (T y) (ht y)
  have hu (y : E) : T y (u y) = u y := (ht y).fixedPoint_isFixedPt
  have hc : Continuous u := by
    rw [continuous_iff_continuousAt]
    intro x
    have hct : Continuous (fun y ↦ T y (u x)) :=
      hf.comp (continuous_id.sub continuous_const)
    have htend : Tendsto (fun y ↦ T y (u x)) (𝓝 x) (𝓝 (u x)) := by
      simpa only [hu] using hct.tendsto x
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    filter_upwards [Metric.tendsto_nhds.mp htend (ε / 2) (half_pos hε)] with y hy
    have h := (ht y).dist_fixedPoint_le (u x)
    change dist (u x) (u y) ≤ _ at h
    rw [dist_comm _ (u x)] at hy ⊢
    norm_num at h
    linarith
  let φ (x : E) := x + f x • v
  let ψ (y : E) := y - u y • v
  have left (x : E) : ψ (φ x) = x := by
    have he : f x = u (φ x) := (ht (φ x)).fixedPoint_unique
      (show T (φ x) (f x) = f x by simp [T, φ])
    unfold ψ
    rw [← he]
    exact add_sub_cancel_right x _
  have right (y : E) : φ (ψ y) = y := by
    change ψ y + T y (u y) • v = y
    rw [hu]
    exact sub_add_cancel _ _
  exact ⟨⟨⟨φ, ψ, left, right⟩, continuous_id.add (hf.smul continuous_const),
    continuous_id.sub (hc.smul continuous_const)⟩, fun _ ↦ rfl⟩

/-- Regularise a scalar function in one direction, preserving its peaks and vanishing
wherever the corresponding segment misses its support. -/
theorem regularize (v : E) (g : E → ℝ) (hg : Continuous g)
    (hr : ∀ x, g x ∈ Icc (0 : ℝ) 1) :
    ∃ f : E → ℝ, Continuous f ∧
      (∀ (x : E) (t s : ℝ), |f (x - t • v) - f (x - s • v)| ≤ |t - s| / 2) ∧
      (∀ x, g x = 1 → f x = 1) ∧
      ∀ x, (∀ t ∈ Icc (-2 : ℝ) 2, g (x + t • v) = 0) → f x = 0 := by
  let K := Icc (-2 : ℝ) 2
  have hk : IsCompact K := isCompact_Icc
  have hzero : (0 : ℝ) ∈ K := by norm_num [K]
  let F (x : E) (t : ℝ) := g (x + t • v) - |t| / 2
  let f (x : E) := sSup (F x '' K)
  have hc : Continuous (Function.uncurry F) := by
    exact (hg.comp (continuous_fst.add (continuous_snd.smul continuous_const))).sub
      (continuous_snd.abs.div_const _)
  have max_at (x : E) : ∃ t ∈ K, f x = F x t ∧ ∀ s ∈ K, F x s ≤ F x t :=
    hk.exists_sSup_image_eq_and_ge ⟨0, hzero⟩
      (show Continuous (F x) from hc.comp (Continuous.prodMk_right x)).continuousOn
  have lb (x : E) : g x ≤ f x := by
    obtain ⟨t, _, he, hm⟩ := max_at x
    rw [he]
    simpa [F] using hm 0 hzero
  have le (x : E) (t : ℝ) : F x t ≤ f x := by
    by_cases h : t ∈ K
    · obtain ⟨s, _, he, hm⟩ := max_at x
      rw [he]
      exact hm t h
    have ha : 2 < |t| := lt_of_not_ge fun h' ↦ h (abs_le.mp h')
    unfold F
    linarith [(hr x).1, lb x, (hr (x + t • v)).2]
  have shift (x : E) (t s : ℝ) : f (x - t • v) - f (x - s • v) ≤ |t - s| / 2 := by
    obtain ⟨r, _, he, _⟩ := max_at (x - t • v)
    rw [he]
    have h := le (x - s • v) (r - (t - s))
    have ha : |r - (t - s)| ≤ |r| + |t - s| := by
      simpa only [sub_zero, zero_sub, abs_neg] using abs_sub_le r 0 (t - s)
    have he' : x - s • v + (r - (t - s)) • v = x - t • v + r • v := by
      rw [sub_smul, sub_smul]
      abel
    unfold F at h ⊢
    rw [he'] at h
    linarith
  refine ⟨f, hk.continuous_sSup hc, fun x t s ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · exact abs_sub_le_iff.mpr ⟨shift x t s, by rw [abs_sub_comm t]; exact shift x s t⟩
  · obtain ⟨t, _, he, _⟩ := max_at x
    apply le_antisymm _ (hx ▸ lb x)
    rw [he]
    exact (sub_le_self _ (div_nonneg (abs_nonneg t) zero_le_two)).trans (hr _).2
  · obtain ⟨t, ht, he, _⟩ := max_at x
    apply le_antisymm _ ((hr x).1.trans (lb x))
    rw [he]
    exact (sub_le_self _ (div_nonneg (abs_nonneg t) zero_le_two)).trans_eq (hx t ht)

private theorem moves [CompletelyRegularSpace E] {U : Set E} (hu : IsOpen U) (a : E) (ha : a ∈ U) :
    ∀ᶠ b in 𝓝 a, ∃ h : E ≃ₜ E, h a = b ∧ ∀ x ∉ U, h x = x := by
  have ho : IsOpen ((fun p : E × E ↦ p.1 - p.2) ⁻¹' U) :=
    hu.preimage (continuous_fst.sub continuous_snd)
  obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp
    (ho.mem_nhds (x := (a, 0)) (by simpa using ha))
  obtain ⟨g, hg, hga, hgz⟩ := CompletelyRegularSpace.completely_regular_isOpen a (interior V)
    isOpen_interior (mem_interior_iff_mem_nhds.mpr hv)
  let f : E → ℝ := fun x ↦ 1 - (g x).val
  have hf : Continuous f := continuous_const.sub (continuous_subtypeVal.comp hg)
  have hfr (x) : f x ∈ Icc (0 : ℝ) 1 :=
    ⟨sub_nonneg.mpr (g x).property.2, sub_le_self _ (g x).property.1⟩
  have hfa : f a = 1 := by simp [f, hga]
  have hsmo : IsOpen ((fun q : ℝ × E ↦ q.1 • q.2) ⁻¹' interior W) :=
    isOpen_interior.preimage (continuous_fst.smul continuous_snd)
  obtain ⟨I, D, _, hd, hi, hd0, hid⟩ := generalized_tube_lemma
    (isCompact_Icc (a := (-2 : ℝ)) (b := 2)) (isCompact_singleton (x := (0 : E))) hsmo (by
      rintro ⟨t, y⟩ ⟨_, e⟩
      change y = 0 at e
      subst y
      change t • (0 : E) ∈ interior W
      rw [smul_zero]
      exact mem_interior_iff_mem_nhds.mpr hw)
  have near : (fun b : E ↦ b - a) ⁻¹' D ∈ 𝓝 a :=
    (hd.preimage (continuous_id.sub continuous_const)).mem_nhds
      (by simpa using hd0 (mem_singleton (0 : E)))
  filter_upwards [near] with b hb
  let v := b - a
  obtain ⟨F, hF, hl, h1, h0⟩ := regularize v f hf hfr
  obtain ⟨e, he⟩ := bump v F hF hl
  refine ⟨e, by rw [he, h1 _ hfa, one_smul]; simp [v], fun x hx ↦ ?_⟩
  have hz : F x = 0 := by
    apply h0
    intro t ht
    have hn : x + t • v ∉ interior V := by
      intro hy
      have htv : t • v ∈ W := interior_subset (hid (a := (t, v)) ⟨hi ht, hb⟩)
      have hm : x + t • v - t • v ∈ U :=
        hs (a := (x + t • v, t • v)) ⟨interior_subset hy, htv⟩
      exact hx (by simpa using hm)
    have hgf : g (x + t • v) = 1 := hgz hn
    simp [f, hgf]
  simp [he, hz]

end Moves

/-- Every real topological vector space is strongly locally homogeneous. -/
theorem slh [h : RealVectorTopologySpace E] : StronglyLocallyHomogeneousSpace E := by
  have : AdmitsTopologicalGroupStructure E := group_of_vector
  have : CompletelyRegularSpace E := completelyRegularSpace_of_admitsGroup
  have : LocallyInjectivelyPathConnectedSpace E := locallyInjectivelyPathConnected_of_vector
  obtain ⟨g, m, ht, hs⟩ := h.out
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨U, ⟨hu, hxu, hc⟩, hsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hw.mem_nhds hx)
  refine ⟨U, hu, hxu, hsub, fun a ha b hb ↦ ?_⟩
  refine hc.2.induction₂ (fun x y ↦ ∃ h : E ≃ₜ E, h x = y ∧ ∀ z ∉ U, h z = z)
    (fun y hy ↦ (moves hu y hy).filter_mono nhdsWithin_le_nhds) ?_ ?_ ha hb
  · rintro a b c _ _ _ ⟨f, hf, hf'⟩ ⟨g, hg, hg'⟩
    exact ⟨f.trans g, by simp [hf, hg], fun z hz ↦ by simp [hf' z hz, hg' z hz]⟩
  · rintro a b _ _ ⟨f, hf, hf'⟩
    exact ⟨f.symm, f.symm_apply_eq.mpr hf.symm, fun z hz ↦ f.symm_apply_eq.mpr (hf' z hz).symm⟩

end TopologyByExample.RealVectorTopologySpace
