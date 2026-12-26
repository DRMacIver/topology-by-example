/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Continuous
public import Mathlib.Analysis.Convex.GaugeRescale
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith

/-!
# Splitting off an interval from a convex body

Over a slightly contracted base the vertical fibres have continuous endpoints
and positive length. Radial rescaling undoes this truncation with arbitrarily
little change to the base coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology Bornology
open scoped Pointwise

namespace TopologyByExample.Banach

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {K : Set (V × ℝ)}

private theorem fibre_endpoints (hk : IsCompact K) (hc : Convex ℝ K) :
    ∃ l u : V → ℝ, ConvexOn ℝ (Prod.fst '' K) l ∧ ConcaveOn ℝ (Prod.fst '' K) u ∧
      ∀ x ∈ Prod.fst '' K, ∀ t, (x, t) ∈ K ↔ t ∈ Icc (l x) (u x) := by
  let F := fun x : V ↦ {t : ℝ | (x, t) ∈ K}
  have hk' (x) : IsCompact (F x) :=
    (hk.image continuous_snd).of_isClosed_subset
      (hk.isClosed.preimage (continuous_const.prodMk continuous_id))
      (fun t ht ↦ ⟨(x, t), ht, rfl⟩)
  have hn (x) (h : x ∈ Prod.fst '' K) : (F x).Nonempty := by
    obtain ⟨⟨a, b⟩, hp, rfl⟩ := h
    exact ⟨b, hp⟩
  let l := fun x ↦ sInf (F x)
  let u := fun x ↦ sSup (F x)
  have hl (x) (hx : x ∈ Prod.fst '' K) : (x, l x) ∈ K :=
    (hk' x).sInf_mem (hn x hx)
  have hu (x) (hx : x ∈ Prod.fst '' K) : (x, u x) ∈ K :=
    (hk' x).sSup_mem (hn x hx)
  have hB : Convex ℝ (Prod.fst '' K) := hc.linear_image (LinearMap.fst ℝ V ℝ)
  refine ⟨l, u, ⟨hB, ?_⟩, ⟨hB, ?_⟩, ?_⟩
  · intro x hx y hy a b ha hb hab
    exact csInf_le (hk' _).bddBelow (hc (hl x hx) (hl y hy) ha hb hab)
  · intro x hx y hy a b ha hb hab
    exact le_csSup (hk' _).bddAbove (hc (hu x hx) (hu y hy) ha hb hab)
  · intro x hx t
    refine ⟨fun ht ↦ ⟨csInf_le (hk' x).bddBelow ht, le_csSup (hk' x).bddAbove ht⟩, ?_⟩
    have hF : Convex ℝ (F x) := by
      intro y hy z hz a b ha hb hab
      have he : a • x + b • x = x := by rw [← add_smul, hab, one_smul]
      change (x, a • y + b • z) ∈ K
      rw [← he]
      exact hc (show (x, y) ∈ K from hy) (show (x, z) ∈ K from hz) ha hb hab
    exact fun ht ↦ hF.ordConnected.out (hl x hx) (hu x hx) ht

private theorem shrink_interior {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {s : Set E} (hc : Convex ℝ s) (h₀ : s ∈ 𝓝 0) {x : E} (hx : x ∈ s)
    {r : ℝ} (hr : 0 < r) (hr' : r < 1) : r • x ∈ interior s := by
  simpa only [smul_zero, zero_add] using
    hc.combo_interior_self_mem_interior (mem_interior_iff_mem_nhds.mpr h₀) hx
      (sub_pos.mpr hr') hr.le (sub_add_cancel _ _)

variable [FiniteDimensional ℝ V]

private theorem slab_product (hk : IsCompact K) (hc : Convex ℝ K) (h₀ : K ∈ 𝓝 0)
    {r : ℝ} (hr : 0 < r) (hr' : r < 1) :
    let B := Prod.fst '' K
    let S := K ∩ Prod.fst ⁻¹' (r • B)
    ∃ e : (B × unitInterval) ≃ₜ S, ∀ x, (e x).val.1 = r • x.1.val := by
  intro B S
  obtain ⟨l, u, hl, hu, hF⟩ := fibre_endpoints hk hc
  let : CompactSpace B := isCompact_iff_compactSpace.mp (hk.image continuous_fst)
  let p := fun x : B ↦ r • x.val
  have hp : Continuous p := continuous_const.smul continuous_subtypeVal
  have hi (x : B) : p x ∈ interior B :=
    shrink_interior hl.1 (isOpenMap_fst.image_mem_nhds h₀) x.property hr hr'
  have hlt (x : B) : l (p x) < u (p x) := by
    obtain ⟨z, hz, hzx⟩ := x.property
    have hm : (p x, r * z.2) ∈ interior K := by
      unfold p
      rw [← hzx]
      exact shrink_interior hc h₀ hz hr hr'
    have ht : ∀ᶠ t in 𝓝[>] (r * z.2), (p x, t) ∈ K :=
      (continuous_const.prodMk continuous_id).continuousWithinAt
        (mem_interior_iff_mem_nhds.mp hm)
    obtain ⟨t, ht, ht'⟩ := (ht.and self_mem_nhdsWithin).exists
    exact lt_of_le_of_lt ((hF _ (interior_subset (hi x)) _).mp (interior_subset hm)).1
      (lt_of_lt_of_le ht' ((hF _ (interior_subset (hi x)) _).mp ht).2)
  let y := fun x : B × unitInterval ↦
    l (p x.1) + (x.2 : ℝ) * (u (p x.1) - l (p x.1))
  have hy : Continuous y := by
    have h₁ := (hl.continuousOn_interior.comp_continuous hp hi).comp
      (continuous_fst (Y := unitInterval))
    have h₂ := (hu.continuousOn_interior.comp_continuous hp hi).comp
      (continuous_fst (Y := unitInterval))
    exact h₁.add ((continuous_subtypeVal.comp continuous_snd).mul (h₂.sub h₁))
  have hf (x : B × unitInterval) : (p x.1, y x) ∈ S := by
    refine ⟨(hF _ (interior_subset (hi x.1)) _).mpr ?_, x.1.val, x.1.property, rfl⟩
    have h := sub_nonneg.mpr (hlt x.1).le
    exact ⟨le_add_of_nonneg_right (mul_nonneg x.2.property.1 h),
      (add_le_add_right (mul_le_of_le_one_left h x.2.property.2) _).trans
        (add_sub_cancel _ _).le⟩
  let f := fun x ↦ (⟨(p x.1, y x), hf x⟩ : S)
  have hb : Function.Bijective f := by
    constructor
    · rintro ⟨x, a⟩ ⟨x', a'⟩ he
      have hx : x = x' :=
        Subtype.ext (smul_right_injective _ hr.ne' (congrArg (fun z : S ↦ z.val.1) he))
      subst x'
      have he' : y (x, a) = y (x, a') := congrArg (fun z : S ↦ z.val.2) he
      have ha : a = a' := Subtype.ext (mul_right_cancel₀ (sub_pos.mpr (hlt x)).ne'
        (add_left_cancel he'))
      rw [ha]
    · rintro ⟨⟨b, t⟩, ht, hb⟩
      change b ∈ r • B at hb
      obtain ⟨c, hc', rfl⟩ := hb
      let x : B := ⟨c, hc'⟩
      obtain ⟨h₁, h₂⟩ := (hF _ (interior_subset (hi x)) t).mp ht
      have hd := sub_pos.mpr (hlt x)
      have hm : (t - l (p x)) / (u (p x) - l (p x)) ∈ unitInterval :=
        ⟨div_nonneg (sub_nonneg.mpr h₁) hd.le, (div_le_one hd).mpr (sub_le_sub_right h₂ _)⟩
      refine ⟨(x, ⟨_, hm⟩), Subtype.ext (Prod.ext rfl ?_)⟩
      change l (p x) + (t - l (p x)) / _ * _ = t
      rw [div_mul_cancel₀ _ hd.ne', add_sub_cancel]
  have hcont : Continuous f := ((hp.comp continuous_fst).prodMk hy).subtype_mk _
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hb) hcont, fun _ ↦ rfl⟩

/-- A convex body in a product with the line is a cylinder up to an arbitrarily
small error in the projection. -/
theorem exists_slab_homeomorph (hk : IsCompact K) (hc : Convex ℝ K) (h₀ : K ∈ 𝓝 0)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ e : ((Prod.fst '' K) × unitInterval) ≃ₜ K,
      ∀ x, dist (e x).val.1 x.1.val < ε := by
  let B := Prod.fst '' K
  have hb : IsCompact B := hk.image continuous_fst
  obtain ⟨M, hM⟩ := hb.exists_bound_of_continuousOn (continuous_id.continuousOn)
  have hlim : Tendsto (fun r : ℝ ↦ (1 - r) * M) (𝓝[<] 1) (𝓝 0) := by
    have hf : Continuous (fun r : ℝ ↦ (1 - r) * M) := by fun_prop
    simpa only [sub_self, zero_mul] using
      (hf.continuousWithinAt (x := (1 : ℝ)) (s := Iio 1)).tendsto
  have hI : ∀ᶠ r in 𝓝[<] (1 : ℝ), 0 < r ∧ r < 1 := Ioo_mem_nhdsLT zero_lt_one
  obtain ⟨r, ⟨hr, hr'⟩, hrM⟩ := (hI.and (hlim.eventually (gt_mem_nhds hε))).exists
  let S := K ∩ Prod.fst ⁻¹' (r • B)
  have hBs : Convex ℝ B := hc.linear_image (LinearMap.fst ℝ V ℝ)
  have hs : Convex ℝ S := hc.inter ((hBs.smul r).linear_preimage (LinearMap.fst ℝ V ℝ))
  have hs₀ : S ∈ 𝓝 0 := inter_mem h₀ <|
    continuous_fst.continuousAt.preimage_mem_nhds
      ((set_smul_mem_nhds_zero_iff hr.ne').mpr (isOpenMap_fst.image_mem_nhds h₀))
  have hsk : IsCompact S := hk.inter_right
    ((hb.image (continuous_const_smul r)).isClosed.preimage continuous_fst)
  have hin : r • K ⊆ S := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨hc.smul_mem_of_zero_mem (mem_of_mem_nhds h₀) hz ⟨hr.le, hr'.le⟩,
      z.1, mem_image_of_mem _ hz, rfl⟩
  let g := gaugeRescaleHomeomorph S K hs hs₀ (hsk.isVonNBounded ℝ) hc h₀ (hk.isVonNBounded ℝ)
  have heg : g '' S = K := by
    simpa only [hsk.isClosed.closure_eq, hk.isClosed.closure_eq] using
      image_gaugeRescaleHomeomorph_closure hs hs₀ (hsk.isVonNBounded ℝ) hc h₀
        (hk.isVonNBounded ℝ)
  obtain ⟨f, hf⟩ := slab_product hk hc h₀ hr hr'
  refine ⟨f.trans ((g.image S).trans (.setCongr heg)), fun x ↦ ?_⟩
  let z : V × ℝ := f x
  change dist (g z).1 x.1.val < ε
  have hz : z.1 = r • x.1.val := hf x
  obtain ⟨a, ha, ha₁, haz⟩ : ∃ a : ℝ, r ≤ a ∧ a ≤ 1 ∧ (g z).1 = a • x.1.val := by
    by_cases hzero : z = 0
    · refine ⟨r, le_rfl, hr'.le, ?_⟩
      rw [← hz, hzero]
      exact congrArg Prod.fst (gaugeRescale_zero S K)
    have hp := (gauge_pos (absorbent_nhds_zero h₀) (hk.isVonNBounded ℝ)).mpr hzero
    have hlo := gauge_mono (absorbent_nhds_zero hs₀) (inter_subset_left (t := _)
      (s := K) : S ⊆ K) z
    have hhi := gauge_mono (absorbent_nhds_zero
      ((set_smul_mem_nhds_zero_iff hr.ne').mpr h₀)) hin z
    rw [gauge_smul_left_of_nonneg hr.le, Pi.smul_apply, smul_eq_mul] at hhi
    refine ⟨gauge S z / gauge K z * r, le_mul_of_one_le_left hr.le
      ((one_le_div hp).mpr hlo), ?_, ?_⟩
    · rw [← le_div_iff₀ hr, one_div, div_le_iff₀ hp]
      exact hhi
    · change (gauge S z / gauge K z) • z.1 = _
      rw [hz, mul_smul]
  have hsub : a • x.1.val - x.1.val = (a - 1) • x.1.val := by rw [sub_smul, one_smul]
  rw [haz, dist_eq_norm, hsub, norm_smul, Real.norm_eq_abs,
    abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr ha₁)]
  exact lt_of_le_of_lt (mul_le_mul (sub_le_sub_left ha _) (hM _ x.1.property)
    (norm_nonneg _) (sub_nonneg.mpr hr'.le)) hrM

end TopologyByExample.Banach
