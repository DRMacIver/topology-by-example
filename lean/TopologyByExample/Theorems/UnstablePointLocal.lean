/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePoint
import Mathlib.Topology.Algebra.Algebra
import Mathlib.Topology.Separation.Regular

/-!
# Locality of homotopical instability

Small pushes and instantaneous pushes are each invariant under a
homeomorphism between neighbourhoods of the distinguished points. The
proof uses deformations which move points only within a prescribed
neighbourhood and avoid the distinguished point at the specified times.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.UnstablePoint

section Topological

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {T : Set I}

/-- In every neighbourhood of the point there is a deformation supported
within it, preserving it and missing the point at all times in `T`. -/
def SupportedPush (a : X) (T : Set I) : Prop :=
  ∀ U ∈ 𝓝 a, ∃ H : X × I → X, Continuous H ∧ (∀ x, H (x, 0) = x) ∧
    (∀ x t, H (x, t) = x ∨ x ∈ U ∧ H (x, t) ∈ U) ∧ ∀ x, ∀ t ∈ T, H (x, t) ≠ a

/-- Conjugating a supported deformation transports the times of avoidance. -/
theorem SupportedPush.map (h : SupportedPush a T) (e : X ≃ₜ Y) : SupportedPush (e a) T := by
  intro U hu
  obtain ⟨H, hH, hz, hs, hm⟩ := h _ (e.continuous.continuousAt hu)
  refine ⟨fun p ↦ e (H (e.symm p.1, p.2)), e.continuous.comp
    (hH.comp ((e.symm.continuous.comp continuous_fst).prodMk continuous_snd)),
    fun y ↦ ?_, fun y t ↦ ?_, fun y t ht ↦ e.injective.ne (hm _ _ ht)⟩
  · simp only [hz, e.apply_symm_apply]
  · rcases hs (e.symm y) t with he | ⟨hy, ht⟩
    · exact Or.inl ((congrArg e he).trans (e.apply_symm_apply y))
    · exact Or.inr ⟨by simpa only [Set.mem_preimage, e.apply_symm_apply] using hy, ht⟩

/-- Restrict a supported deformation to a neighbourhood subspace. -/
theorem SupportedPush.subtype (h : SupportedPush a T) {V : Set X} (hv : V ∈ 𝓝 a) :
    SupportedPush (⟨a, mem_of_mem_nhds hv⟩ : V) T := by
  intro U hu
  obtain ⟨W, hw, hs⟩ := (mem_nhds_subtype _ _ _).mp hu
  obtain ⟨H, hH, hz, hi, hm⟩ := h _ (Filter.inter_mem hv hw)
  have hv' (p : V × I) : H (p.1, p.2) ∈ V := by
    rcases hi p.1 p.2 with he | hr
    · rw [he]
      exact p.1.property
    exact hr.2.1
  refine ⟨fun p ↦ ⟨H (p.1, p.2), hv' p⟩, (hH.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)).subtype_mk _,
    fun _ ↦ Subtype.ext (hz _), fun x t ↦ ?_, fun x t ht he ↦
      hm _ _ ht (congrArg Subtype.val he)⟩
  rcases hi x t with he | hr
  · exact Or.inl (Subtype.ext he)
  exact Or.inr ⟨hs hr.1.2, hs hr.2.2⟩

/-- A deformation supported in a closed neighbourhood inside the subspace
extends continuously by the identity. -/
theorem SupportedPush.of_subtype [RegularSpace X] {V : Set X} (hv : V ∈ 𝓝 a)
    (h : SupportedPush (⟨a, mem_of_mem_nhds hv⟩ : V) T) : SupportedPush a T := by
  classical
  intro U hu
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem (interior_mem_nhds.mpr hv) hu)
  obtain ⟨H, hH, hz, hi, hm⟩ := h _ (continuous_subtypeVal.continuousAt hk)
  let G (p : X × I) := if h : p.1 ∈ V then (H (⟨p.1, h⟩, p.2)).val else p.1
  have he (x : X) (hx : x ∈ V) (t : I) : G (x, t) = (H (⟨x, hx⟩, t)).val :=
    dite_eq_left hx
  have hout (x : X) (hx : x ∉ K) (t : I) : G (x, t) = x := by
    by_cases hvx : x ∈ V
    · rw [he _ hvx, (hi ⟨x, hvx⟩ t).resolve_right fun hr ↦ hx hr.1]
    exact dite_eq_right hvx
  have hg : ContinuousOn G (Prod.fst ⁻¹' V) := by
    rw [continuousOn_iff_continuous_domRestrict]
    let r : ↥(Prod.fst ⁻¹' V : Set (X × I)) → V × I :=
      fun p ↦ (⟨p.val.1, p.property⟩, p.val.2)
    have hr : Continuous r :=
      ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
        (continuous_snd.comp continuous_subtypeVal)
    exact (continuous_subtypeVal.comp (hH.comp hr)).congr
      (fun p ↦ (he _ p.property p.val.2).symm)
  refine ⟨G, continuous_iff_continuousAt.mpr ?_, fun x ↦ ?_, fun x t ↦ ?_,
    fun x t ht ↦ ?_⟩
  · intro p
    by_cases hp : p.1 ∈ K
    · exact hg.continuousAt (continuous_fst.continuousAt
        (mem_interior_iff_mem_nhds.mp (hs hp).1))
    apply continuous_fst.continuousAt.congr_of_eventuallyEq
    filter_upwards [continuous_fst.continuousAt (hc.isOpen_compl.mem_nhds hp)] with q hq
    exact hout _ hq _
  · by_cases hx : x ∈ V
    · rw [he _ hx, hz]
    exact dite_eq_right hx
  · by_cases hx : x ∈ V
    · rw [he _ hx]
      rcases hi ⟨x, hx⟩ t with heq | hp
      · exact Or.inl (congrArg Subtype.val heq)
      exact Or.inr ⟨(hs hp.1).2, (hs hp.2).2⟩
    exact Or.inl (dite_eq_right hx)
  · by_cases hx : x ∈ V
    · rw [he _ hx]
      exact fun hh ↦ hm _ _ ht (Subtype.ext hh)
    rw [show G (x, t) = x from dite_eq_right hx]
    exact fun heq ↦ hx (heq.symm ▸ mem_of_mem_nhds hv)

/-- Supported deformations at matching points correspond under a homeomorphism
of neighbourhood subspaces. -/
theorem supportedPush_iff_of_local_homeomorph [RegularSpace X] [RegularSpace Y]
    {b : Y} {U : Set X} {V : Set Y} (hu : U ∈ 𝓝 a) (hv : V ∈ 𝓝 b) (e : U ≃ₜ V)
    (he : (e ⟨a, mem_of_mem_nhds hu⟩).val = b) : SupportedPush a T ↔ SupportedPush b T := by
  have he' : e ⟨a, mem_of_mem_nhds hu⟩ = ⟨b, mem_of_mem_nhds hv⟩ := Subtype.ext he
  constructor
  · intro h
    apply SupportedPush.of_subtype hv
    rw [← he']
    exact (h.subtype hu).map e
  · intro h
    apply SupportedPush.of_subtype hu
    rw [← e.symm_apply_eq.mpr he'.symm]
    exact (h.subtype hv).map e.symm

end Topological

section Metric

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y] {a : X}

/-- Arbitrarily small pushes amount to supported deformations avoiding
the point at time one. -/
theorem smallPushes_iff_supported : SmallPushes a ↔ SupportedPush a {1} := by
  constructor
  · intro h U hu
    obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hu
    obtain ⟨H, hH, hz, hd, hm, hf⟩ :=
      h.localize isOpen_ball (mem_ball_self (half_pos hr)) (half_pos hr)
    refine ⟨H, hH, hz, fun x t ↦ ?_, fun x _ ht ↦ (mem_singleton_iff.mp ht).symm ▸ hm x⟩
    by_cases hx : x ∈ ball a (r / 2)
    · refine Or.inr ⟨hs (ball_subset_ball (half_lt_self hr).le hx), hs (mem_ball.mpr ?_)⟩
      apply (dist_triangle_left _ _ x).trans_lt
      exact (add_lt_add (hd x t) (mem_ball.mp hx)).trans_eq (add_halves r)
    exact Or.inl (hf x hx t)
  · intro h ε hε
    obtain ⟨H, hH, hz, hs, hm⟩ := h _ (ball_mem_nhds a (half_pos hε))
    refine ⟨H, hH, hz, fun x t ↦ ?_, fun x ↦ hm x 1 rfl⟩
    rcases hs x t with he | ⟨hx, ht⟩
    · rwa [he, dist_self]
    exact (dist_triangle_right _ _ a).trans_lt
      ((add_lt_add (mem_ball.mp hx) (mem_ball.mp ht)).trans_eq (add_halves ε))

/-- An instantaneous deformation can be supported in an arbitrary neighbourhood
without losing any positive time of avoidance. -/
theorem instantPush_iff_supported : InstantPush a ↔ SupportedPush a (Ioi 0) := by
  constructor
  · rintro ⟨H, hH, hz, hm⟩ U hu
    have hn : H ⁻¹' U ∈ 𝓝 (a, (0 : I)) :=
      hH.continuousAt (show U ∈ 𝓝 (H (a, 0)) by rwa [hz])
    obtain ⟨V, W, ho, ha, hw, h₀, hs⟩ := mem_nhds_prod_iff'.mp hn
    obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp (hw.mem_nhds h₀)
    let s : I := ⟨min 1 (r / 2), le_min zero_le_one (half_pos hr).le, min_le_left _ _⟩
    have hpos : 0 < (s : ℝ) := lt_min zero_lt_one (half_pos hr)
    obtain ⟨u, hu', hu₁, hu₀⟩ := timeCutoff isClosed_singleton ho (singleton_subset_iff.mpr ha)
    refine ⟨fun p ↦ H (p.1, s * (u p.1 * p.2)), hH.comp (continuous_fst.prodMk
      (continuous_const.mul ((hu'.comp continuous_fst).mul continuous_snd))),
      fun x ↦ ?_, fun x t ↦ ?_, fun x t ht ↦ ?_⟩
    · simp only [mul_zero, hz]
    · by_cases hx : x ∈ V
      · have hx' : H (x, 0) ∈ U := @hs (x, 0) ⟨hx, h₀⟩
        rw [hz] at hx'
        refine Or.inr ⟨hx', @hs (x, s * (u x * t)) ⟨hx, hb ?_⟩⟩
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
          abs_of_nonneg (s * (u x * t)).property.1]
        have hle : (↑(s * (u x * t)) : ℝ) ≤ ↑s := unitInterval.mul_le_left
        exact hle.trans_lt ((min_le_right 1 (r / 2)).trans_lt (half_lt_self hr))
      left
      simp only [hu₀ x hx, zero_mul, mul_zero, hz]
    · by_cases hxt : s * (u x * t) = 0
      · simp only [hxt, hz]
        rintro rfl
        rw [hu₁ x rfl, one_mul] at hxt
        exact (mul_pos hpos (unitInterval.coe_pos.mpr ht)).ne' (congrArg Subtype.val hxt)
      exact hm x _ (unitInterval.pos_iff_ne_zero.mpr hxt)
  · intro h
    obtain ⟨H, hH, hz, -, hm⟩ := h univ Filter.univ_mem
    exact ⟨H, hH, hz, fun x t ht ↦ hm x t (unitInterval.coe_pos.mp ht)⟩

/-- Small pushes can be tested on any neighbourhood subspace. -/
theorem smallPushes_iff_subtype {U : Set X} (hu : U ∈ 𝓝 a) :
    SmallPushes a ↔ SmallPushes (⟨a, mem_of_mem_nhds hu⟩ : U) := by
  rw [smallPushes_iff_supported, smallPushes_iff_supported]
  exact ⟨fun h ↦ h.subtype hu, SupportedPush.of_subtype hu⟩

/-- Instantaneous avoidance can be tested on any neighbourhood subspace. -/
theorem instantPush_iff_subtype {U : Set X} (hu : U ∈ 𝓝 a) :
    InstantPush a ↔ InstantPush (⟨a, mem_of_mem_nhds hu⟩ : U) := by
  rw [instantPush_iff_supported, instantPush_iff_supported]
  exact ⟨fun h ↦ h.subtype hu, SupportedPush.of_subtype hu⟩

/-- Homotopical instability depends only on the pointed neighbourhood type. -/
theorem smallPushes_iff_of_local_homeomorph {b : Y} {U : Set X} {V : Set Y}
    (hu : U ∈ 𝓝 a) (hv : V ∈ 𝓝 b) (e : U ≃ₜ V)
    (he : (e ⟨a, mem_of_mem_nhds hu⟩).val = b) : SmallPushes a ↔ SmallPushes b := by
  rw [smallPushes_iff_supported, smallPushes_iff_supported]
  exact supportedPush_iff_of_local_homeomorph hu hv e he

/-- Instantaneous avoidance depends only on the pointed neighbourhood type. -/
theorem instantPush_iff_of_local_homeomorph {b : Y} {U : Set X} {V : Set Y}
    (hu : U ∈ 𝓝 a) (hv : V ∈ 𝓝 b) (e : U ≃ₜ V)
    (he : (e ⟨a, mem_of_mem_nhds hu⟩).val = b) : InstantPush a ↔ InstantPush b := by
  rw [instantPush_iff_supported, instantPush_iff_supported]
  exact supportedPush_iff_of_local_homeomorph hu hv e he

end Metric

end TopologyByExample.UnstablePoint
