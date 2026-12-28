/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.RestlessWaves
import TopologyByExample.OpenProblems.Resolved.FoldedPaths
import Mathlib.Tactic.Linarith

/-!
# Maps of a compactified ray to a dendroid

A ray `p` in a dendroid approaches a path `F` over the unit interval along a wave `w`, in the sense
that the distance of `p t` and `F (w t)` tends to `0`. Assume that no point is taken more than
twice by `p` and `F` together. We show that `w` is not a wave with asymmetric double peaks of all
sizes.

The ray leaves the image `T` of `F` at some time. An arc from the ray to `T` meets the ray at
arbitrarily late times, and at these times the ray is close to one point of `T`. Between them the
ray makes closed excursions, which are folded. A double peak away from the exceptional point lies
inside one excursion, so its mirror image occurs in the wave as well, which is impossible.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Metric

namespace TopologyByExample.RayFoldings

open OpenProblems RestlessWaves FoldedPaths

variable {Y : Type*} [MetricSpace Y] {w : ℝ → ℝ} {p F : ℝ → Y}

/-- A ray `p` which approaches a path `F` over the unit interval along the function `w`, such that
no point is taken more than twice. -/
structure RayMap (w : ℝ → ℝ) (p F : ℝ → Y) : Prop where
  /-- The ray is continuous. -/
  continuous_ray : Continuous p
  /-- The limit path is continuous. -/
  continuous_arc : Continuous F
  /-- The ray approaches the path along `w`. -/
  near {ε : ℝ} : 0 < ε → ∃ S, ∀ t ≥ S, dist (p t) (F (w t)) < ε
  /-- The ray takes no value more than twice. -/
  ray_two {s₁ s₂ s₃ : ℝ} : 0 ≤ s₁ → 0 ≤ s₂ → 0 ≤ s₃ → p s₁ = p s₂ → p s₂ = p s₃ →
    s₁ = s₂ ∨ s₁ = s₃ ∨ s₂ = s₃
  /-- The path takes no value more than twice. -/
  arc_two {x₁ x₂ x₃ : ℝ} : x₁ ∈ Icc (0 : ℝ) 1 → x₂ ∈ Icc (0 : ℝ) 1 → x₃ ∈ Icc (0 : ℝ) 1 →
    F x₁ = F x₂ → F x₂ = F x₃ → x₁ = x₂ ∨ x₁ = x₃ ∨ x₂ = x₃
  /-- The ray takes a value of the path at most once. -/
  mixed {s s' x : ℝ} : 0 ≤ s → 0 ≤ s' → x ∈ Icc (0 : ℝ) 1 → p s = F x → p s' = F x → s = s'

private theorem separate {K A : Set Y} (hK : IsCompact K) (hA : IsCompact A)
    (h : ∀ x ∈ K, x ∉ A) : ∀ᶠ η in 𝓝[>] (0 : ℝ), ∀ x ∈ K, ∀ y ∈ A, η ≤ dist x y := by
  obtain ⟨δ, hδ, hd⟩ := (disjoint_left.mpr h).exists_thickenings hK hA.isClosed
  filter_upwards [Ioo_mem_nhdsGT hδ] with η hη x hx y hy
  refine hη.2.le.trans (le_of_not_gt fun hlt ↦ ?_)
  exact disjoint_left.mp hd (self_subset_thickening hδ K hx) (mem_thickening_iff.mpr ⟨y, hy, hlt⟩)

private theorem exists_leave (hU : IsHereditarilyUnicoherent Y) (hw : Restless w)
    (h : RayMap w p F) : ∃ s₀ ≥ 0, ∀ s ≥ s₀, p s ∉ F '' Icc 0 1 := by
  by_contra! hc
  have hT : IsCompact (F '' Icc 0 1) ∧ IsConnected (F '' Icc 0 1) :=
    ⟨isCompact_Icc.image h.continuous_arc,
      (isConnected_Icc zero_le_one).image _ h.continuous_arc.continuousOn⟩
  have hinj {s s' : ℝ} (hs : 0 ≤ s) (hs' : 0 ≤ s') (hsT : p s ∈ F '' Icc 0 1) (hss : p s = p s') :
      s = s' := by
    obtain ⟨x, hx, hxs⟩ := hsT
    exact h.mixed hs hs' hx hxs.symm (hss.symm.trans hxs.symm)
  obtain ⟨r, hr, hrT⟩ := hc 0 le_rfl
  have hall : ∀ s ≥ r, p s ∈ F '' Icc 0 1 := by
    intro s hs
    by_contra hsT
    obtain ⟨r₂, hr₂, hr₂T⟩ := hc s (hr.trans hs)
    obtain ⟨e, he, l, hl, h1, h2, h3, -, h5⟩ :=
      exists_gap (hT.1.isClosed.preimage h.continuous_ray) hrT hr₂T hs hr₂ hsT
    have h6 := closed_of_excursion hU h.continuous_ray (h2.trans h3).le hT he hl h5
    exact (h2.trans h3).ne (hinj (hr.trans h1) (by linarith [hr.le]) he h6)
  have hinjOn (s : ℝ) : InjOn p (Icc r s) := fun u hu v hv huv ↦
    hinj (hr.trans hu.1) (hr.trans hv.1) (hall u hu.1) huv
  obtain ⟨y, hy, hyr⟩ := hrT
  have hz : 0 < dist (p (r + 1)) (p r) := by
    refine dist_pos.mpr fun h1 ↦ ?_
    linarith [hinj (by linarith [hr.le]) hr (hall (r + 1) (by linarith)) h1]
  have hunif := Metric.uniformContinuousOn_iff.mp
    (isCompact_Icc.uniformContinuousOn_of_continuous (h.continuous_arc.continuousOn (s := Icc 0 1)))
  obtain ⟨δ, hδ, hδF⟩ := hunif _ hz
  let K : Set ℝ := Icc 0 1 \ ⋃ x' ∈ {x' ∈ Icc (0 : ℝ) 1 | F x' = F y}, ball x' δ
  have hK : IsCompact K := isCompact_Icc.diff (isOpen_biUnion fun _ _ ↦ isOpen_ball)
  obtain ⟨η, hη, hη0⟩ := ((separate (hK.image h.continuous_arc) (isCompact_singleton (x := F y))
    (by
      rintro _ ⟨x, hx, rfl⟩ hxy
      exact hx.2 (mem_iUnion₂.mpr ⟨x, ⟨hx.1, hxy⟩, mem_ball_self hδ⟩))).and
    self_mem_nhdsWithin).exists
  have hη0 : 0 < η := hη0
  obtain ⟨S, hS⟩ := h.near (half_pos hη0)
  obtain ⟨δ', hδ', hδF'⟩ := hunif _ (half_pos hη0)
  obtain ⟨s, hs, hsy⟩ := hw.exists_near hy hδ' (max S (r + 1))
  have hs1 := (le_max_left S (r + 1)).trans hs
  have hs2 := (le_max_right S (r + 1)).trans hs
  have h1 : dist (p s) (F y) < η := by
    have h2 := hS s hs1
    have h3 := hδF' _ (hw.mem s) _ hy hsy
    linarith [dist_triangle (p s) (F (w s)) (F y)]
  obtain ⟨x, hx, hxs⟩ := hall s (by linarith)
  have hxK : x ∉ K := fun hxK ↦
    (hη _ (mem_image_of_mem F hxK) _ rfl).not_gt (hxs ▸ h1)
  obtain ⟨x', ⟨hx', hx'y⟩, hxx⟩ : ∃ x' ∈ {x' ∈ Icc (0 : ℝ) 1 | F x' = F y}, x ∈ ball x' δ := by
    by_contra! h2
    exact hxK ⟨hx, fun h3 ↦ by
      obtain ⟨x', h4, h5⟩ := mem_iUnion₂.mp h3
      exact h2 x' h4 h5⟩
  have h2 := mem_of_ends hU h.continuous_ray (hinjOn s) (c := r + 1) ⟨by linarith, hs2⟩
    (B := F '' uIcc x x') ⟨isCompact_uIcc.image h.continuous_arc,
      ⟨nonempty_uIcc.image F, isPreconnected_uIcc.image _ h.continuous_arc.continuousOn⟩⟩
    ⟨x', right_mem_uIcc, hx'y.trans hyr⟩ ⟨x, left_mem_uIcc, hxs⟩
  obtain ⟨v, hv, hvr⟩ := h2
  have h3 := hδF v (ordConnected_Icc.uIcc_subset hx hx' hv) x' hx' ?_
  · rw [hvr, hx'y, hyr] at h3
    exact lt_irrefl _ h3
  · rw [Real.dist_eq, abs_sub_comm]
    refine (abs_sub_right_of_mem_uIcc hv).trans_lt ?_
    rwa [abs_sub_comm, ← Real.dist_eq]

private theorem exists_base (hY : IsDendroid Y) (hw : Restless w) (h : RayMap w p F) :
    ∃ (L : Set Y) (t : Y), (IsCompact L ∧ IsConnected L) ∧ (∀ S, ∃ s ≥ S, p s ∈ L) ∧
      ∀ η > 0, ∃ S, ∀ s ≥ S, p s ∈ L → dist (p s) t < η := by
  have := hY.1.1.2.1
  have hT : IsCompact (F '' Icc 0 1) := isCompact_Icc.image h.continuous_arc
  obtain ⟨s₀, -, hs₀⟩ := exists_leave hY.2.2 hw h
  have hF0 : F 0 ∈ F '' Icc 0 1 := mem_image_of_mem F (left_mem_Icc.mpr zero_le_one)
  obtain ⟨γ, hγ⟩ := hY.2.1.exists_arc (p s₀) (F 0) fun h1 ↦ hs₀ s₀ le_rfl (h1 ▸ hF0)
  set q : ℝ → Y := ⇑γ.extend with hqdef
  have hq : Continuous q := γ.continuous_extend
  have hqi : InjOn q (Icc 0 1) := fun s hs t ht hst ↦ by
    rw [hqdef, γ.extend_apply hs, γ.extend_apply ht] at hst
    exact congrArg Subtype.val (hγ.injective hst)
  have hq0 : q 0 = p s₀ := γ.extend_zero
  have hq1 : q 1 = F 0 := γ.extend_one
  obtain ⟨c, ⟨hc, hcT⟩, hcmin⟩ :=
    (isCompact_Icc.inter_right (hT.isClosed.preimage hq)).exists_isLeast
      ⟨1, right_mem_Icc.mpr zero_le_one, show q 1 ∈ _ from hq1 ▸ hF0⟩
  have hc0 : 0 < c := by
    refine hc.1.lt_of_ne ?_
    rintro rfl
    exact hs₀ s₀ le_rfl (hq0 ▸ hcT)
  have honly {u : ℝ} (hu : u ∈ Icc 0 c) (huT : q u ∈ F '' Icc 0 1) : u = c :=
    le_antisymm hu.2 (hcmin ⟨⟨hu.1, hu.2.trans hc.2⟩, huT⟩)
  refine ⟨q '' Icc 0 c, q c, ⟨isCompact_Icc.image hq,
    (isConnected_Icc hc0.le).image _ hq.continuousOn⟩, fun S ↦ ?_, fun η hη ↦ ?_⟩
  · by_contra! hS
    let B : Set Y := closure (p '' Ici s₀)
    have hB : IsCompact B ∧ IsConnected B := ⟨isClosed_closure.isCompact,
      (isConnected_Ici.image _ h.continuous_ray.continuousOn).closure⟩
    have hTB : F '' Icc 0 1 ⊆ B := by
      rintro _ ⟨x, hx, rfl⟩
      refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
      obtain ⟨S₁, hS₁⟩ := h.near (half_pos hε)
      obtain ⟨δ, hδ, hδF⟩ := Metric.continuous_iff.mp h.continuous_arc x _ (half_pos hε)
      obtain ⟨s, hs, hsx⟩ := hw.exists_near hx hδ (max s₀ S₁)
      refine ⟨p s, mem_image_of_mem p ((le_max_left _ _).trans hs), ?_⟩
      have h1 := hS₁ s ((le_max_right _ _).trans hs)
      have h2 := hδF _ hsx
      rw [dist_comm]
      linarith [dist_triangle (p s) (F (w s)) (F x)]
    have hBsub {y : Y} (hy : y ∈ B) (hyp : y ∉ p '' Ici s₀) : y ∈ F '' Icc 0 1 := by
      rw [← hT.isClosed.closure_eq]
      refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
      obtain ⟨S₁, hS₁⟩ := h.near (half_pos hε)
      have h1 : B = p '' Icc s₀ (max s₀ S₁) ∪ closure (p '' Ici (max s₀ S₁)) := by
        rw [← (isCompact_Icc.image h.continuous_ray).isClosed.closure_eq, ← closure_union,
          ← image_union, Icc_union_Ici_eq_Ici (le_max_left _ _)]
      rw [h1] at hy
      rcases hy with hy | hy
      · exact absurd (image_mono Icc_subset_Ici_self hy) hyp
      obtain ⟨_, ⟨s, hs, rfl⟩, h2⟩ := Metric.mem_closure_iff.mp hy _ (half_pos hε)
      have h3 := hS₁ s ((le_max_right _ _).trans hs)
      exact ⟨F (w s), mem_image_of_mem F (hw.mem s), by
        linarith [dist_triangle y (p s) (F (w s))]⟩
    have hqB {u : ℝ} (hu : u ∈ Icc 0 c) : q u ∈ B :=
      mem_of_ends hY.2.2 hq (hqi.mono (Icc_subset_Icc_right hc.2)) hu hB
        (hq0 ▸ subset_closure (mem_image_of_mem p self_mem_Ici)) (hTB hcT)
    have h1 : Icc 0 c ⊆ q ⁻¹' (p '' Icc s₀ S) := by
      rw [← closure_Ico hc0.ne]
      refine closure_minimal (fun u hu ↦ ?_)
        ((isCompact_Icc.image h.continuous_ray).isClosed.preimage hq)
      by_cases h2 : q u ∈ p '' Ici s₀
      · obtain ⟨s, hs, hsu⟩ := h2
        refine ⟨s, ⟨hs, ?_⟩, hsu⟩
        by_contra! h3
        exact hS s h3.le (hsu ▸ mem_image_of_mem q (Ico_subset_Icc_self hu))
      · exact absurd (honly (Ico_subset_Icc_self hu)
          (hBsub (hqB (Ico_subset_Icc_self hu)) h2)) hu.2.ne
    obtain ⟨s, hs, hsc⟩ := h1 (right_mem_Icc.mpr hc0.le)
    exact hs₀ s hs.1 (hsc ▸ hcT)
  · obtain ⟨δ, hδ, hδ0⟩ := ((separate ((isCompact_Icc.image hq).diff (isOpen_ball (x := q c)
      (ε := η))) hT (by
        rintro _ ⟨⟨u, hu, rfl⟩, h1⟩ h2
        rw [honly hu h2] at h1
        exact h1 (mem_ball_self hη))).and self_mem_nhdsWithin).exists
    obtain ⟨S, hS⟩ := h.near hδ0
    refine ⟨S, fun s hs hsL ↦ ?_⟩
    by_contra h1
    exact (hδ _ ⟨hsL, h1⟩ _ (mem_image_of_mem F (hw.mem s))).not_gt (hS s hs)

private theorem exists_window (hU : IsHereditarilyUnicoherent Y) (h : RayMap w p F) (t : Y) :
    ∃ (a b d : ℝ) (φ : ℝ → ℝ), 0 < a ∧ a < b ∧ b < d ∧ b ≤ 1 ∧ (∀ y ∈ Icc a b, F y ≠ t) ∧
      StrictAntiOn φ (Icc a b) ∧ (∀ y ∈ Icc a b, d < φ y) ∧
      ∀ y ∈ Icc a b, ∀ x ∈ Icc (0 : ℝ) 1, F x = F y → x = y ∨ x = φ y := by
  obtain ⟨u, s, φ, hu, hus, hs, hφ, hsφ, hfib⟩ : ∃ (u s : ℝ) (φ : ℝ → ℝ), 0 ≤ u ∧ u < s ∧ s ≤ 1 ∧
      StrictAntiOn φ (Ioo u s) ∧ (∀ y ∈ Ioo u s, s < φ y) ∧
      ∀ y ∈ Ioo u s, ∀ x ∈ Icc (0 : ℝ) 1, F x = F y → x = y ∨ x = φ y := by
    by_cases hinj : InjOn F (Icc 0 1)
    · refine ⟨0, 1, fun y ↦ 2 - y, le_rfl, one_pos, le_rfl, fun x _ y _ hxy ↦ ?_, fun y hy ↦ ?_,
        fun y hy x hx hxy ↦ .inl (hinj hx (Ioo_subset_Icc_self hy) hxy)⟩
      · dsimp only
        linarith
      · linarith [hy.2]
    · obtain ⟨u, v, hu, hv, huv, hFuv⟩ : ∃ u v, u ∈ Icc (0 : ℝ) 1 ∧ v ∈ Icc (0 : ℝ) 1 ∧ u < v ∧
          F u = F v := by
        simp only [InjOn, not_forall] at hinj
        obtain ⟨u, hu, v, hv, huv, hne⟩ := hinj
        rcases lt_or_gt_of_ne hne with h1 | h1
        · exact ⟨u, v, hu, hv, h1, huv⟩
        · exact ⟨v, u, hv, hu, h1, huv.symm⟩
      have hsub : Icc u v ⊆ Icc 0 1 := Icc_subset_Icc hu.1 hv.2
      obtain ⟨σ, hσm, hσa, hσi, hσF⟩ := exists_flip hU h.continuous_arc hFuv
        fun x₁ h₁ x₂ h₂ x₃ h₃ ↦ h.arc_two (hsub h₁) (hsub h₂) (hsub h₃)
      have hul := left_mem_Icc.mpr huv.le
      have hvr := right_mem_Icc.mpr huv.le
      have hin {y : ℝ} (hy : y ∈ Ioo u v) : σ y ∈ Ioo u v := by
        have hy' := Ioo_subset_Icc_self hy
        have h1 := hσa hul hy' hy.1
        have h2 := hσa hy' hvr hy.2
        exact ⟨(hσm hvr).1.trans_lt h2, h1.trans_le (hσm hul).2⟩
      obtain ⟨s, hs, hsσ⟩ : ∃ s ∈ Ioo u v, s < σ s := by
        by_contra! hle
        obtain ⟨s, hs⟩ := exists_between huv
        obtain ⟨s', hs'⟩ := exists_between hs.2
        have h1 : s ∈ Ioo u v := hs
        have h2 : s' ∈ Ioo u v := ⟨hs.1.trans hs'.1, hs'.2⟩
        have h3 := hσa (Ioo_subset_Icc_self h1) (Ioo_subset_Icc_self h2) hs'.1
        have h4 := hle _ (hin h2)
        rw [hσi _ (Ioo_subset_Icc_self h2)] at h4
        linarith [hle _ h1, hs'.1]
      have hsub' : Ioo u s ⊆ Icc u v := fun y hy ↦ ⟨hy.1.le, hy.2.le.trans hs.2.le⟩
      have hbig {y : ℝ} (hy : y ∈ Ioo u s) : s < σ y :=
        hsσ.trans (hσa (hsub' hy) (Ioo_subset_Icc_self hs) hy.2)
      refine ⟨u, s, σ, hu.1, hs.1, hs.2.le.trans hv.2, hσa.mono hsub', fun y hy ↦ hbig hy,
        fun y hy x hx hxy ↦ ?_⟩
      rcases h.arc_two hx (hsub (hsub' hy)) (hsub (hσm (hsub' hy))) hxy (hσF y (hsub' hy)).symm
        with h1 | h1 | h1
      · exact .inl h1
      · exact .inr h1
      · linarith [hbig hy, hy.2]
  have hO : IsOpen (Ioo u s ∩ F ⁻¹' {t}ᶜ) :=
    isOpen_Ioo.inter (isOpen_compl_singleton.preimage h.continuous_arc)
  obtain ⟨a, ha⟩ : (Ioo u s ∩ F ⁻¹' {t}ᶜ).Nonempty := by
    by_contra hemp
    have h1 {y : ℝ} (hy : y ∈ Ioo u s) : F y = t := by
      by_contra h2
      exact hemp ⟨y, hy, h2⟩
    obtain ⟨y₁, hy₁⟩ := exists_between hus
    obtain ⟨y₂, hy₂⟩ := exists_between hy₁.2
    obtain ⟨y₃, hy₃⟩ := exists_between hy₂.2
    have h3 : y₂ ∈ Ioo u s := ⟨hy₁.1.trans hy₂.1, hy₂.2⟩
    have h4 : y₃ ∈ Ioo u s := ⟨h3.1.trans hy₃.1, hy₃.2⟩
    have hsub {y : ℝ} (hy : y ∈ Ioo u s) : y ∈ Icc (0 : ℝ) 1 :=
      ⟨hu.trans hy.1.le, hy.2.le.trans hs⟩
    rcases h.arc_two (hsub hy₁) (hsub h3) (hsub h4) ((h1 hy₁).trans (h1 h3).symm)
      ((h1 h3).trans (h1 h4).symm) with h5 | h5 | h5 <;> linarith [hy₂.1, hy₃.1]
  obtain ⟨ε, hε, hεO⟩ := Metric.isOpen_iff.mp hO a ha
  have hsub : Icc a (a + ε / 2) ⊆ Ioo u s ∩ F ⁻¹' {t}ᶜ := fun y hy ↦ hεO (by
    rw [Real.ball_eq_Ioo]
    exact ⟨by linarith [hy.1], by linarith [hy.2]⟩)
  have hb := (hsub ⟨by linarith, le_rfl⟩).1
  exact ⟨a, a + ε / 2, s, φ, hu.trans_lt ha.1.1, by linarith, hb.2, hb.2.le.trans hs,
    fun y hy ↦ (hsub hy).2, hφ.mono fun y hy ↦ (hsub hy).1, fun y hy ↦ hsφ y (hsub hy).1,
    fun y hy ↦ hfib y (hsub hy).1⟩

private theorem small {x : ℝ} (hx : 0 < x) : ∀ᶠ δ in 𝓝[>] (0 : ℝ), 2 * δ < x := by
  filter_upwards [Ioo_mem_nhdsGT (half_pos hx)] with δ hδ
  linarith [hδ.2]

/-- A ray in a dendroid which takes no value more than twice does not approach a path along a wave
with asymmetric double peaks of all sizes. -/
theorem not_rayMap (hY : IsDendroid Y) (hw : Restless w) : ¬ RayMap w p F := by
  intro h
  obtain ⟨L, t, hL, hbase, hlim⟩ := exists_base hY hw h
  obtain ⟨a, b, d, φ, ha, hab, hbd, hb, hFt, hφ, hdφ, hfib⟩ := exists_window hY.2.2 h t
  obtain ⟨c₁, c₂, c₃, hc₁, hc₂, hc₃, hc₃b, hpat⟩ := hw.pattern ha hab hb
  have ma : a ∈ Icc a b := ⟨le_rfl, hab.le⟩
  have m₁ : c₁ ∈ Icc a b := ⟨hc₁.le, by linarith⟩
  have m₂ : c₂ ∈ Icc a b := ⟨by linarith, by linarith⟩
  have m₃ : c₃ ∈ Icc a b := ⟨by linarith, hc₃b.le⟩
  obtain ⟨δ, ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩, hδ⟩ := (((small (sub_pos.mpr hc₁)).and
    ((small (sub_pos.mpr hc₂)).and ((small (sub_pos.mpr hc₃)).and
    ((small (sub_pos.mpr (hφ ma m₁ hc₁))).and ((small (sub_pos.mpr (hφ m₁ m₂ hc₂))).and
    ((small (sub_pos.mpr (hφ m₂ m₃ hc₃))).and ((small ha).and
    (small (sub_pos.mpr hbd))))))))).and self_mem_nhdsWithin).exists
  have hδ : 0 < δ := hδ
  have hpoint {y : ℝ} (hy : y ∈ Icc a b) : ∀ᶠ η in 𝓝[>] (0 : ℝ), ∀ x ∈ Icc (0 : ℝ) 1,
      dist (F x) (F y) < η → |x - y| < δ ∨ |x - φ y| < δ := by
    have hK : IsCompact (Icc (0 : ℝ) 1 ∩ ({x | δ ≤ |x - y|} ∩ {x | δ ≤ |x - φ y|})) :=
      isCompact_Icc.inter_right ((isClosed_le (by fun_prop) (by fun_prop)).inter
        (isClosed_le (by fun_prop) (by fun_prop)))
    filter_upwards [separate (hK.image h.continuous_arc) (isCompact_singleton (x := F y)) (by
      rintro _ ⟨x, ⟨hx, hx1, hx2⟩, rfl⟩ hxy
      rcases hfib y hy x hx hxy with rfl | rfl
      · rw [mem_ofPred_eq, sub_self, abs_zero] at hx1
        linarith
      · rw [mem_ofPred_eq, sub_self, abs_zero] at hx2
        linarith)] with η hη x hx hxy
    by_contra! hcon
    exact (hη _ (mem_image_of_mem F ⟨hx, hcon⟩) _ rfl).not_gt hxy
  have hpiece {c : ℝ} (hc : c ≤ b) : ∀ᶠ η in 𝓝[>] (0 : ℝ), ∀ x ∈ Icc (0 : ℝ) 1, ∀ y ∈ Icc a c,
      dist (F x) (F y) < η → (a - δ < x ∧ x < c + δ) ∨ d < x := by
    have hK : IsCompact (Icc (0 : ℝ) 1 ∩ (Iic (a - δ) ∪ Icc (c + δ) d)) :=
      isCompact_Icc.inter_right (isClosed_Iic.union isClosed_Icc)
    filter_upwards [separate (hK.image h.continuous_arc)
      ((isCompact_Icc (a := a) (b := c)).image h.continuous_arc) (by
      rintro _ ⟨x, ⟨hx, hx1⟩, rfl⟩ ⟨y, hy, hxy⟩
      have hy' : y ∈ Icc a b := ⟨hy.1, hy.2.trans hc⟩
      rcases hfib y hy' x hx hxy.symm with rfl | rfl
      · rcases hx1 with hx1 | hx1
        · linarith [hy.1, mem_Iic.mp hx1]
        · linarith [hy.2, hx1.1]
      · have h9 := hdφ y hy'
        rcases hx1 with hx1 | hx1
        · linarith [mem_Iic.mp hx1]
        · linarith [hx1.2])] with η hη x hx y hy hxy
    by_contra! hcon
    refine (hη _ (mem_image_of_mem F ⟨hx, ?_⟩) _ (mem_image_of_mem F hy)).not_gt hxy
    rcases le_or_gt x (a - δ) with h9 | h9
    · exact .inl h9
    · exact .inr ⟨hcon.1 h9, hcon.2⟩
  have htη := separate ((isCompact_Icc (a := a) (b := b)).image h.continuous_arc)
    (isCompact_singleton (x := t)) (by rintro _ ⟨y, hy, rfl⟩; exact hFt y hy)
  obtain ⟨η, ⟨ga, g₁, g₂, g₃, gc₂, gc₃, gt⟩, hη⟩ := (((hpoint ma).and ((hpoint m₁).and
    ((hpoint m₂).and ((hpoint m₃).and ((hpiece m₂.2).and ((hpiece m₃.2).and htη)))))).and
    self_mem_nhdsWithin).exists
  have hη : 0 < η := hη
  obtain ⟨S₁, hS₁⟩ := h.near (show 0 < η / 2 by linarith)
  obtain ⟨S₂, hS₂⟩ := hlim (η / 2) (by linarith)
  obtain ⟨e₀, he₀, he₀L⟩ := hbase (max 0 (max S₁ S₂))
  obtain ⟨p₀, p₁, p₂, p₃, p₄, hp, h01, h12, h23, h34, w₀, w₁, w₂, w₃, w₄, hall, htail⟩ := hpat e₀
  obtain ⟨l₀, hl₀, hl₀L⟩ := hbase p₄
  have he1 : 0 ≤ e₀ := (le_max_left _ _).trans he₀
  have he2 : S₁ ≤ e₀ := (le_max_left _ _).trans ((le_max_right _ _).trans he₀)
  have he3 : S₂ ≤ e₀ := (le_max_right _ _).trans ((le_max_right _ _).trans he₀)
  have hout {s : ℝ} (hs : s ∈ Icc p₀ p₄) : p s ∉ L := by
    intro hsL
    have h9 := hS₁ s (by linarith [hs.1])
    have h10 := hS₂ s (by linarith [hs.1]) hsL
    have h11 := hall s hs
    have h12 := gt _ (mem_image_of_mem F ⟨h11.1, h11.2.trans hc₃b.le⟩) t rfl
    rw [dist_comm] at h9
    linarith [dist_triangle (F (w s)) (p s) t]
  obtain ⟨e, he, l, hl, hee, hep, hpl, -, hel⟩ :=
    exists_gap (hL.1.isClosed.preimage h.continuous_ray) he₀L hl₀L hp (by linarith)
      (hout (left_mem_Icc.mpr (by linarith)))
  have hpl : p₄ < l := by
    by_contra! h9
    exact hout ⟨hpl.le, h9⟩ hl
  have hclosed := closed_of_excursion hY.2.2 h.continuous_ray (by linarith) hL he hl hel
  have hge {s : ℝ} (hs : s ∈ Icc e l) : 0 ≤ s ∧ S₁ ≤ s := ⟨by linarith [hs.1], by linarith [hs.1]⟩
  obtain ⟨σ, hσm, hσa, hσi, hσp⟩ := exists_flip hY.2.2 h.continuous_ray hclosed
    fun s₁ hs₁ s₂ hs₂ s₃ hs₃ ↦ h.ray_two (hge hs₁).1 (hge hs₂).1 (hge hs₃).1
  have hσF {s : ℝ} (hs : s ∈ Icc e l) : dist (F (w (σ s))) (F (w s)) < η := by
    have h9 := hS₁ s (hge hs).2
    have h10 := hS₁ _ (hge (hσm hs)).2
    rw [hσp s hs, dist_comm] at h10
    linarith [dist_triangle (F (w (σ s))) (p s) (F (w s))]
  have q₀ : p₀ ∈ Icc e l := ⟨by linarith, by linarith⟩
  have q₁ : p₁ ∈ Icc e l := ⟨by linarith, by linarith⟩
  have q₂ : p₂ ∈ Icc e l := ⟨by linarith, by linarith⟩
  have q₃ : p₃ ∈ Icc e l := ⟨by linarith, by linarith⟩
  have q₄ : p₄ ∈ Icc e l := ⟨by linarith, by linarith⟩
  have s01 := hσa q₀ q₁ h01
  have s12 := hσa q₁ q₂ h12
  have s23 := hσa q₂ q₃ h23
  have s34 := hσa q₃ q₄ h34
  have hback {u v s : ℝ} (hu : u ∈ Icc e l) (hv : v ∈ Icc e l) (hs : s ∈ Icc (σ v) (σ u)) :
      s ∈ Icc e l ∧ σ s ∈ Icc u v := by
    have h9 : s ∈ Icc e l := ⟨(hσm hv).1.trans hs.1, hs.2.trans (hσm hu).2⟩
    refine ⟨h9, ?_, ?_⟩
    · by_contra! h10
      have h11 := hσa (hσm h9) hu h10
      rw [hσi s h9] at h11
      linarith [hs.2]
    · by_contra! h10
      have h11 := hσa hv (hσm h9) h10
      rw [hσi s h9] at h11
      linarith [hs.1]
  have hside {s : ℝ} (hs : s ∈ Icc (σ p₄) (σ p₀)) :
      (a - δ < w s ∧ w s < c₃ + δ) ∨ d < w s := by
    obtain ⟨h9, h10⟩ := hback q₀ q₄ hs
    refine gc₃ _ (hw.mem s) _ (hall _ h10) ?_
    rw [dist_comm]
    exact hσF h9
  have hne {s : ℝ} (hs : s ∈ Icc (σ p₄) (σ p₀)) : w s ≠ 0 := by
    rcases hside hs with h9 | h9
    · linarith [h9.1]
    · linarith
  have n₀ := ga _ (hw.mem _) (w₀ ▸ hσF q₀)
  have n₁ := g₃ _ (hw.mem _) (w₁ ▸ hσF q₁)
  have n₂ := g₁ _ (hw.mem _) (w₂ ▸ hσF q₂)
  have n₃ := g₂ _ (hw.mem _) (w₃ ▸ hσF q₃)
  have n₄ := ga _ (hw.mem _) (w₄ ▸ hσF q₄)
  simp only [abs_sub_lt_iff] at n₀ n₁ n₂ n₃ n₄
  have t₀ : σ p₀ ∈ Icc (σ p₄) (σ p₀) := ⟨by linarith, le_rfl⟩
  have t₁ : σ p₁ ∈ Icc (σ p₄) (σ p₀) := ⟨by linarith, by linarith⟩
  have t₂ : σ p₂ ∈ Icc (σ p₄) (σ p₀) := ⟨by linarith, by linarith⟩
  have t₃ : σ p₃ ∈ Icc (σ p₄) (σ p₀) := ⟨by linarith, by linarith⟩
  have t₄ : σ p₄ ∈ Icc (σ p₄) (σ p₀) := ⟨le_rfl, by linarith⟩
  have hpos : 0 ≤ σ p₄ := (hge (hσm q₄)).1
  have da := hdφ a ma
  have d₁ := hdφ c₁ m₁
  have d₂ := hdφ c₂ m₂
  have d₃ := hdφ c₃ m₃
  by_cases hhigh : ∃ s ∈ Icc (σ p₄) (σ p₀), d < w s
  · obtain ⟨s, hs, hds⟩ := hhigh
    have hall' {s' : ℝ} (hs' : s' ∈ Icc (σ p₄) (σ p₀)) : d < w s' := by
      rcases hside hs' with h9 | h9
      · obtain ⟨u, hu, hud⟩ := isPreconnected_Icc.intermediate_value hs' hs
          hw.continuous.continuousOn ⟨show w s' ≤ d by linarith [h9.2], hds.le⟩
        rcases hside hu with h10 | h10 <;> linarith [h10]
      · exact h9
    have k₀ := n₀.resolve_left fun h9 ↦ by linarith [hall' t₀, h9.1]
    have k₁ := n₁.resolve_left fun h9 ↦ by linarith [hall' t₁, h9.1]
    have k₂ := n₂.resolve_left fun h9 ↦ by linarith [hall' t₂, h9.1]
    have k₃ := n₃.resolve_left fun h9 ↦ by linarith [hall' t₃, h9.1]
    have k₄ := n₄.resolve_left fun h9 ↦ by linarith [hall' t₄, h9.1]
    exact hw.not_high hpos s34 s23 s12 s01 (fun s hs ↦ hne hs) (by linarith [k₃.1, k₄.2])
      (by linarith [k₃.1, k₂.2]) (by linarith [k₁.1, k₂.2]) (by linarith [k₁.1, k₀.2])
  · push Not at hhigh
    have k₁ := n₁.resolve_right fun h9 ↦ by
      rcases hside t₁ with h10 | h10 <;> linarith [hhigh _ t₁, h9.2, h10]
    have k₂ := n₂.resolve_right fun h9 ↦ by
      rcases hside t₂ with h10 | h10 <;> linarith [hhigh _ t₂, h9.2, h10]
    have k₃ := n₃.resolve_right fun h9 ↦ by
      rcases hside t₃ with h10 | h10 <;> linarith [hhigh _ t₃, h9.2, h10]
    have k₄ := n₄.resolve_right fun h9 ↦ by
      rcases hside t₄ with h10 | h10 <;> linarith [hhigh _ t₄, h9.2, h10]
    refine hw.not_low hpos s34 s23 s12 (fun s hs ↦ hne ⟨hs.1, by linarith [hs.2]⟩)
      (by linarith [k₄.1, k₂.2]) (by linarith [k₂.1, k₃.2]) fun s hs ↦ ?_
    obtain ⟨h9, h10⟩ := hback q₂ q₄ hs
    rcases gc₂ _ (hw.mem s) _ (htail _ h10) (by rw [dist_comm]; exact hσF h9) with h11 | h11
    · linarith [h11.2, k₁.2]
    · linarith [hhigh s ⟨hs.1, by linarith [hs.2]⟩]

end TopologyByExample.RayFoldings
