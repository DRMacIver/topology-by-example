/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Order.Separable

/-!
# An obstruction to orderability near an accumulation of intervals

Suppose a real subspace contains an interval ending at zero. On the right of zero
a compact part and its complement accumulate, and the compact part is relatively
open there. In a compatible order a first point of the compact part after a point
of the complement would need an immediate predecessor. A left interval and
accumulation from the right at that predecessor make this impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PolishInterlace

variable {S K : Set ℝ} {δ : ℝ} {X : Type*} [TopologicalSpace X] [LinearOrder X]
  [OrderTopology X] {f : S → X}

private theorem between (hf : IsOpenEmbedding f) {a b y : S}
    (hs : Icc a.val b.val ⊆ S) (h : f y ∈ Icc (f a) (f b)) (hab : a.val ≤ b.val) :
    y.val ∈ Icc a.val b.val := by
  let T : Set S := Subtype.val ⁻¹' Icc a.val b.val
  have hc : IsPreconnected T := by
    unfold T
    rw [← IsInducing.subtypeVal.isPreconnected_image,
      image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact hs)]
    exact isPreconnected_Icc
  have ha : a ∈ T := left_mem_Icc.mpr hab
  have hb : b ∈ T := right_mem_Icc.mpr hab
  obtain ⟨z, hz, he⟩ := (hc.image f hf.continuous.continuousOn).Icc_subset
    (mem_image_of_mem f ha) (mem_image_of_mem f hb) h
  rwa [← hf.injective he]

omit [LinearOrder X] [OrderTopology X] in
private theorem open_radius (hf : IsOpenEmbedding f) {U : Set X} (hu : IsOpen U)
    {x : S} (hx : f x ∈ U) :
    ∃ ε > 0, ∀ y : S, |y.val - x.val| < ε → f y ∈ U := by
  obtain ⟨ε, he, hsub⟩ := Metric.mem_nhds_iff.mp ((hu.preimage hf.continuous).mem_nhds hx)
  exact ⟨ε, he, fun y hy ↦ hsub (show y ∈ Metric.ball x ε by
    rwa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq])⟩

private theorem no_jump (hf : IsOpenEmbedding f) {x : S}
    (hl : ∃ a, a < x.val ∧ Icc a x.val ⊆ S)
    (hr : ∀ ε > 0, ∃ y ∈ S, y ∈ Ioo x.val (x.val + ε))
    {p : X} (hp : f x < p) : ∃ z, f x < z ∧ z < p := by
  by_contra h
  have hmax {z : X} (hz : z < p) : z ≤ f x := le_of_not_gt fun h' ↦ h ⟨z, h', hz⟩
  obtain ⟨l, hlx, hs⟩ := hl
  obtain ⟨ε, he, he'⟩ := open_radius hf isOpen_Iio hp
  obtain ⟨a, ha, hax⟩ := exists_between (max_lt hlx (sub_lt_self x.val he))
  let u : S := ⟨a, hs ⟨le_trans (le_max_left _ _) ha.le, hax.le⟩⟩
  have hux : u.val < x.val := hax
  have hu : f u < p := he' u (abs_lt.mpr ⟨by
    have := (max_lt_iff.mp ha).2
    change -ε < a - x.val
    linarith, (sub_neg.mpr hux).trans he⟩)
  have hlt := lt_of_le_of_ne (hmax hu) (fun e ↦ hux.ne (congrArg Subtype.val (hf.injective e)))
  obtain ⟨r, hr', hsub⟩ := open_radius hf isOpen_Ioo
    (show f x ∈ Ioo (f u) p from ⟨hlt, hp⟩)
  obtain ⟨y, hy, hxy, hyr⟩ := hr r hr'
  let v : S := ⟨y, hy⟩
  have hv := hsub v (show |y - x.val| < r by rw [abs_of_pos (sub_pos.mpr hxy)]; linarith)
  have hm := between hf
    (show Icc u.val x.val ⊆ S from (Icc_subset_Icc_left (max_lt_iff.mp ha).1.le).trans hs)
    (show f v ∈ Icc (f u) (f x) from ⟨hv.1.le, hmax hv.2⟩) hux.le
  exact hxy.not_ge hm.2

private theorem first_after {C : Set X} (hc : IsCompact C) {q c : X} (hq : q ∉ C)
    (hc' : c ∈ C) (hqc : q < c) (ho : ∀ p ∈ C, p ∈ Icc q c → C ∈ 𝓝 p) :
    ∃ b ∈ Icc q c, b ∉ C ∧ ∃ p, b < p ∧ ¬∃ z, b < z ∧ z < p := by
  obtain ⟨p, hp⟩ := (hc.inter_right isClosed_Ici).exists_isLeast ⟨c, hc', hqc.le⟩
  have hpc := hp.2 (show c ∈ C ∩ Ici q from ⟨hc', hqc.le⟩)
  have hqp := lt_of_le_of_ne (show q ≤ p from hp.1.2) (fun e ↦ hq (e.symm ▸ hp.1.1))
  have hn : ∀ b ∈ Ico q p, b ∉ C := fun b hb h ↦ hb.2.not_ge (hp.2 ⟨h, hb.1⟩)
  have hn' : ¬IsLUB (Ico q p) p := by
    intro h
    obtain ⟨b, hb, hb'⟩ := mem_closure_iff_nhds.mp (h.mem_closure ⟨q, le_rfl, hqp⟩)
      C (ho p hp.1.1 ⟨hqp.le, hpc⟩)
    exact hn b hb' hb
  have h : ¬∀ b ∈ upperBounds (Ico q p), p ≤ b :=
    fun h ↦ hn' ⟨fun _ hz ↦ hz.2.le, h⟩
  push Not at h
  obtain ⟨b, hb, hbp⟩ := h
  have hqb := hb (show q ∈ Ico q p from ⟨le_rfl, hqp⟩)
  refine ⟨b, ⟨hqb, hbp.le.trans hpc⟩, hn b ⟨hqb, hbp⟩, p, hbp, ?_⟩
  rintro ⟨z, hz, hz'⟩
  exact hz.not_ge (hb ⟨hqb.trans hz.le, hz'⟩)

variable (hδ : 0 < δ) (hneg : Icc (-1) 0 ⊆ S) (hK : K ⊆ S) (hc : IsCompact K)
  (ho : ∀ x ∈ K, 0 < x → ∃ ε > 0, ∀ y ∈ S, |y - x| < ε → y ∈ K)
  (hk : ∀ ε > 0, ∃ x ∈ K, x ∈ Ioo 0 ε)
  (hq : ∀ ε > 0, ∃ x ∈ S, x ∈ Ioo 0 ε ∧ x ∉ K)
  (hl : ∀ x ∈ S, x ∈ Ioo 0 δ → x ∉ K → ∃ a, a < x ∧ Icc a x ⊆ S)
  (hr : ∀ x ∈ S, x ∈ Ioo 0 δ → x ∉ K → ∀ ε > 0, ∃ y ∈ S, y ∈ Ioo x (x + ε))

include hδ hneg hK hc ho hk hq hl hr

private theorem obstruction (hf : IsOpenEmbedding f) {m o : S} (hm : m.val = -1)
    (hz : o.val = 0) (hmo : f m < f o) : False := by
  have hpos {x : S} (hx : 0 < x.val) (h : f m < f x) : f o < f x := by
    refine lt_of_not_ge fun h' ↦ ?_
    have ht := between hf (a := m) (b := o) (y := x) (by rwa [hm, hz])
      ⟨h.le, h'⟩ (by rw [hm, hz]; exact neg_one_lt_zero.le)
    exact hx.not_ge (ht.2.trans_eq hz)
  let U : Set S := Subtype.val ⁻¹' Ioo (-1) δ
  have hu : IsOpen U := isOpen_Ioo.preimage continuous_subtypeVal
  have hu' : o ∈ U := by
    change o.val ∈ Ioo (-1) δ
    rw [hz]
    exact ⟨neg_one_lt_zero, hδ⟩
  obtain ⟨V, hv, hv', hov, hvu⟩ := exists_isOpen_ordConnected_mem_subset
    (hf.isOpenMap U hu) (mem_image_of_mem f hu')
  obtain ⟨ε, he, he'⟩ := open_radius hf (hv.inter isOpen_Ioi)
    (show f o ∈ V ∩ Ioi (f m) from ⟨hov, hmo⟩)
  obtain ⟨c, hck, hc0, hce⟩ := hk ε he
  let w : S := ⟨c, hK hck⟩
  have hw := he' w (by rw [hz, sub_zero, abs_of_pos (show 0 < w.val from hc0)]; exact hce)
  have how : f o < f w := hpos hc0 hw.2
  obtain ⟨r, hr', hr''⟩ := open_radius hf isOpen_Ioo
    (show f o ∈ Ioo (f m) (f w) from ⟨hmo, how⟩)
  obtain ⟨q, hqs, ⟨hq0, hqr⟩, hqk⟩ := hq r hr'
  let u : S := ⟨q, hqs⟩
  have hu' := hr'' u (by rw [hz, sub_zero, abs_of_pos (show 0 < u.val from hq0)]; exact hqr)
  have hou : f o < f u := hpos hq0 hu'.1
  have hloc (p : X) (hp : p ∈ Icc (f u) (f w)) : ∃ z : S, f z = p ∧ z.val ∈ Ioo 0 δ := by
    have hop := hou.trans_le hp.1
    obtain ⟨z, hzU, rfl⟩ := hvu (hv'.out hov hw.1 (show p ∈ Icc (f o) (f w) from
      ⟨hop.le, hp.2⟩))
    refine ⟨z, rfl, ?_, hzU.2⟩
    by_contra! hn
    have hsub : Icc m.val z.val ⊆ S := by
      rw [hm]
      exact (Icc_subset_Icc_right hn).trans hneg
    have hmz : m.val < z.val := by rw [hm]; exact hzU.1
    have hz' := between hf hsub (show f o ∈ Icc (f m) (f z) from ⟨hmo.le, hop.le⟩) hmz.le
    exact hop.ne (congrArg f (Subtype.ext (le_antisymm hz'.2 (hn.trans_eq hz.symm))))
  let C : Set S := Subtype.val ⁻¹' K
  have hcomp : IsCompact C := by
    unfold C
    rw [Subtype.isCompact_iff, image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact hK)]
    exact hc
  have hq' : f u ∉ f '' C := by
    rintro ⟨z, hzC, hzu⟩
    exact hqk (show u ∈ C from hf.injective hzu ▸ hzC)
  have hopen : ∀ p ∈ f '' C, p ∈ Icc (f u) (f w) → f '' C ∈ 𝓝 p := by
    rintro _ ⟨z, hzC, rfl⟩ hp
    obtain ⟨v, hvz, hv0⟩ := hloc _ hp
    obtain ⟨a, ha, ha'⟩ := ho z.val hzC (show 0 < z.val from hf.injective hvz ▸ hv0.1)
    apply hf.isOpenMap.image_mem_nhds
    refine Metric.mem_nhds_iff.mpr ⟨a, ha, fun y hy ↦ ha' y y.property ?_⟩
    rwa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] at hy
  obtain ⟨b, hb, hbc, p, hbp, hn⟩ := first_after (hcomp.image hf.continuous) hq'
    (mem_image_of_mem f (show w ∈ C from hck)) hu'.2 hopen
  obtain ⟨z, rfl, hz'⟩ := hloc b hb
  have hzk : z.val ∉ K := fun h ↦ hbc (mem_image_of_mem f (show z ∈ C from h))
  exact hn (no_jump hf (hl z z.property hz' hzk) (hr z z.property hz' hzk) hbp)

private theorem no_embedding (hf : IsOpenEmbedding f) : False := by
  let m : S := ⟨-1, hneg (left_mem_Icc.mpr neg_one_lt_zero.le)⟩
  let o : S := ⟨0, hneg (right_mem_Icc.mpr neg_one_lt_zero.le)⟩
  have hne : f m ≠ f o := fun h ↦ neg_one_lt_zero.ne (congrArg Subtype.val (hf.injective h))
  rcases lt_or_gt_of_ne hne with h | h
  · exact obstruction hδ hneg hK hc ho hk hq hl hr hf rfl rfl h
  · exact obstruction (X := Xᵒᵈ) (m := m) (o := o) hδ hneg hK hc ho hk hq hl hr hf rfl rfl h

/-- Interlacing a compact subset and its complement near the right end of an interval
under the given one-sided hypotheses obstructs a compatible linear order even after
adjoining an arbitrary disjoint summand. -/
theorem sum_not_linearlyOrderable {Y : Type*} [TopologicalSpace Y] :
    ¬∃ o : LinearOrder (S ⊕ Y), @OrderTopology (S ⊕ Y) _ o.toPreorder := by
  rintro ⟨o, ht⟩
  exact @no_embedding S K δ (S ⊕ Y) _ o ht Sum.inl hδ hneg hK hc ho hk hq hl hr .inl

end TopologyByExample.PolishInterlace
