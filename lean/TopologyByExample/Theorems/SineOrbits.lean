/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.BroomOrbits
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.Real.Pi.Bounds
import TopologyByExample.Theorems.RelativeOpenEmbedding

/-!
# Finite orbit decompositions on sine curves

Slide points along the graph by reparametrizing compact subarcs. A motion on
the limiting segment extends to the graph by reparametrizing every monotone
half-wave in the same way.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Real

namespace TopologyByExample.HomeoGroups.SineOrbits

open SineCurves

private structure Shift where
  e : ℝ ≃ₜ ℝ
  lo : e (-1) = -1
  hi : e 1 = 1
  stop : e (sin 1) = sin 1
  floor : e (-2) = -2

namespace Shift

private def rev (f : Shift) : Shift where
  e := f.e.symm
  lo := f.e.symm_apply_eq.mpr f.lo.symm
  hi := f.e.symm_apply_eq.mpr f.hi.symm
  stop := f.e.symm_apply_eq.mpr f.stop.symm
  floor := f.e.symm_apply_eq.mpr f.floor.symm

private theorem increasing (f : Shift) : StrictMono f.e := by
  refine (f.e.continuous.strictMono_of_inj f.e.injective).resolve_right ?_
  intro h
  have hh := h (show (-1 : ℝ) < 1 by norm_num)
  rw [f.lo,f.hi] at hh
  norm_num at hh

private theorem mem (f : Shift) (t : ℝ) : f.e (sin t) ∈ Icc (-1) 1 :=
  ⟨f.lo ▸ f.increasing.monotone (neg_one_le_sin t),
    f.hi ▸ f.increasing.monotone (sin_le_one t)⟩

private def phase (f : Shift) (t : ℝ) :=
  if 0 ≤ cos t then t - arcsin (sin t) + arcsin (f.e (sin t))
  else t + arcsin (sin t) - arcsin (f.e (sin t))

private theorem fixed (f : Shift) {t : ℝ} (ht : f.e (sin t) = sin t) : f.phase t = t := by
  unfold phase
  rw [ht]
  split <;> ring

private theorem continuous_phase (f : Shift) : Continuous f.phase := by
  unfold phase
  apply Continuous.if_le _ _ continuous_const continuous_cos
  · intro t ht
    have hs : f.e (sin t) = sin t := by
      rcases cos_eq_zero_iff_sin_eq.mp ht.symm with h|h
      · rw [h,f.hi]
      · rw [h,f.lo]
    rw [hs]
    ring
  · fun_prop
  · fun_prop

private theorem trig (f : Shift) (t : ℝ) :
    sin (f.phase t) = f.e (sin t) ∧
    cos (f.phase t) = if 0 ≤ cos t then cos (arcsin (f.e (sin t)))
      else -cos (arcsin (f.e (sin t))) := by
  have h : cos (arcsin (sin t)) = |cos t| := by
    rw [cos_arcsin, ← Real.cos_sq',Real.sqrt_sq_eq_abs]
  have h1 := sin_sq_add_cos_sq t
  have h2 := sin_arcsin' (f.mem t)
  have h3 := sin_arcsin' (sin_mem_Icc t)
  unfold phase
  split_ifs with ht
  · rw [abs_of_nonneg ht] at h
    rw [sin_add,cos_add,sin_sub,cos_sub,h,h2,h3]
    constructor
    · linear_combination f.e (sin t) * h1
    · linear_combination cos (arcsin (f.e (sin t))) * h1
  · rw [abs_of_neg (lt_of_not_ge ht)] at h
    rw [sin_sub,cos_sub,sin_add,cos_add,h,h2,h3]
    constructor
    · linear_combination f.e (sin t) * h1
    · linear_combination -cos (arcsin (f.e (sin t))) * h1

private theorem phase_rev (f : Shift) (t : ℝ) : f.rev.phase (f.phase t) = t := by
  have ht : 0 ≤ cos (f.phase t) ↔ 0 ≤ cos t := by
    rw [(f.trig t).2]
    split
    · exact iff_of_true (cos_arcsin_nonneg _) (by assumption)
    next hn =>
      refine iff_of_false ?_ hn
      intro hh
      have he := le_antisymm (neg_nonneg.mp hh) (cos_arcsin_nonneg _)
      have hs := cos_eq_zero_iff_sin_eq.mp he
      rw [sin_arcsin' (f.mem t)] at hs
      apply hn
      apply le_of_eq
      symm
      apply cos_eq_zero_iff_sin_eq.mpr
      exact hs.imp (fun h ↦ f.e.injective (h.trans f.hi.symm))
        (fun h ↦ f.e.injective (h.trans f.lo.symm))
  rw [phase, if_congr ht rfl rfl,(f.trig t).1]
  simp only [rev,Homeomorph.symm_apply_apply]
  unfold phase
  split <;> ring

private theorem phase_mono (f : Shift) : StrictMono f.phase := by
  have h : LeftInverse f.rev.phase f.phase := f.phase_rev
  refine (f.continuous_phase.strictMono_of_inj h.injective).resolve_right ?_
  intro ha
  have hl : 1 < π/2 := by linarith [pi_gt_three]
  have he := ha hl
  rw [f.fixed f.stop, f.fixed (by rw [sin_pi_div_two,f.hi])] at he
  exact (not_lt_of_ge hl.le) he

private def horiz (f : Shift) (x : ℝ) :=
  if x ∈ Ioc (0 : ℝ) 1 then (f.phase x⁻¹)⁻¹ else x

private theorem bound (f : Shift) {x : ℝ} (hx : x ∈ Ioc (0 : ℝ) 1) :
    1 ≤ f.phase x⁻¹ :=
  (f.fixed f.stop).symm.le.trans (f.phase_mono.monotone
    (one_le_inv₀ hx.1 |>.mpr hx.2))

private theorem horiz_mem (f : Shift) {x : ℝ} (hx : x ∈ Ioc (0 : ℝ) 1) :
    f.horiz x ∈ Ioc (0 : ℝ) 1 := by
  rw [horiz,ite_eq_left hx]
  have h := f.bound hx
  exact ⟨inv_pos.mpr (zero_lt_one.trans_le h),inv_le_one_of_one_le₀ h⟩

private theorem horiz_rev (f : Shift) (x : ℝ) : f.rev.horiz (f.horiz x) = x := by
  by_cases hx : x ∈ Ioc (0 : ℝ) 1
  · rw [horiz,ite_eq_left (f.horiz_mem hx),horiz,ite_eq_left hx,inv_inv,phase_rev,inv_inv]
  simp only [horiz,hx,↓reduceIte]

private theorem horiz_mono (f : Shift) : StrictMono f.horiz := by
  intro x y hxy
  by_cases hx : x ∈ Ioc (0 : ℝ) 1
  · by_cases hy : y ∈ Ioc (0 : ℝ) 1
    · rw [horiz,horiz,ite_eq_left hx,ite_eq_left hy]
      exact inv_strictAnti₀ (zero_lt_one.trans_le (f.bound hy))
        (f.phase_mono (inv_strictAnti₀ hx.1 hxy))
    exact (f.horiz_mem hx).2.trans_lt (by
      rw [horiz,ite_eq_right hy]
      exact lt_of_not_ge fun h ↦ hy ⟨hx.1.trans hxy,h⟩)
  · rw [horiz,ite_eq_right hx]
    by_cases hy : y ∈ Ioc (0 : ℝ) 1
    · exact (le_of_not_gt fun h ↦ hx ⟨h,hxy.le.trans hy.2⟩).trans_lt (f.horiz_mem hy).1
    rwa [horiz,ite_eq_right hy]

private def horizontal (f : Shift) : ℝ ≃ₜ ℝ :=
  (show ℝ ≃o ℝ from ⟨⟨f.horiz,f.rev.horiz,f.horiz_rev,f.rev.horiz_rev⟩,
    f.horiz_mono.le_iff_le⟩).toHomeomorph

private theorem hzero (f : Shift) : f.horizontal 0 = 0 := by
  change f.horiz 0 = 0
  simp [horiz]

private theorem hone (f : Shift) : f.horizontal 1 = 1 := by
  change f.horiz 1 = 1
  simp [horiz,f.fixed f.stop]

private def plane (f : Shift) := f.horizontal.prodCongr f.e

private theorem graph_maps (f : Shift) : MapsTo f.plane graph graph := by
  rintro _ ⟨x,hx,rfl⟩
  refine ⟨f.horiz x,f.horiz_mem hx,Prod.ext rfl ?_⟩
  change sin (f.horiz x)⁻¹ = f.e (sin x⁻¹)
  rw [horiz,ite_eq_left hx,inv_inv,(f.trig _).1]


private theorem seg (f : Shift) {a b y : ℝ} (ha : f.e a = a) (hb : f.e b = b)
    (hy : y ∈ Icc a b) : f.e y ∈ Icc a b :=
  ⟨ha.symm.le.trans (f.increasing.monotone hy.1),
    (f.increasing.monotone hy.2).trans hb.le⟩

private theorem closed_maps (f : Shift) : MapsTo f.plane closedSineCurve closedSineCurve := by
  rintro p (hp|⟨hx,hy⟩)
  · exact Or.inl (f.graph_maps hp)
  · exact Or.inr ⟨(congrArg f.horizontal (show p.1 = 0 from hx)).trans f.hzero,
      f.seg f.lo f.hi hy⟩

private theorem warsaw_maps (f : Shift) : MapsTo f.plane warsawCircle warsawCircle := by
  rintro p (hp|((⟨hx,hy⟩|⟨hx,hy⟩)|⟨hx,hy⟩))
  · exact Or.inl (f.closed_maps hp)
  · exact Or.inr (Or.inl (Or.inl ⟨(congrArg f.horizontal (show p.1 = 0 from hx)).trans f.hzero,
      f.seg f.floor f.hi hy⟩))
  · exact Or.inr (Or.inl (Or.inr ⟨⟨f.hzero.symm.le.trans (f.horiz_mono.monotone hx.1),
      (f.horiz_mono.monotone hx.2).trans f.hone.le⟩,
      (congrArg f.e (show p.2 = -2 from hy)).trans f.floor⟩))
  · exact Or.inr (Or.inr ⟨(congrArg f.horizontal (show p.1 = 1 from hx)).trans f.hone,
      f.seg f.floor f.stop hy⟩)

end Shift

private abbrev Pt := ℝ × ℝ

private def Covers (S A : Set Pt) :=
  (Quotient.mk (homeoOrbitSetoid S) '' (Subtype.val ⁻¹' A : Set S)).Finite

variable {S A B : Set (ℝ × ℝ)}

private theorem Covers.mono (h : Covers S A) (hb : B ⊆ A) : Covers S B :=
  Set.Finite.subset h (image_mono (preimage_mono hb))

private theorem Covers.union (h : Covers S A) (k : Covers S B) : Covers S (A ∪ B) := by
  unfold Covers
  rw [preimage_union,image_union]
  exact Set.Finite.union h k

private theorem Covers.finish (h : Covers S A) (ha : S ⊆ A) : FinitelyManyOrbitsSpace S := by
  have ht : (univ : Set (Quotient (homeoOrbitSetoid S))).Finite := by
    refine Set.Finite.subset h ?_
    intro z _
    exact ⟨z.out,ha z.out.property,z.out_eq⟩
  exact ⟨finite_univ_iff.mp ht⟩

private theorem one_orbit (h : ∀ x y : S, x.val ∈ A → y.val ∈ A → ∃ e : S ≃ₜ S, e x = y) :
    Covers S A := by
  apply Set.Subsingleton.finite
  rintro _ ⟨x,hx,rfl⟩ _ ⟨y,hy,rfl⟩
  exact Quotient.sound (h x y hx hy)

private theorem point (S : Set Pt) (a : Pt) : Covers S {a} :=
  one_orbit fun x y hx hy ↦ ⟨Homeomorph.refl _,Subtype.ext
    ((show x.val = a from hx).trans (show y.val = a from hy).symm)⟩

private theorem vertical_open (hs : ∀ f : Shift, MapsTo f.plane S S)
    {k : ℝ} (hk : k = 0 ∨ k = 1) {a b : ℝ}
    (hlo : (-1 : ℝ) ∉ Ioo a b) (hhi : (1 : ℝ) ∉ Ioo a b)
    (hstop : sin 1 ∉ Ioo a b) (hfloor : (-2 : ℝ) ∉ Ioo a b) :
    Covers S ({k} ×ˢ Ioo a b) := by
  refine one_orbit fun x y hx hy ↦ ?_
  obtain ⟨e,he,he'⟩ := move_in_interval hx.2 hy.2
  let f : Shift := ⟨e,he' _ hlo,he' _ hhi,he' _ hstop,he' _ hfloor⟩
  have hf (z : Pt) : z ∈ S ↔ f.plane z ∈ S := by
    refine ⟨fun hz ↦ hs f hz, fun hz ↦ ?_⟩
    have hm : f.plane.symm (f.plane z) ∈ S := hs f.rev hz
    rwa [f.plane.symm_apply_apply] at hm
  refine ⟨f.plane.subtype hf,Subtype.ext (Prod.ext ?_ he)⟩
  change f.horizontal x.val.1 = y.val.1
  rw [show x.val.1 = k from hx.1,show y.val.1 = k from hy.1]
  exact hk.elim (fun h ↦ h.symm ▸ f.hzero) (fun h ↦ h.symm ▸ f.hone)

private theorem vertical (hs : ∀ f : Shift, MapsTo f.plane S S)
    {k : ℝ} (hk : k = 0 ∨ k = 1) : Covers S ({k} ×ˢ Icc (-2) 1) := by
  have h1 := neg_one_le_sin 1
  have h2 := sin_le_one 1
  have ha : Covers S ({k} ×ˢ Ioo (-2) (-1)) := vertical_open hs hk
    (by simp) (by simp) (by simp [not_lt.mpr h1]) (by simp)
  have hb : Covers S ({k} ×ˢ Ioo (-1) (sin 1)) := vertical_open hs hk
    (by simp) (by simp [not_lt.mpr h2]) (by simp) (by norm_num)
  have hc : Covers S ({k} ×ˢ Ioo (sin 1) 1) := vertical_open hs hk
    (by simp [not_lt.mpr h1]) (by simp) (by simp) (by intro h; linarith [h.1])
  refine ((((((ha.union hb).union hc).union (point S (k,-2))).union (point S (k,-1))).union
    (point S (k,sin 1))).union (point S (k,1))).mono ?_
  rintro ⟨x,y⟩ ⟨rfl,hy⟩
  simp only [mem_union,mem_prod,mem_singleton_iff,mem_Ioo,Prod.mk.injEq]
  grind


open RelativeOpenEmbedding

private theorem arc {γ : ℝ → ℝ × ℝ} (hc : ContinuousOn γ (Ioo 0 1))
    (hk : ∀ t ∈ Ioo 0 1, (γ t).1 = t) (hS : MapsTo γ (Ioo 0 1) S)
    (ho : IsOpen (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set S)) : Covers S (γ '' Ioo 0 1) := by
  let U : Set S := Subtype.val ⁻¹' (γ '' Ioo 0 1)
  have hγ (z : U) : z.val.val.1 ∈ Ioo (0 : ℝ) 1 ∧ γ z.val.val.1 = z.val.val := by
    obtain ⟨t,ht,he⟩ := (show z.val.val ∈ γ '' Ioo 0 1 from z.property)
    rw [← he,hk t ht]
    exact ⟨ht,rfl⟩
  let e : U ≃ₜ Ioo (0 : ℝ) 1 := {
    toFun := fun z ↦ ⟨_,(hγ z).1⟩
    invFun := fun z ↦ ⟨⟨γ z.val,hS z.property⟩,⟨z.val,z.property,rfl⟩⟩
    left_inv := fun z ↦ Subtype.ext (Subtype.ext (hγ z).2)
    right_inv := fun z ↦ Subtype.ext (hk _ z.property)
    continuous_toFun := by fun_prop
    continuous_invFun := (hc.domRestrict.subtype_mk _).subtype_mk _ }
  refine one_orbit fun x y hx hy ↦ ?_
  let u := e ⟨x,hx⟩
  let v := e ⟨y,hy⟩
  obtain ⟨a,ha,ha'⟩ := exists_between (lt_min u.property.1 v.property.1)
  obtain ⟨b,hb,hb'⟩ := exists_between (max_lt u.property.2 v.property.2)
  obtain ⟨f,hf,hfix⟩ := move_in_interval
    (show u.val ∈ Ioo a b from ⟨ha'.trans_le (min_le_left ..), (le_max_left ..).trans_lt hb⟩)
    (show v.val ∈ Ioo a b from ⟨ha'.trans_le (min_le_right ..), (le_max_right ..).trans_lt hb⟩)
  have hsub : Icc a b ⊆ Ioo 0 1 := fun _ hz ↦ ⟨ha.trans_le hz.1,hz.2.trans_lt hb'⟩
  have hfsub (t : ℝ) : t ∈ Ioo 0 1 ↔ f t ∈ Ioo 0 1 := by
    by_cases ht : t ∈ Ioo a b
    · have hft : f t ∈ Ioo a b := by
        by_contra hn
        exact hn ((f.injective (hfix _ hn)).symm ▸ ht)
      exact iff_of_true (hsub (Ioo_subset_Icc_self ht)) (hsub (Ioo_subset_Icc_self hft))
    rw [hfix _ ht]
  let g := (e.trans (f.subtype hfsub)).trans e.symm
  have hfixU : BoundaryIdentity g := by
    let K := (Subtype.val : U → S) '' (e ⁻¹' ((Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Icc a b))
    have hK : IsCompact K := by
      apply IsCompact.image _ continuous_subtypeVal
      rw [e.isEmbedding.isCompact_iff,e.surjective.image_preimage,
        IsInducing.subtypeVal.isCompact_iff,image_preimage_eq_of_subset (by
          rw [Subtype.range_coe]; exact hsub)]
      exact isCompact_Icc
    intro z hz
    refine ⟨Kᶜ,hK.isClosed.isOpen_compl.mem_nhds (by rintro ⟨w,_,rfl⟩; exact hz w.property),
      fun p hp ↦ ?_⟩
    have hn : (e p).val ∉ Ioo a b := fun h ↦ hp ⟨p,Ioo_subset_Icc_self h,rfl⟩
    exact congrArg Subtype.val (show g p = p from e.symm_apply_eq.mpr (Subtype.ext (hfix _ hn)))
  have he := isOpenEmbedding_extend ho g.isOpenEmbedding hfixU
  have hsur : Surjective (RelativeOpenEmbedding.extend g) := by
    intro z
    by_cases hz : z ∈ U
    · obtain ⟨w,hw⟩ := g.surjective ⟨z,hz⟩
      exact ⟨w.val,(extend_apply_mem g w).trans (congrArg Subtype.val hw)⟩
    exact ⟨z,extend_apply_notMem g hz⟩
  refine ⟨he.toHomeomorphOfSurjective hsur, (extend_apply_mem g ⟨x,hx⟩).trans ?_⟩
  exact congrArg Subtype.val (show g ⟨x,hx⟩ = ⟨y,hy⟩ from e.symm_apply_eq.mpr (Subtype.ext hf))


private theorem horizontal_cases {p : Pt} (hp : p ∈ warsawCircle) (hx : p.1 ∈ Ioo 0 1) :
    p.2 = sin p.1⁻¹ ∨ p.2 = -2 := by
  rw [WarsawCircle.warsawCircle_eq] at hp
  rcases hp with h|((h|h)|h)
  · exact Or.inl (of_mem_graph h).2
  · exact (hx.1.ne' h.1).elim
  · exact Or.inr h.2
  · exact (hx.2.ne h.1).elim

private theorem graph_piece (hsub : SineCurves.graph ⊆ S) (hs : S ⊆ warsawCircle) :
    Covers S SineCurves.graph := by
  let γ := fun x : ℝ ↦ (x,sin x⁻¹)
  have ho : IsOpen (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set S) := by
    have he : (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set S) =
        {p : S | p.val.1 ∈ Ioo 0 1 ∧ -2 < p.val.2} := by
      ext p
      change p.val ∈ γ '' Ioo 0 1 ↔ _
      constructor
      · rintro ⟨x,hx,h⟩
        change p.val.1 ∈ Ioo 0 1 ∧ -2 < p.val.2
        rw [← h]
        exact ⟨hx,lt_of_lt_of_le (by norm_num) (neg_one_le_sin _)⟩
      rintro ⟨hx,hy⟩
      exact ⟨_,hx,Prod.ext rfl ((horizontal_cases (hs p.property) hx).resolve_right hy.ne').symm⟩
    rw [he]
    exact (isOpen_Ioo.preimage continuous_subtypeVal.fst).inter
      (isOpen_lt continuous_const continuous_subtypeVal.snd)
  have h := arc (γ := γ) (continuousOn_graphMap.mono fun _ h ↦ h.1)
    (fun _ _ ↦ rfl) (fun _ h ↦ hsub (mk_mem_graph ⟨h.1,h.2.le⟩)) ho
  refine (h.union (point S (γ 1))).mono ?_
  rintro _ ⟨x,hx,rfl⟩
  rcases hx.2.eq_or_lt with rfl|hl
  · exact Or.inr rfl
  exact Or.inl ⟨x,⟨hx.1,hl⟩,rfl⟩

private theorem bottom_piece : Covers warsawCircle (Icc 0 1 ×ˢ {-2}) := by
  let γ := fun x : ℝ ↦ (x,(-2 : ℝ))
  have ho : IsOpen (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set warsawCircle) := by
    have he : (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set warsawCircle) =
        {p : WarsawCircle | p.val.1 ∈ Ioo 0 1 ∧ p.val.2 < -1} := by
      ext p
      change p.val ∈ γ '' Ioo 0 1 ↔ _
      constructor
      · rintro ⟨x,hx,h⟩
        change p.val.1 ∈ Ioo 0 1 ∧ p.val.2 < -1
        rw [← h]
        exact ⟨hx,by norm_num [γ]⟩
      rintro ⟨hx,hy⟩
      refine ⟨_,hx,Prod.ext rfl ((horizontal_cases p.property hx).resolve_left ?_).symm⟩
      exact fun he' ↦ (neg_one_le_sin _).not_gt (he' ▸ hy)
    rw [he]
    exact (isOpen_Ioo.preimage continuous_subtypeVal.fst).inter
      (isOpen_lt continuous_subtypeVal.snd continuous_const)
  have h := arc (γ := γ) (by unfold γ; fun_prop) (fun _ _ ↦ rfl)
    (fun _ h ↦ Or.inr (Or.inl (Or.inr ⟨Ioo_subset_Icc_self h,rfl⟩))) ho
  refine ((h.union (point _ (γ 0))).union (point _ (γ 1))).mono ?_
  rintro ⟨x,y⟩ ⟨hx,rfl⟩
  rcases hx.1.eq_or_lt with rfl|hl
  · exact Or.inl (Or.inr rfl)
  rcases hx.2.eq_or_lt with rfl|hr
  · exact Or.inr rfl
  exact Or.inl (Or.inl ⟨x,⟨hl,hr⟩,rfl⟩)


/-- The open graph, its right endpoint and the origin suffice. -/
theorem sine_finitelyManyOrbits : FinitelyManyOrbitsSpace TopologistsSineCurve := by
  have hs : sineCurve ⊆ warsawCircle := by
    rintro _ (rfl|h)
    · exact Or.inl (Or.inr zero_mem_limitSegment)
    exact Or.inl (Or.inl h)
  have hg := graph_piece (subset_insert _ _) hs
  exact ((point _ (0,0)).union hg).finish (fun _ h ↦ h)

/-- Adding the full limit segment still leaves only finitely many orbits. -/
theorem closed_finitelyManyOrbits : FinitelyManyOrbitsSpace ClosedTopologistsSineCurve := by
  have hg := graph_piece (S := closedSineCurve) subset_union_left subset_union_left
  refine (hg.union (vertical Shift.closed_maps (Or.inl rfl))).finish ?_
  rintro p (h|h)
  · exact Or.inl h
  exact Or.inr ⟨h.1,(show (-2 : ℝ) ≤ -1 by norm_num).trans h.2.1,h.2.2⟩

/-- The Warsaw circle has finitely many homeomorphism orbits. -/
theorem warsaw_finitelyManyOrbits : FinitelyManyOrbitsSpace WarsawCircle := by
  have hg := graph_piece (S := warsawCircle) (fun _ h ↦ Or.inl (Or.inl h)) le_rfl
  have hl := vertical Shift.warsaw_maps (Or.inl rfl)
  have hr := vertical Shift.warsaw_maps (Or.inr rfl)
  refine (hg.union ((hl.union bottom_piece).union hr)).finish ?_
  rw [WarsawCircle.warsawCircle_eq]
  rintro p (h|((h|h)|h))
  · exact Or.inl h
  · exact Or.inr (Or.inl (Or.inl h))
  · exact Or.inr (Or.inl (Or.inr h))
  exact Or.inr (Or.inr ⟨h.1,h.2.1,h.2.2.trans (sin_le_one _)⟩)

end TopologyByExample.HomeoGroups.SineOrbits
