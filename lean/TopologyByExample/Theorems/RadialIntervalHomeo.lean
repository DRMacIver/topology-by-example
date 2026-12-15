/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# The radial interval topology has a compact-open topological homeomorphism group

This module proves `TopologyByExample.radialInterval_compactOpenHomeoGroup`: both composition and
inversion are continuous on `Homeo(RadialInterval)` in the compact-open topology.

The proof uses three structural facts about `RadialInterval`:
1. Every compact subset meets only finitely many open rays `openRay u` (`‖u‖ = 1`).
2. Every autohomeomorphism fixes the origin (the unique point without a countable neighbourhood
   base) and permutes the open rays.
3. Locking a single point of each ray met by a compact set into its target open ray locks the ray
   permutation and reduces both composition and inversion continuity to compact subsets of `[0, ∞)`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Complex

namespace TopologyByExample

namespace RadialIntervalHomeo

open RadialInterval

/-- The origin of `RadialInterval`. -/
private def origin : RadialInterval := toRI 0

/-- Unit vectors in `ℂ`, indexing the open rays from the origin. -/
private abbrev UnitDir : Type := {u : ℂ // ‖u‖ = 1}

/-- The ray map `t ↦ t • u` for a unit vector `u`. -/
private def rayMap (u : UnitDir) (t : ℝ) : RadialInterval := lineMap u.val t

private lemma u_ne_zero (u : UnitDir) : u.val ≠ 0 := by
  intro h; have := u.property; rw [h, norm_zero] at this; norm_num at this

private lemma continuous_rayMap (u : UnitDir) : Continuous (rayMap u) :=
  continuous_lineMap (u_ne_zero u)

private lemma rayMap_zero (u : UnitDir) : rayMap u 0 = origin := by
  simp [rayMap, lineMap, origin]

private lemma rayMap_injective (u : UnitDir) : Function.Injective (rayMap u) := by
  intro s t h
  have h' : (s : ℂ) * u.val = (t : ℂ) * u.val := toRI.injective h
  exact Complex.ofReal_injective (mul_right_cancel₀ (u_ne_zero u) h')

/-- The open ray `(0, ∞) · u`. -/
private def openRay (u : UnitDir) : Set RadialInterval := rayMap u '' Ioi 0

/-- The closed ray `[0, ∞) · u`. -/
private def closedRay (u : UnitDir) : Set RadialInterval := rayMap u '' Ici 0

private lemma origin_notMem_openRay (u : UnitDir) : origin ∉ openRay u := by
  rintro ⟨t, ht, h⟩
  have h' : (t : ℂ) * u.val = 0 := toRI.injective h
  rcases mul_eq_zero.mp h' with ht0 | hu0
  · linarith [Complex.ofReal_eq_zero.mp ht0, show (0 : ℝ) < t from ht]
  · exact u_ne_zero u hu0

private lemma openRay_subset_closedRay (u : UnitDir) : openRay u ⊆ closedRay u :=
  image_mono Ioi_subset_Ici_self

private lemma closedRay_eq_insert (u : UnitDir) : closedRay u = insert origin (openRay u) := by
  ext x
  simp only [closedRay, openRay, mem_image, mem_Ici, mem_insert_iff, mem_Ioi]
  constructor
  · rintro ⟨t, ht, rfl⟩
    rcases eq_or_lt_of_le ht with rfl | hpos
    · exact Or.inl (rayMap_zero u)
    · exact Or.inr ⟨t, hpos, rfl⟩
  · rintro (rfl | ⟨t, ht, rfl⟩)
    · exact ⟨0, le_rfl, rayMap_zero u⟩
    · exact ⟨t, ht.le, rfl⟩

private noncomputable def unitDirOf {v : ℂ} (hv : v ≠ 0) : UnitDir :=
  ⟨(‖v‖⁻¹ : ℝ) • v, by
    have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv
    simp [Complex.real_smul, Complex.norm_real, inv_mul_cancel₀ hpos.ne']⟩

private lemma eq_norm_mul_unitDirOf {v : ℂ} (hv : v ≠ 0) :
    v = (‖v‖ : ℂ) * (unitDirOf hv).val := by
  have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv
  change v = (‖v‖ : ℂ) * ((‖v‖⁻¹ : ℝ) • v)
  rw [Complex.real_smul, ← mul_assoc, ← Complex.ofReal_mul, mul_inv_cancel₀ hpos.ne',
    Complex.ofReal_one, one_mul]

private lemma lineMap_eq_rayMap_pos {v : ℂ} (hv : v ≠ 0) (t : ℝ) :
    lineMap v t = rayMap (unitDirOf hv) (t * ‖v‖) := by
  apply toRI.symm.injective
  change (t : ℂ) * v = ((t * ‖v‖ : ℝ) : ℂ) * (unitDirOf hv).val
  rw [Complex.ofReal_mul, mul_assoc, ← eq_norm_mul_unitDirOf hv]

private lemma lineMap_eq_rayMap_neg {v : ℂ} (hv : v ≠ 0) (t : ℝ) :
    lineMap v t = rayMap ⟨-(unitDirOf hv).val, by simp [(unitDirOf hv).property]⟩ (-(t * ‖v‖)) := by
  apply toRI.symm.injective
  change (t : ℂ) * v = ((-(t * ‖v‖) : ℝ) : ℂ) * (-(unitDirOf hv).val)
  rw [Complex.ofReal_neg, Complex.ofReal_mul, neg_mul_neg, mul_assoc, ← eq_norm_mul_unitDirOf hv]

private lemma exists_unitDir_of_ne_origin {x : RadialInterval} (hx : x ≠ origin) :
    ∃ u : UnitDir, x ∈ openRay u := by
  let z : ℂ := toRI.symm x
  have hz : z ≠ 0 := fun h ↦ hx (by simpa [z, origin] using congrArg toRI h)
  have hpos : 0 < ‖z‖ := norm_pos_iff.mpr hz
  refine ⟨unitDirOf hz, ‖z‖, hpos, ?_⟩
  apply toRI.symm.injective
  change (‖z‖ : ℂ) * (unitDirOf hz).val = z
  exact (eq_norm_mul_unitDirOf hz).symm

private lemma openRay_disjoint {u v : UnitDir} (hne : u ≠ v) :
    Disjoint (openRay u) (openRay v) := by
  rw [Set.disjoint_left]
  rintro x ⟨s, hs, rfl⟩ ⟨t, ht, hst⟩
  have heq : (t : ℂ) * v.val = (s : ℂ) * u.val := toRI.injective hst
  have hnorm : t = s := by
    have h1 := congrArg norm heq
    simp only [norm_mul, Complex.norm_real, Real.norm_of_nonneg (le_of_lt ht),
      Real.norm_of_nonneg (le_of_lt hs), u.property, v.property, mul_one] at h1
    exact h1
  subst hnorm
  have hpos : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hs)
  exact hne (Subtype.ext (mul_left_cancel₀ hpos heq).symm)

private lemma preimage_lineMap_openRay {v : ℂ} (hv : v ≠ 0) (u : UnitDir) :
    (lineMap v ⁻¹' openRay u = Ioi 0 ∧ v = (‖v‖ : ℂ) * u.val) ∨
    (lineMap v ⁻¹' openRay u = Iio 0 ∧ v = -(‖v‖ : ℂ) * u.val) ∨
    lineMap v ⁻¹' openRay u = ∅ := by
  have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv
  let w : UnitDir := unitDirOf hv
  have hv_eq : v = (‖v‖ : ℂ) * w.val := eq_norm_mul_unitDirOf hv
  by_cases hwu : w = u
  · left
    refine ⟨?_, hv_eq.trans (by rw [hwu])⟩
    ext t
    simp only [mem_preimage, openRay, mem_image, mem_Ioi, lineMap, rayMap]
    constructor
    · rintro ⟨s, hs, hst⟩
      have heq : (s : ℂ) * u.val = (t : ℂ) * ((‖v‖ : ℂ) * u.val) :=
        (toRI.injective hst).trans (by rw [← hwu, ← hv_eq])
      have hreal : s = t * ‖v‖ :=
        Complex.ofReal_injective (mul_right_cancel₀ (u_ne_zero u) (by
          rw [heq, Complex.ofReal_mul, mul_assoc]))
      nlinarith [show (0 : ℝ) < s from hs]
    · intro ht
      refine ⟨t * ‖v‖, mul_pos ht hpos, ?_⟩
      apply toRI.symm.injective
      change ((t * ‖v‖ : ℝ) : ℂ) * u.val = (t : ℂ) * v
      calc ((t * ‖v‖ : ℝ) : ℂ) * u.val = (t : ℂ) * ((‖v‖ : ℂ) * w.val) := by
            rw [hwu, Complex.ofReal_mul, mul_assoc]
        _ = (t : ℂ) * v := by rw [← hv_eq]
  · by_cases hwu' : w.val = -u.val
    · right; left
      refine ⟨?_, hv_eq.trans (by rw [hwu']; ring)⟩
      ext t
      simp only [mem_preimage, openRay, mem_image, mem_Ioi, mem_Iio, lineMap, rayMap]
      constructor
      · rintro ⟨s, hs, hst⟩
        have heq : (s : ℂ) * u.val = (t : ℂ) * ((‖v‖ : ℂ) * (-u.val)) :=
          (toRI.injective hst).trans (by rw [← hwu', ← hv_eq])
        have hreal : s = -(t * ‖v‖) :=
          Complex.ofReal_injective (mul_right_cancel₀ (u_ne_zero u) (by
            rw [heq, Complex.ofReal_neg, Complex.ofReal_mul]; ring))
        nlinarith [show (0 : ℝ) < s from hs]
      · intro ht
        refine ⟨-(t * ‖v‖), neg_pos.mpr (mul_neg_of_neg_of_pos ht hpos), ?_⟩
        apply toRI.symm.injective
        change ((-(t * ‖v‖) : ℝ) : ℂ) * u.val = (t : ℂ) * v
        calc ((-(t * ‖v‖) : ℝ) : ℂ) * u.val = (t : ℂ) * ((‖v‖ : ℂ) * w.val) := by
              rw [hwu', Complex.ofReal_neg, Complex.ofReal_mul]; ring
          _ = (t : ℂ) * v := by rw [← hv_eq]
    · right; right
      ext t
      simp only [mem_preimage, mem_empty_iff_false, iff_false]
      rintro ⟨s, hs, hst⟩
      have heq : (s : ℂ) * u.val = (t : ℂ) * ((‖v‖ : ℂ) * w.val) := by
        rw [← hv_eq]; exact toRI.injective hst
      have htne : t ≠ 0 := by
        rintro rfl
        simp only [Complex.ofReal_zero, zero_mul] at heq
        rcases mul_eq_zero.mp heq with hs0 | hu0
        · linarith [Complex.ofReal_eq_zero.mp hs0, show (0 : ℝ) < s from hs]
        · exact u_ne_zero u hu0
      have hnorm : s = |t| * ‖v‖ := by
        have h1 := congrArg norm heq
        simp only [norm_mul, Complex.norm_real, Real.norm_of_nonneg (le_of_lt hs),
          Real.norm_eq_abs, u.property, w.property, mul_one, abs_of_pos hpos] at h1
        exact h1
      rcases lt_or_gt_of_ne htne with htneg | htpos
      · have hs' : s = -t * ‖v‖ := by rw [hnorm, abs_of_neg htneg]
        rw [hs', Complex.ofReal_mul, Complex.ofReal_neg] at heq
        have hmul : ((t : ℂ) * (‖v‖ : ℂ)) ≠ 0 := mul_ne_zero (Complex.ofReal_ne_zero.mpr htne)
          (Complex.ofReal_ne_zero.mpr hpos.ne')
        have hneg : -u.val = w.val := mul_left_cancel₀ hmul (by
          calc (t : ℂ) * (‖v‖ : ℂ) * (-u.val) = -(t : ℂ) * (‖v‖ : ℂ) * u.val := by ring
            _ = (t : ℂ) * ((‖v‖ : ℂ) * w.val) := heq
            _ = (t : ℂ) * (‖v‖ : ℂ) * w.val := by ring)
        exact hwu' hneg.symm
      · have hs' : s = t * ‖v‖ := by rw [hnorm, abs_of_pos htpos]
        rw [hs', Complex.ofReal_mul] at heq
        have hmul : ((t : ℂ) * (‖v‖ : ℂ)) ≠ 0 := mul_ne_zero (Complex.ofReal_ne_zero.mpr htne)
          (Complex.ofReal_ne_zero.mpr hpos.ne')
        have hpos_eq : u.val = w.val := mul_left_cancel₀ hmul (by
          calc (t : ℂ) * (‖v‖ : ℂ) * u.val = (t : ℂ) * ((‖v‖ : ℂ) * w.val) := heq
            _ = (t : ℂ) * (‖v‖ : ℂ) * w.val := by ring)
        exact hwu (Subtype.ext hpos_eq.symm)

private lemma isOpen_openRay (u : UnitDir) : IsOpen (openRay u) := by
  rw [RadialInterval.isOpen_iff]
  intro v hv
  rcases preimage_lineMap_openRay hv u with ⟨h, _⟩ | ⟨h, _⟩ | h <;> rw [h]
  · exact isOpen_Ioi
  · exact isOpen_Iio
  · exact isOpen_empty

private lemma isClosed_closedRay (u : UnitDir) : IsClosed (closedRay u) := by
  rw [← isOpen_compl_iff, RadialInterval.isOpen_iff]
  intro v hv
  rw [preimage_compl, isOpen_compl_iff]
  have hpre : lineMap v ⁻¹' closedRay u = insert 0 (lineMap v ⁻¹' openRay u) := by
    rw [closedRay_eq_insert, insert_eq, preimage_union]
    ext t
    simp only [mem_union, mem_preimage, mem_singleton_iff, mem_insert_iff, lineMap, origin]
    constructor
    · rintro (h | h)
      · left
        have h' : (t : ℂ) * v = 0 := toRI.injective h
        exact Complex.ofReal_eq_zero.mp ((mul_eq_zero.mp h').resolve_right hv)
      · exact Or.inr h
    · rintro (rfl | h)
      · left; simp
      · exact Or.inr h
  rw [hpre]
  rcases preimage_lineMap_openRay hv u with ⟨h, _⟩ | ⟨h, _⟩ | h <;> rw [h]
  · have : insert (0 : ℝ) (Ioi 0) = Ici 0 := by ext x; simp [le_iff_eq_or_lt, eq_comm]
    rw [this]; exact isClosed_Ici
  · have : insert (0 : ℝ) (Iio 0) = Iic 0 := by ext x; simp [le_iff_eq_or_lt]
    rw [this]; exact isClosed_Iic
  · simp

private lemma isConnected_openRay (u : UnitDir) : IsConnected (openRay u) :=
  isConnected_Ioi.image (rayMap u) (continuous_rayMap u).continuousOn

private lemma isOpenEmbedding_rayMap_Ioi (u : UnitDir) :
    IsOpenEmbedding (fun t : Ioi (0 : ℝ) ↦ rayMap u t.val) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    ((continuous_rayMap u).comp continuous_subtypeVal)
    (fun s t h ↦ Subtype.ext (rayMap_injective u h)) ?_
  intro U hUo
  rw [RadialInterval.isOpen_iff]
  intro v hv
  have hsub : (fun t : Ioi (0 : ℝ) ↦ rayMap u t.val) '' U ⊆ openRay u := by
    rintro _ ⟨t, _, rfl⟩; exact ⟨t.val, t.property, rfl⟩
  rcases preimage_lineMap_openRay hv u with ⟨_, hveq⟩ | ⟨_, hveq⟩ | hempty
  · obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hUo
    have hpre : lineMap v ⁻¹' ((fun t : Ioi (0 : ℝ) ↦ rayMap u t.val) '' U) =
        Ioi (0 : ℝ) ∩ (fun t : ℝ ↦ t * ‖v‖) ⁻¹' W := by
      have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv
      ext t
      simp only [mem_preimage, mem_image, mem_inter_iff, mem_Ioi]
      constructor
      · rintro ⟨⟨s, hs⟩, hsU, hst⟩
        have heq : (s : ℂ) * u.val = (t : ℂ) * ((‖v‖ : ℂ) * u.val) := by
          rw [← hveq]; exact toRI.injective hst
        have hs_eq : s = t * ‖v‖ :=
          Complex.ofReal_injective (mul_right_cancel₀ (u_ne_zero u) (by
            rw [heq, Complex.ofReal_mul, mul_assoc]))
        have htpos : 0 < t := by nlinarith [show (0 : ℝ) < s from hs]
        have hsW : s ∈ W := by rw [← hWU] at hsU; exact hsU
        exact ⟨htpos, hs_eq ▸ hsW⟩
      · rintro ⟨htpos, htW⟩
        have hspos : 0 < t * ‖v‖ := mul_pos htpos hpos
        refine ⟨⟨t * ‖v‖, hspos⟩, ?_, ?_⟩
        · rw [← hWU]; exact htW
        · apply toRI.symm.injective
          change ((t * ‖v‖ : ℝ) : ℂ) * u.val = (t : ℂ) * v
          calc ((t * ‖v‖ : ℝ) : ℂ) * u.val = (t : ℂ) * ((‖v‖ : ℂ) * u.val) := by
                rw [Complex.ofReal_mul, mul_assoc]
            _ = (t : ℂ) * v := by rw [← hveq]
    rw [hpre]
    exact isOpen_Ioi.inter (hWo.preimage (continuous_id.mul continuous_const))
  · obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hUo
    have hpre : lineMap v ⁻¹' ((fun t : Ioi (0 : ℝ) ↦ rayMap u t.val) '' U) =
        Iio (0 : ℝ) ∩ (fun t : ℝ ↦ -(t * ‖v‖)) ⁻¹' W := by
      have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv
      ext t
      simp only [mem_preimage, mem_image, mem_inter_iff, mem_Iio]
      constructor
      · rintro ⟨⟨s, hs⟩, hsU, hst⟩
        have heq : (s : ℂ) * u.val = (t : ℂ) * (-(‖v‖ : ℂ) * u.val) := by
          rw [← hveq]; exact toRI.injective hst
        have hs_eq : s = -(t * ‖v‖) :=
          Complex.ofReal_injective (mul_right_cancel₀ (u_ne_zero u) (by
            rw [heq, Complex.ofReal_neg, Complex.ofReal_mul]; ring))
        have htneg : t < 0 := by nlinarith [show (0 : ℝ) < s from hs]
        have hsW : s ∈ W := by rw [← hWU] at hsU; exact hsU
        exact ⟨htneg, hs_eq ▸ hsW⟩
      · rintro ⟨htneg, htW⟩
        have hspos : 0 < -(t * ‖v‖) := by nlinarith
        refine ⟨⟨-(t * ‖v‖), hspos⟩, ?_, ?_⟩
        · rw [← hWU]; exact htW
        · apply toRI.symm.injective
          change ((-(t * ‖v‖) : ℝ) : ℂ) * u.val = (t : ℂ) * v
          calc ((-(t * ‖v‖) : ℝ) : ℂ) * u.val = (t : ℂ) * (-(‖v‖ : ℂ) * u.val) := by
                rw [Complex.ofReal_neg, Complex.ofReal_mul]; ring
            _ = (t : ℂ) * v := by rw [← hveq]
    rw [hpre]
    exact isOpen_Iio.inter (hWo.preimage (continuous_id.mul continuous_const).neg)
  · have : lineMap v ⁻¹' ((fun t : Ioi (0 : ℝ) ↦ rayMap u t.val) '' U) = ∅ :=
      subset_empty_iff.mp ((preimage_mono hsub).trans hempty.subset)
    rw [this]; exact isOpen_empty

private lemma isClosedEmbedding_rayMap_Ici (u : UnitDir) :
    IsClosedEmbedding (fun t : Ici (0 : ℝ) ↦ rayMap u t.val) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    ((continuous_rayMap u).comp continuous_subtypeVal)
    (fun s t h ↦ Subtype.ext (rayMap_injective u h)) ?_
  intro F hFc
  rw [← isOpen_compl_iff, RadialInterval.isOpen_iff]
  intro v hv
  rw [preimage_compl, isOpen_compl_iff]
  have hsub : (fun t : Ici (0 : ℝ) ↦ rayMap u t.val) '' F ⊆ closedRay u := by
    rintro _ ⟨t, _, rfl⟩; exact ⟨t.val, t.property, rfl⟩
  obtain ⟨C, hCc, hCF⟩ := isClosed_induced_iff.mp hFc
  have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv
  rcases preimage_lineMap_openRay hv u with ⟨_, hveq⟩ | ⟨_, hveq⟩ | hempty
  · have hpre : lineMap v ⁻¹' ((fun t : Ici (0 : ℝ) ↦ rayMap u t.val) '' F) =
        Ici (0 : ℝ) ∩ (fun t : ℝ ↦ t * ‖v‖) ⁻¹' C := by
      ext t
      simp only [mem_preimage, mem_image, mem_inter_iff, mem_Ici]
      constructor
      · rintro ⟨⟨s, hs⟩, hsF, hst⟩
        have heq : (s : ℂ) * u.val = (t : ℂ) * ((‖v‖ : ℂ) * u.val) := by
          rw [← hveq]; exact toRI.injective hst
        have hs_eq : s = t * ‖v‖ :=
          Complex.ofReal_injective (mul_right_cancel₀ (u_ne_zero u) (by
            rw [heq, Complex.ofReal_mul, mul_assoc]))
        have ht0 : 0 ≤ t := by nlinarith [show (0 : ℝ) ≤ s from hs]
        have hsC : s ∈ C := by rw [← hCF] at hsF; exact hsF
        exact ⟨ht0, hs_eq ▸ hsC⟩
      · rintro ⟨ht0, htC⟩
        refine ⟨⟨t * ‖v‖, mul_nonneg ht0 hpos.le⟩, ?_, ?_⟩
        · rw [← hCF]; exact htC
        · apply toRI.symm.injective
          change ((t * ‖v‖ : ℝ) : ℂ) * u.val = (t : ℂ) * v
          calc ((t * ‖v‖ : ℝ) : ℂ) * u.val = (t : ℂ) * ((‖v‖ : ℂ) * u.val) := by
                rw [Complex.ofReal_mul, mul_assoc]
            _ = (t : ℂ) * v := by rw [← hveq]
    rw [hpre]
    exact isClosed_Ici.inter (hCc.preimage (continuous_id.mul continuous_const))
  · have hpre : lineMap v ⁻¹' ((fun t : Ici (0 : ℝ) ↦ rayMap u t.val) '' F) =
        Iic (0 : ℝ) ∩ (fun t : ℝ ↦ -(t * ‖v‖)) ⁻¹' C := by
      ext t
      simp only [mem_preimage, mem_image, mem_inter_iff, mem_Iic]
      constructor
      · rintro ⟨⟨s, hs⟩, hsF, hst⟩
        have heq : (s : ℂ) * u.val = (t : ℂ) * (-(‖v‖ : ℂ) * u.val) := by
          rw [← hveq]; exact toRI.injective hst
        have hs_eq : s = -(t * ‖v‖) :=
          Complex.ofReal_injective (mul_right_cancel₀ (u_ne_zero u) (by
            rw [heq, Complex.ofReal_neg, Complex.ofReal_mul]; ring))
        have ht0 : t ≤ 0 := by nlinarith [show (0 : ℝ) ≤ s from hs, hpos]
        have hsC : s ∈ C := by rw [← hCF] at hsF; exact hsF
        exact ⟨ht0, hs_eq ▸ hsC⟩
      · rintro ⟨ht0, htC⟩
        refine ⟨⟨-(t * ‖v‖), neg_nonneg.mpr (mul_nonpos_of_nonpos_of_nonneg ht0 hpos.le)⟩, ?_, ?_⟩
        · rw [← hCF]; exact htC
        · apply toRI.symm.injective
          change ((-(t * ‖v‖) : ℝ) : ℂ) * u.val = (t : ℂ) * v
          calc ((-(t * ‖v‖) : ℝ) : ℂ) * u.val = (t : ℂ) * (-(‖v‖ : ℂ) * u.val) := by
                rw [Complex.ofReal_neg, Complex.ofReal_mul]; ring
            _ = (t : ℂ) * v := by rw [← hveq]
    rw [hpre]
    exact isClosed_Iic.inter (hCc.preimage (continuous_id.mul continuous_const).neg)
  · have hsub0 : lineMap v ⁻¹' ((fun t : Ici (0 : ℝ) ↦ rayMap u t.val) '' F) ⊆ {0} := by
      intro t ht
      have hcl : lineMap v t ∈ closedRay u := hsub ht
      rw [closedRay_eq_insert] at hcl
      rcases hcl with h0 | hopen
      · have h' : (t : ℂ) * v = 0 := toRI.injective h0
        exact Complex.ofReal_eq_zero.mp ((mul_eq_zero.mp h').resolve_right hv)
      · exact (Set.eq_empty_iff_forall_notMem.mp hempty t hopen).elim
    exact ((finite_singleton 0).subset hsub0).isClosed

/-- Every autohomeomorphism of `RadialInterval` fixes the origin. -/
private lemma homeo_fix_origin (h : RadialInterval ≃ₜ RadialInterval) : h origin = origin := by
  by_contra hne
  have hfc_ne : ∀ x : RadialInterval, x ≠ origin → (𝓝 x).IsCountablyGenerated := by
    intro x hx
    obtain ⟨u, t, ht, rfl⟩ := exists_unitDir_of_ne_origin hx
    have hopen := isOpenEmbedding_rayMap_Ioi u
    have hmap := hopen.map_nhds_eq ⟨t, ht⟩
    rw [← hmap]
    infer_instance
  have hfc_orig : (𝓝 origin).IsCountablyGenerated := by
    have h1 : (𝓝 (h origin)).IsCountablyGenerated := hfc_ne (h origin) hne
    have hmap : Filter.map h.symm (𝓝 (h origin)) = 𝓝 origin := by
      have := h.symm.map_nhds_eq (h origin)
      rwa [Homeomorph.symm_apply_apply] at this
    rw [← hmap]
    infer_instance
  have hfc : FirstCountableTopology RadialInterval := by
    refine ⟨fun x ↦ ?_⟩
    by_cases hx : x = origin
    · exact hx ▸ hfc_orig
    · exact hfc_ne x hx
  exact RadialInterval.not_firstCountableTopology hfc

/-- Every autohomeomorphism of `RadialInterval` permutes the open rays. -/
private lemma homeo_image_openRay (h : RadialInterval ≃ₜ RadialInterval) (u : UnitDir) :
    ∃ v : UnitDir, h '' openRay u = openRay v := by
  have hxne : h (rayMap u 1) ≠ origin := by
    intro heq
    have := h.injective (heq.trans (homeo_fix_origin h).symm)
    exact origin_notMem_openRay u ⟨1, zero_lt_one, this⟩
  obtain ⟨v, hv⟩ := exists_unitDir_of_ne_origin hxne
  refine ⟨v, subset_antisymm ?_ ?_⟩
  · have hconn : IsConnected (h '' openRay u) :=
      (isConnected_openRay u).image h h.continuous.continuousOn
    have hcl : IsOpen (⋃ w : {w : UnitDir // w ≠ v}, openRay w.val) :=
      isOpen_iUnion fun w ↦ isOpen_openRay w.val
    have hcov : h '' openRay u ⊆ openRay v ∪ ⋃ w : {w : UnitDir // w ≠ v}, openRay w.val := by
      rintro y ⟨x, hx, rfl⟩
      have hyne : h x ≠ origin := fun heq ↦
        origin_notMem_openRay u (h.injective (heq.trans (homeo_fix_origin h).symm) ▸ hx)
      obtain ⟨w, hw⟩ := exists_unitDir_of_ne_origin hyne
      by_cases hwv : w = v
      · exact Or.inl (hwv ▸ hw)
      · exact Or.inr (mem_iUnion.mpr ⟨⟨w, hwv⟩, hw⟩)
    have hdisj : Disjoint (openRay v) (⋃ w : {w : UnitDir // w ≠ v}, openRay w.val) := by
      rw [disjoint_iUnion_right]
      intro w
      exact openRay_disjoint w.property.symm
    rcases hconn.isPreconnected.subset_or_subset (isOpen_openRay v) hcl hdisj
        hcov with hsub | hsub
    · exact hsub
    · exfalso
      have hmem := hsub ⟨rayMap u 1, ⟨1, zero_lt_one, rfl⟩, rfl⟩
      exact Set.disjoint_left.mp hdisj hv hmem
  · have hconn : IsConnected (h.symm '' openRay v) :=
      (isConnected_openRay v).image h.symm h.symm.continuous.continuousOn
    have hcl : IsOpen (⋃ w : {w : UnitDir // w ≠ u}, openRay w.val) :=
      isOpen_iUnion fun w ↦ isOpen_openRay w.val
    have hcov : h.symm '' openRay v ⊆ openRay u ∪ ⋃ w : {w : UnitDir // w ≠ u}, openRay w.val := by
      rintro y ⟨x, hx, rfl⟩
      have hyne : h.symm x ≠ origin := fun heq ↦
        origin_notMem_openRay v (h.symm.injective (heq.trans (homeo_fix_origin h.symm).symm) ▸ hx)
      obtain ⟨w, hw⟩ := exists_unitDir_of_ne_origin hyne
      by_cases hwu : w = u
      · exact Or.inl (hwu ▸ hw)
      · exact Or.inr (mem_iUnion.mpr ⟨⟨w, hwu⟩, hw⟩)
    have hdisj : Disjoint (openRay u) (⋃ w : {w : UnitDir // w ≠ u}, openRay w.val) := by
      rw [disjoint_iUnion_right]
      intro w
      exact openRay_disjoint w.property.symm
    have hsub : h.symm '' openRay v ⊆ openRay u := by
      rcases hconn.isPreconnected.subset_or_subset (isOpen_openRay u) hcl hdisj
          hcov with h1 | h2
      · exact h1
      · exfalso
        have hmem : rayMap u 1 ∈ h.symm '' openRay v := ⟨h (rayMap u 1), hv, h.symm_apply_apply _⟩
        exact Set.disjoint_left.mp hdisj ⟨1, zero_lt_one, rfl⟩ (h2 hmem)
    intro y hy
    exact ⟨h.symm y, hsub ⟨y, hy, rfl⟩, h.apply_symm_apply y⟩

/-- If `h` sends one point of `openRay u` into `openRay v`, then `h '' openRay u = openRay v`. -/
private lemma homeo_image_openRay_eq {h : RadialInterval ≃ₜ RadialInterval} {u v : UnitDir}
    {x : RadialInterval} (hx : x ∈ openRay u) (hhx : h x ∈ openRay v) :
    h '' openRay u = openRay v := by
  obtain ⟨w, hw⟩ := homeo_image_openRay h u
  have hmem : h x ∈ openRay w := hw ▸ mem_image_of_mem h hx
  have hwv : w = v := by
    by_contra hne
    exact Set.disjoint_left.mp (openRay_disjoint hne) hmem hhx
  exact hwv ▸ hw

private lemma homeo_image_closedRay_eq {h : RadialInterval ≃ₜ RadialInterval} {u v : UnitDir}
    (hopen : h '' openRay u = openRay v) : h '' closedRay u = closedRay v := by
  rw [closedRay_eq_insert, closedRay_eq_insert, image_insert_eq, homeo_fix_origin, hopen]

/-- Every compact subset of `RadialInterval` meets only finitely many open rays. -/
private lemma isCompact_finite_rays {K : Set RadialInterval} (hK : IsCompact K) :
    {u : UnitDir | (K ∩ openRay u).Nonempty}.Finite := by
  by_contra hinf
  have hinf' : {u : UnitDir | (K ∩ openRay u).Nonempty}.Infinite := hinf
  have : Infinite {u : UnitDir | (K ∩ openRay u).Nonempty} := hinf'.to_subtype
  let emb := Infinite.natEmbedding {u : UnitDir | (K ∩ openRay u).Nonempty}
  let u : ℕ → UnitDir := fun n ↦ (emb n).val
  have hu_inj : Function.Injective u := Subtype.val_injective.comp emb.injective
  have hu_mem : ∀ n, (K ∩ openRay (u n)).Nonempty := fun n ↦ (emb n).property
  choose x hxK hxu using fun n ↦ hu_mem n
  have hx_inj : Function.Injective x := fun m n hmn ↦ by
    by_contra hne
    exact Set.disjoint_left.mp (openRay_disjoint (hu_inj.ne hne)) (hxu m) (hmn ▸ hxu n)
  -- Every subset of `range x` is closed in `RadialInterval` (meets each line in at most 2 points).
  have hclosed_sub : ∀ A ⊆ range x, IsClosed A := by
    intro A hA
    rw [← isOpen_compl_iff, RadialInterval.isOpen_iff]
    intro v hv
    rw [preimage_compl, isOpen_compl_iff]
    have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv
    let w : UnitDir := ⟨(‖v‖⁻¹ : ℝ) • v, by
      simp [Complex.real_smul, Complex.norm_real, inv_mul_cancel₀ hpos.ne']⟩
    let w' : UnitDir := ⟨-w.val, by simp [w.property]⟩
    have hfin : (lineMap v ⁻¹' range x).Finite := by
      have hsub : lineMap v ⁻¹' range x ⊆
          (lineMap v ⁻¹' (range x ∩ openRay w)) ∪ (lineMap v ⁻¹' (range x ∩ openRay w')) := by
        intro t ht
        obtain ⟨n, hn⟩ := ht
        have htn0 : t ≠ 0 := by
          rintro rfl
          have h0 : x n = origin := by simpa [lineMap, origin] using hn
          exact origin_notMem_openRay (u n) (h0 ▸ hxu n)
        have hveq : v = (‖v‖ : ℂ) * (unitDirOf hv).val := eq_norm_mul_unitDirOf hv
        have hw_eq : w = unitDirOf hv := Subtype.ext rfl
        rw [← hw_eq] at hveq
        rcases lt_or_gt_of_ne htn0 with htneg | htpos
        · right
          refine ⟨⟨n, hn⟩, -(t * ‖v‖), neg_pos.mpr (mul_neg_of_neg_of_pos htneg hpos), ?_⟩
          apply toRI.symm.injective
          change ((-(t * ‖v‖) : ℝ) : ℂ) * (-w.val) = (t : ℂ) * v
          calc ((-(t * ‖v‖) : ℝ) : ℂ) * (-w.val) = (t : ℂ) * ((‖v‖ : ℂ) * w.val) := by
                rw [Complex.ofReal_neg, Complex.ofReal_mul]; ring
            _ = (t : ℂ) * v := by rw [← hveq]
        · left
          refine ⟨⟨n, hn⟩, t * ‖v‖, mul_pos htpos hpos, ?_⟩
          apply toRI.symm.injective
          change ((t * ‖v‖ : ℝ) : ℂ) * w.val = (t : ℂ) * v
          calc ((t * ‖v‖ : ℝ) : ℂ) * w.val = (t : ℂ) * ((‖v‖ : ℂ) * w.val) := by
                rw [Complex.ofReal_mul, mul_assoc]
            _ = (t : ℂ) * v := by rw [← hveq]
      have hsub_single : ∀ u₀ : UnitDir, (lineMap v ⁻¹' (range x ∩ openRay u₀)).Subsingleton := by
        intro u₀ t₁ ht₁ t₂ ht₂
        obtain ⟨⟨n₁, hn₁⟩, hw₁⟩ := ht₁
        obtain ⟨⟨n₂, hn₂⟩, hw₂⟩ := ht₂
        have hu₁ : u n₁ = u₀ := by
          by_contra hne
          exact Set.disjoint_left.mp (openRay_disjoint hne) (hn₁ ▸ hxu n₁) hw₁
        have hu₂ : u n₂ = u₀ := by
          by_contra hne
          exact Set.disjoint_left.mp (openRay_disjoint hne) (hn₂ ▸ hxu n₂) hw₂
        have hn12 : n₁ = n₂ := hu_inj (hu₁.trans hu₂.symm)
        have heq : lineMap v t₁ = lineMap v t₂ := hn₁.symm.trans (hn12 ▸ hn₂)
        have h' : (t₁ : ℂ) * v = (t₂ : ℂ) * v := toRI.injective heq
        exact Complex.ofReal_injective (mul_right_cancel₀ hv h')
      exact ((hsub_single w).finite.union (hsub_single w').finite).subset hsub
    exact (hfin.subset (preimage_mono hA)).isClosed
  -- Open cover `(range x \ {x n})ᶜ` of `K` has no finite subcover.
  let U : ℕ → Set RadialInterval := fun n ↦ (range x \ {x n})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    (hclosed_sub (range x \ {x n}) sdiff_subset).isOpen_compl
  have hcov : K ⊆ ⋃ n, U n := by
    intro y _
    by_cases hy : y ∈ range x
    · obtain ⟨n, rfl⟩ := hy
      exact mem_iUnion.mpr ⟨n, fun h ↦ h.2 rfl⟩
    · exact mem_iUnion.mpr ⟨0, fun h ↦ hy h.1⟩
  obtain ⟨F, hFcov⟩ := hK.elim_finite_subcover U hUo hcov
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset (α := ℕ) F
  have hxm : x m ∈ ⋃ n ∈ F, U n := hFcov (hxK m)
  obtain ⟨n, hnF, hxmU⟩ := mem_iUnion₂.mp hxm
  exact hxmU ⟨⟨m, rfl⟩, fun heq ↦ hm (hx_inj heq ▸ hnF)⟩

/-- The underlying complex coordinate map `RadialInterval → ℂ` is continuous. -/
private lemma continuous_toRI_symm : Continuous (toRI.symm : RadialInterval → ℂ) :=
  continuous_of_lineMap fun _ _ ↦ Complex.continuous_ofReal.mul continuous_const

/-- The radial norm coordinate `RadialInterval → ℝ` is continuous. -/
private lemma continuous_coord : Continuous (fun y : RadialInterval ↦ ‖toRI.symm y‖) :=
  continuous_norm.comp continuous_toRI_symm

private lemma coord_rayMap (u : UnitDir) {t : ℝ} (ht : 0 ≤ t) :
    ‖toRI.symm (rayMap u t)‖ = t := by
  simp [rayMap, lineMap, Complex.norm_real, Real.norm_of_nonneg ht, u.property]

/-- On a closed ray `[0, ∞) · u`, a homeomorphism mapping `openRay v` onto `openRay u` and sending
`M • v` past `R • u` maps `[0, M] · v` over all of `[0, R] · u`. -/
private lemma homeo_ray_le_of_lt {h : RadialInterval ≃ₜ RadialInterval} {v u : UnitDir}
    (hopen : h '' openRay v = openRay u) {M R : ℝ} (hM : 0 < M)
    (hgt : ∃ R' > R, h (rayMap v M) = rayMap u R') {t : ℝ} (ht0 : 0 ≤ t) (htR : t ≤ R) :
    ∃ s ∈ Icc (0 : ℝ) M, h (rayMap v s) = rayMap u t := by
  obtain ⟨R', hR'gt, hMval⟩ := hgt
  have hcl : h '' closedRay v = closedRay u := homeo_image_closedRay_eq hopen
  have hf_cont : ContinuousOn (fun r : ℝ ↦ ‖toRI.symm (h (rayMap v r))‖) (Icc 0 M) :=
    (continuous_coord.comp (h.continuous.comp (continuous_rayMap v))).continuousOn
  have hf0 : ‖toRI.symm (h (rayMap v 0))‖ = 0 := by
    rw [rayMap_zero, homeo_fix_origin]; simp [origin]
  have hfM : ‖toRI.symm (h (rayMap v M))‖ = R' := by
    rw [hMval, coord_rayMap u (by linarith)]
  have ht_mem : t ∈ Icc (‖toRI.symm (h (rayMap v 0))‖) (‖toRI.symm (h (rayMap v M))‖) := by
    rw [hf0, hfM]; exact ⟨ht0, htR.trans hR'gt.le⟩
  obtain ⟨s, hsIcc, hs_coord⟩ := intermediate_value_Icc hM.le hf_cont ht_mem
  have hs_in_u : h (rayMap v s) ∈ closedRay u := hcl ▸ ⟨rayMap v s, ⟨s, hsIcc.1, rfl⟩, rfl⟩
  obtain ⟨r, hr0, hr_eq⟩ := hs_in_u
  have hr_eq_t : r = t := by
    have := coord_rayMap u hr0
    rw [hr_eq] at this
    exact this.symm.trans hs_coord
  exact ⟨s, hsIcc, hr_eq.symm.trans (hr_eq_t ▸ rfl)⟩

/-- Helper: every compact subset of `closedRay u` is bounded above in coordinate. -/
private lemma exists_bound_on_closedRay {K : Set RadialInterval} (hK : IsCompact K) (u : UnitDir) :
    ∃ R > 0, ∀ t ≥ 0, rayMap u t ∈ K → t ≤ R := by
  have hKc : IsCompact ((fun y : RadialInterval ↦ ‖toRI.symm y‖) '' K) :=
    hK.image continuous_coord
  obtain ⟨M, hM⟩ := hKc.isBounded.subset_closedBall (0 : ℝ)
  refine ⟨max M 1, lt_of_lt_of_le zero_lt_one (le_max_right M 1), fun t ht0 htK ↦ ?_⟩
  have hmem : t ∈ Metric.closedBall (0 : ℝ) M := by
    have := hM ⟨rayMap u t, htK, coord_rayMap u ht0⟩
    exact this
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_nonneg ht0] at hmem
  exact hmem.trans (le_max_left M 1)

/-- Compact-open basic open set `{h : X ≃ₜ X | MapsTo h K U}` is open in
`compactOpenHomeoTopology X`. -/
private lemma isOpen_mapsTo_homeo {K U : Set RadialInterval} (hK : IsCompact K) (hU : IsOpen U) :
    let : TopologicalSpace (RadialInterval ≃ₜ RadialInterval) :=
      compactOpenHomeoTopology RadialInterval
    IsOpen {h : RadialInterval ≃ₜ RadialInterval | MapsTo h K U} := by
  let : TopologicalSpace (RadialInterval ≃ₜ RadialInterval) :=
    compactOpenHomeoTopology RadialInterval
  exact (ContinuousMap.isOpen_setOfPred_mapsTo hK hU).preimage continuous_induced_dom

/-- A ray-tail set `{t • u | t > R}` is open in `RadialInterval` for `R ≥ 0`. -/
private lemma isOpen_rayTail (u : UnitDir) {R : ℝ} (hR : 0 ≤ R) :
    IsOpen (rayMap u '' Ioi R) := by
  have heq : rayMap u '' Ioi R =
      (fun t : Ioi (0 : ℝ) ↦ rayMap u t.val) '' {t : Ioi (0 : ℝ) | R < t.val} := by
    ext x
    simp only [mem_image, mem_Ioi, mem_ofPred_eq, Subtype.exists]
    constructor
    · rintro ⟨t, ht, rfl⟩; exact ⟨t, lt_of_le_of_lt hR ht, ht, rfl⟩
    · rintro ⟨t, _, ht, rfl⟩; exact ⟨t, ht, rfl⟩
  rw [heq]
  exact (isOpenEmbedding_rayMap_Ioi u).isOpenMap _
    (isOpen_lt continuous_const continuous_subtypeVal)

/-- Continuous inversion on `Homeo(RadialInterval)` in the compact-open topology. -/
private theorem continuous_symm_radialInterval :
    let : TopologicalSpace (RadialInterval ≃ₜ RadialInterval) :=
      compactOpenHomeoTopology RadialInterval
    Continuous (fun f : RadialInterval ≃ₜ RadialInterval ↦ f.symm) := by
  let : TopologicalSpace (RadialInterval ≃ₜ RadialInterval) :=
    compactOpenHomeoTopology RadialInterval
  rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
  rintro _ ⟨K, hK, U, hU, rfl⟩
  change IsCompact K at hK
  change IsOpen U at hU
  rw [isOpen_iff_mem_nhds]
  intro f₀ hf₀
  -- `hf₀ : MapsTo f₀.symm K U`
  have hfin := isCompact_finite_rays hK
  let F : Finset UnitDir := hfin.toFinset
  have hF_cov : ∀ y ∈ K, y = origin ∨ ∃ u ∈ F, y ∈ openRay u := fun y hy ↦ by
    by_cases hy0 : y = origin
    · exact Or.inl hy0
    · obtain ⟨u, hu⟩ := exists_unitDir_of_ne_origin hy0
      exact Or.inr ⟨u, hfin.mem_toFinset.mpr ⟨y, hy, hu⟩, hu⟩
  -- For each `u ∈ F`, let `v u` be the ray with `f₀ '' openRay (v u) = openRay u`,
  -- pick `R u > 0` bounding `K ∩ closedRay u`, and `M u > 0` with
  -- `f₀ (M u • v u) = R' u • u` where `R' u > R u`.
  have hray_data : ∀ u : UnitDir, ∃ (v : UnitDir) (R M : ℝ),
      0 < R ∧ 0 < M ∧
      f₀ '' openRay v = openRay u ∧
      (∀ t ≥ 0, rayMap u t ∈ K → t ≤ R) ∧
      (∃ R' > R, f₀ (rayMap v M) = rayMap u R') := by
    intro u
    obtain ⟨v, hv⟩ := homeo_image_openRay f₀.symm u
    have hfv : f₀ '' openRay v = openRay u := by
      ext y; constructor
      · rintro ⟨x, hx, rfl⟩
        rw [← hv] at hx
        obtain ⟨z, hz, hzx⟩ := hx
        simpa [← hzx] using hz
      · intro hy
        exact ⟨f₀.symm y, hv ▸ mem_image_of_mem f₀.symm hy, f₀.apply_symm_apply y⟩
    obtain ⟨R, hRpos, hRbd⟩ := exists_bound_on_closedRay hK u
    have hR1_mem : rayMap u (R + 1) ∈ openRay u := ⟨R + 1, add_pos hRpos zero_lt_one, rfl⟩
    have hf0_symm_mem : f₀.symm (rayMap u (R + 1)) ∈ openRay v :=
      hv ▸ mem_image_of_mem f₀.symm hR1_mem
    obtain ⟨M, hMpos, hMeq⟩ := hf0_symm_mem
    refine ⟨v, R, M, hRpos, hMpos, hfv, hRbd, R + 1, by linarith, ?_⟩
    rw [hMeq, Homeomorph.apply_symm_apply]
  choose v R M hRpos hMpos hfv hRbd hR' using hray_data
  -- Build a finite intersection of basic compact-open neighbourhoods of `f₀`.
  let W_lock : UnitDir → Set (RadialInterval ≃ₜ RadialInterval) := fun u ↦
    {f | MapsTo f {rayMap (v u) (M u)} (rayMap u '' Ioi (R u))}
  let L : UnitDir → Set RadialInterval := fun u ↦
    (rayMap (v u) '' Icc 0 (M u)) \ U
  let K_ray : UnitDir → Set RadialInterval := fun u ↦ K ∩ closedRay u
  let W_avoid : UnitDir → Set (RadialInterval ≃ₜ RadialInterval) := fun u ↦
    {f | MapsTo f (L u) (K_ray u)ᶜ}
  let W : Set (RadialInterval ≃ₜ RadialInterval) :=
    ⋂ u ∈ F, (W_lock u ∩ W_avoid u)
  have hWo : IsOpen W := by
    refine isOpen_biInter_finset fun u _ ↦ (isOpen_mapsTo_homeo isCompact_singleton
      (isOpen_rayTail u (hRpos u).le)).inter ?_
    have hLu_comp : IsCompact (L u) :=
      (isCompact_Icc.image (continuous_rayMap (v u))).diff hU
    have hKray_closed : IsClosed (K_ray u) :=
      (hK.inter_right (isClosed_closedRay u)).isClosed
    exact isOpen_mapsTo_homeo hLu_comp hKray_closed.isOpen_compl
  have hf₀W : f₀ ∈ W := by
    refine mem_iInter₂.mpr fun u _ ↦ ⟨?_, ?_⟩
    · intro x hx
      rw [mem_singleton_iff.mp hx]
      obtain ⟨R', hR'gt, hMeq⟩ := hR' u
      exact ⟨R', hR'gt, hMeq.symm⟩
    · intro x ⟨hxI, hxU⟩ hmemK
      exact hxU (by simpa [Homeomorph.symm_apply_apply] using hf₀ hmemK.1)
  refine mem_nhds_iff.mpr ⟨W, ?_, hWo, hf₀W⟩
  intro f hfW y hyK
  change f.symm y ∈ U
  rcases hF_cov y hyK with rfl | ⟨u, huF, hyu⟩
  · rw [homeo_fix_origin]
    have h0U : f₀.symm origin ∈ U := hf₀ hyK
    rwa [homeo_fix_origin] at h0U
  · obtain ⟨hlock, havoid⟩ := mem_iInter₂.mp hfW u huF
    have hM_hit : f (rayMap (v u) (M u)) ∈ rayMap u '' Ioi (R u) := hlock (mem_singleton _)
    obtain ⟨R', hR'gt, hMeq⟩ := hM_hit
    have hf_ray : f '' openRay (v u) = openRay u :=
      homeo_image_openRay_eq ⟨M u, hMpos u, rfl⟩ ⟨R', (hRpos u).trans hR'gt, hMeq⟩
    obtain ⟨t, htpos, rfl⟩ := hyu
    have htR : t ≤ R u := hRbd u t htpos.le hyK
    obtain ⟨s, hsIcc, hseq⟩ := homeo_ray_le_of_lt hf_ray (hMpos u) ⟨R', hR'gt, hMeq.symm⟩
      htpos.le htR
    have hsymm_eq : f.symm (rayMap u t) = rayMap (v u) s := by
      rw [← hseq, Homeomorph.symm_apply_apply]
    rw [hsymm_eq]
    by_contra hnotU
    have hL : rayMap (v u) s ∈ L u := ⟨⟨s, hsIcc, rfl⟩, hnotU⟩
    have hnotK := havoid hL
    exact hnotK ⟨hseq.symm ▸ hyK, hseq.symm ▸ openRay_subset_closedRay u ⟨t, htpos, rfl⟩⟩

/-- Openness of a set built from an optional origin, open traces on finitely many rays `FU`,
and full open rays outside `FU`. -/
private lemma isOpen_rayPatch (p0 : Prop) [Decidable p0] (FU : Finset UnitDir)
    (W_r : UnitDir → Set ℝ) (hW_ro : ∀ u, IsOpen (W_r u))
    (h0W : p0 → ∀ u, (0 : ℝ) ∈ W_r u) :
    IsOpen ((if p0 then {origin} else ∅) ∪
      (⋃ u ∈ FU, rayMap u '' (W_r u ∩ Ioi 0)) ∪
      (⋃ u : {u : UnitDir // u ∉ FU}, openRay u.val)) := by
  let W_tot : Set RadialInterval :=
    (if p0 then {origin} else ∅) ∪
    (⋃ u ∈ FU, rayMap u '' (W_r u ∩ Ioi 0)) ∪
    (⋃ u : {u : UnitDir // u ∉ FU}, openRay u.val)
  change IsOpen W_tot
  rw [RadialInterval.isOpen_iff]
  intro w hw
  have hpos : 0 < ‖w‖ := norm_pos_iff.mpr hw
  let u₁ : UnitDir := unitDirOf hw
  let u₂ : UnitDir := ⟨-u₁.val, by simp [u₁.property]⟩
  rw [isOpen_iff_mem_nhds]
  intro t ht
  by_cases ht0 : t = 0
  · subst ht0
    have hp0 : p0 := by
      have h0mem : origin ∈ W_tot := by simpa [lineMap, origin] using ht
      rcases h0mem with (h1 | h2) | h3
      · by_contra hnp0; simp [hnp0] at h1
      · exfalso
        obtain ⟨u, _, s, hs, heq⟩ := mem_iUnion₂.mp h2
        exact origin_notMem_openRay u ⟨s, hs.2, heq⟩
      · exfalso
        obtain ⟨u, hu⟩ := mem_iUnion.mp h3
        exact origin_notMem_openRay u.val hu
    obtain ⟨δ₁, hδ₁, hball1⟩ := Metric.isOpen_iff.mp (hW_ro u₁) 0 (h0W hp0 u₁)
    obtain ⟨δ₂, hδ₂, hball2⟩ := Metric.isOpen_iff.mp (hW_ro u₂) 0 (h0W hp0 u₂)
    let δ : ℝ := min δ₁ δ₂ / ‖w‖
    have hδ : 0 < δ := div_pos (lt_min hδ₁ hδ₂) hpos
    refine mem_nhds_iff.mpr ⟨Metric.ball 0 δ, ?_, Metric.isOpen_ball, Metric.mem_ball_self hδ⟩
    intro s hs
    have hsabs : |s| < δ := by simpa [Metric.mem_ball, Real.dist_eq] using hs
    have hprod_lt : |s| * ‖w‖ < min δ₁ δ₂ := by
      have h1 := mul_lt_mul_of_pos_right hsabs hpos
      rwa [div_mul_cancel₀ _ hpos.ne'] at h1
    rcases lt_trichotomy s 0 with hsneg | rfl | hspos
    · have hs' : 0 < -(s * ‖w‖) := by nlinarith
      change lineMap w s ∈ W_tot
      rw [lineMap_eq_rayMap_neg hw s]
      by_cases hu₂F : u₂ ∈ FU
      · left; right
        refine mem_iUnion₂.mpr ⟨u₂, hu₂F, -(s * ‖w‖), ⟨?_, hs'⟩, rfl⟩
        apply hball2
        rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hs']
        rw [abs_of_neg hsneg] at hprod_lt
        exact lt_of_lt_of_le (by linarith) (min_le_right _ _)
      · right
        exact mem_iUnion.mpr ⟨⟨u₂, hu₂F⟩, -(s * ‖w‖), hs', rfl⟩
    · change lineMap w 0 ∈ W_tot
      have h0eq : lineMap w 0 = origin := by simp [lineMap, origin]
      rw [h0eq]; left; left; simp [hp0]
    · have hs' : 0 < s * ‖w‖ := mul_pos hspos hpos
      change lineMap w s ∈ W_tot
      rw [lineMap_eq_rayMap_pos hw s]
      by_cases hu₁F : u₁ ∈ FU
      · left; right
        refine mem_iUnion₂.mpr ⟨u₁, hu₁F, s * ‖w‖, ⟨?_, hs'⟩, rfl⟩
        apply hball1
        rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hs']
        rw [abs_of_pos hspos] at hprod_lt
        exact lt_of_lt_of_le hprod_lt (min_le_left _ _)
      · right
        exact mem_iUnion.mpr ⟨⟨u₁, hu₁F⟩, s * ‖w‖, hs', rfl⟩
  · rcases lt_or_gt_of_ne ht0 with htneg | htpos
    · have ht' : 0 < -(t * ‖w‖) := by nlinarith
      by_cases hu₂F : u₂ ∈ FU
      · have htW2 : -(t * ‖w‖) ∈ W_r u₂ := by
          have hmem : rayMap u₂ (-(t * ‖w‖)) ∈ W_tot := by
            rw [← lineMap_eq_rayMap_neg hw t]; exact ht
          rcases hmem with (h1 | h2) | h3
          · exfalso
            have h0 : rayMap u₂ (-(t * ‖w‖)) = origin := by
              split_ifs at h1 with hp0
              · exact h1
              · exact h1.elim
            exact origin_notMem_openRay u₂ ⟨-(t * ‖w‖), ht', h0⟩
          · obtain ⟨u, _, s, hs, hseq⟩ := mem_iUnion₂.mp h2
            have hu_eq : u = u₂ := by
              by_contra hne
              exact Set.disjoint_left.mp (openRay_disjoint hne)
                ⟨s, hs.2, hseq⟩ ⟨-(t * ‖w‖), ht', rfl⟩
            subst hu_eq
            rw [← rayMap_injective u₂ hseq]; exact hs.1
          · exfalso
            obtain ⟨u, hu⟩ := mem_iUnion.mp h3
            exact Set.disjoint_left.mp
              (openRay_disjoint (fun h : u.val = u₂ ↦ u.property (h ▸ hu₂F)))
              hu ⟨-(t * ‖w‖), ht', rfl⟩
        have ho : IsOpen (Iio (0 : ℝ) ∩ (fun s : ℝ ↦ -(s * ‖w‖)) ⁻¹' W_r u₂) :=
          isOpen_Iio.inter ((hW_ro u₂).preimage (continuous_id.mul continuous_const).neg)
        refine mem_nhds_iff.mpr ⟨_, ?_, ho, ⟨htneg, htW2⟩⟩
        intro s ⟨hsneg, hsW2⟩
        change lineMap w s ∈ W_tot
        rw [lineMap_eq_rayMap_neg hw s]
        exact Or.inl (Or.inr (mem_iUnion₂.mpr
          ⟨u₂, hu₂F, -(s * ‖w‖), ⟨hsW2, neg_pos.mpr (mul_neg_of_neg_of_pos hsneg hpos)⟩, rfl⟩))
      · refine mem_nhds_iff.mpr ⟨Iio 0, ?_, isOpen_Iio, htneg⟩
        intro s hsneg
        change lineMap w s ∈ W_tot
        rw [lineMap_eq_rayMap_neg hw s]
        exact Or.inr (mem_iUnion.mpr
          ⟨⟨u₂, hu₂F⟩, -(s * ‖w‖), neg_pos.mpr (mul_neg_of_neg_of_pos hsneg hpos), rfl⟩)
    · have ht' : 0 < t * ‖w‖ := mul_pos htpos hpos
      by_cases hu₁F : u₁ ∈ FU
      · have htW1 : t * ‖w‖ ∈ W_r u₁ := by
          have hmem : rayMap u₁ (t * ‖w‖) ∈ W_tot := by
            rw [← lineMap_eq_rayMap_pos hw t]; exact ht
          rcases hmem with (h1 | h2) | h3
          · exfalso
            have h0 : rayMap u₁ (t * ‖w‖) = origin := by
              split_ifs at h1 with hp0
              · exact h1
              · exact h1.elim
            exact origin_notMem_openRay u₁ ⟨t * ‖w‖, ht', h0⟩
          · obtain ⟨u, _, s, hs, hseq⟩ := mem_iUnion₂.mp h2
            have hu_eq : u = u₁ := by
              by_contra hne
              exact Set.disjoint_left.mp (openRay_disjoint hne)
                ⟨s, hs.2, hseq⟩ ⟨t * ‖w‖, ht', rfl⟩
            subst hu_eq
            rw [← rayMap_injective u₁ hseq]; exact hs.1
          · exfalso
            obtain ⟨u, hu⟩ := mem_iUnion.mp h3
            exact Set.disjoint_left.mp
              (openRay_disjoint (fun h : u.val = u₁ ↦ u.property (h ▸ hu₁F)))
              hu ⟨t * ‖w‖, ht', rfl⟩
        have ho : IsOpen (Ioi (0 : ℝ) ∩ (fun s : ℝ ↦ s * ‖w‖) ⁻¹' W_r u₁) :=
          isOpen_Ioi.inter ((hW_ro u₁).preimage (continuous_id.mul continuous_const))
        refine mem_nhds_iff.mpr ⟨_, ?_, ho, ⟨htpos, htW1⟩⟩
        intro s ⟨hspos, hsW1⟩
        change lineMap w s ∈ W_tot
        rw [lineMap_eq_rayMap_pos hw s]
        exact Or.inl (Or.inr (mem_iUnion₂.mpr ⟨u₁, hu₁F, s * ‖w‖, ⟨hsW1, mul_pos hspos hpos⟩, rfl⟩))
      · refine mem_nhds_iff.mpr ⟨Ioi 0, ?_, isOpen_Ioi, htpos⟩
        intro s hspos
        change lineMap w s ∈ W_tot
        rw [lineMap_eq_rayMap_pos hw s]
        exact Or.inr (mem_iUnion.mpr ⟨⟨u₁, hu₁F⟩, s * ‖w‖, mul_pos hspos hpos, rfl⟩)

/-- Continuous composition on `Homeo(RadialInterval)` in the compact-open topology. -/
private theorem continuous_comp_radialInterval :
    let : TopologicalSpace (RadialInterval ≃ₜ RadialInterval) :=
      compactOpenHomeoTopology RadialInterval
    Continuous (fun p : (RadialInterval ≃ₜ RadialInterval) ×
        (RadialInterval ≃ₜ RadialInterval) ↦ p.1.trans p.2) := by
  classical
  let : TopologicalSpace (RadialInterval ≃ₜ RadialInterval) :=
    compactOpenHomeoTopology RadialInterval
  rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
  rintro _ ⟨K, hK, U, hU, rfl⟩
  change IsCompact K at hK
  change IsOpen U at hU
  rw [isOpen_iff_mem_nhds]
  rintro ⟨f₀, g₀⟩ hfg₀
  let L : Set RadialInterval := f₀ '' K
  have hL : IsCompact L := hK.image f₀.continuous
  have hfinK := isCompact_finite_rays hK
  let FK : Finset UnitDir := hfinK.toFinset
  have hFK_cov : ∀ x ∈ K, x = origin ∨ ∃ v ∈ FK, x ∈ openRay v := fun x hx ↦ by
    by_cases hx0 : x = origin
    · exact Or.inl hx0
    · obtain ⟨v, hv⟩ := exists_unitDir_of_ne_origin hx0
      exact Or.inr ⟨v, hfinK.mem_toFinset.mpr ⟨x, hx, hv⟩, hv⟩
  choose target htarget using fun v : UnitDir ↦ homeo_image_openRay f₀ v
  let FU : Finset UnitDir := FK.image target
  have hray_nbhd : ∀ u : UnitDir, ∃ (W_r C_r : Set ℝ),
      IsOpen W_r ∧ IsCompact C_r ∧ C_r ⊆ Ici 0 ∧
      (∀ t ≥ 0, rayMap u t ∈ L → t ∈ W_r) ∧
      (W_r ∩ Ici 0 ⊆ C_r) ∧
      (∀ t ∈ C_r, g₀ (rayMap u t) ∈ U) := by
    intro u
    let A : Set ℝ := (fun t : ℝ ↦ rayMap u t) ⁻¹' L ∩ Ici 0
    have hAc : IsCompact A := by
      have hemb := isClosedEmbedding_rayMap_Ici u
      have h1 : IsCompact ((fun t : Ici (0 : ℝ) ↦ rayMap u t.val) ⁻¹' L) :=
        hemb.isProperMap.isCompact_preimage hL
      have heq : A = Subtype.val '' ((fun t : Ici (0 : ℝ) ↦ rayMap u t.val) ⁻¹' L) := by
        ext t; simp [A, mem_image, mem_preimage, mem_Ici]
      rw [heq]; exact h1.image continuous_subtypeVal
    let G : Set ℝ := (fun t : ℝ ↦ g₀ (rayMap u t)) ⁻¹' U
    have hGo : IsOpen G := hU.preimage (g₀.continuous.comp (continuous_rayMap u))
    have hAG : A ⊆ G := by
      rintro t ⟨⟨x, hxK, hxt⟩, _⟩
      change f₀ x = rayMap u t at hxt
      change g₀ (rayMap u t) ∈ U
      rw [← hxt]; exact hfg₀ hxK
    have hloc : ∀ t : ℝ, ∃ r > 0, t ∈ A → Metric.closedBall t r ⊆ G := fun t ↦ by
      by_cases ht : t ∈ A
      · obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hGo t (hAG ht)
        exact ⟨r / 2, half_pos hr,
          fun _ ↦ (Metric.closedBall_subset_ball (half_lt_self hr)).trans hball⟩
      · exact ⟨1, zero_lt_one, fun h ↦ (ht h).elim⟩
    choose r hrpos hrsub using hloc
    obtain ⟨T, hTsub, hTfin, hTcov⟩ := hAc.elim_finite_subcover_image
      (fun t _ ↦ Metric.isOpen_ball (x := t) (ε := r t))
      (fun t ht ↦ mem_iUnion₂.mpr ⟨t, ht, Metric.mem_ball_self (hrpos t)⟩)
    let W_r : Set ℝ := ⋃ t ∈ T, Metric.ball t (r t)
    let C_r : Set ℝ := (⋃ t ∈ T, Metric.closedBall t (r t)) ∩ Ici 0
    refine ⟨W_r, C_r,
      isOpen_biUnion fun t _ ↦ Metric.isOpen_ball,
      (hTfin.isCompact_biUnion fun t _ ↦ isCompact_closedBall _ _).inter_right isClosed_Ici,
      inter_subset_right,
      fun t ht0 htL ↦ hTcov ⟨htL, ht0⟩,
      fun t ⟨htW, ht0⟩ ↦ ⟨by
        obtain ⟨a, haT, hta⟩ := mem_iUnion₂.mp htW
        exact mem_iUnion₂.mpr ⟨a, haT, Metric.ball_subset_closedBall hta⟩, ht0⟩,
      fun t ⟨htC, _⟩ ↦ by
        obtain ⟨a, haT, hta⟩ := mem_iUnion₂.mp htC
        exact hrsub a (hTsub haT) hta⟩
  choose W_r C_r hW_ro hC_rc hC_r0 hL_W hW_C hC_U using hray_nbhd
  let W_tot : Set RadialInterval :=
    (if origin ∈ L then {origin} else ∅) ∪
    (⋃ u ∈ FU, rayMap u '' (W_r u ∩ Ioi 0)) ∪
    (⋃ u : {u : UnitDir // u ∉ FU}, openRay u.val)
  have hW_tot_open : IsOpen W_tot :=
    isOpen_rayPatch (origin ∈ L) FU W_r hW_ro fun h0L u ↦
      hL_W u 0 le_rfl (by simpa [rayMap_zero] using h0L)
  let C_tot : Set RadialInterval :=
    (if origin ∈ L then {origin} else ∅) ∪ ⋃ u ∈ FU, rayMap u '' C_r u
  have hC_tot_comp : IsCompact C_tot := by
    refine IsCompact.union ?_ (FU.finite_toSet.isCompact_biUnion fun u _ ↦
      (hC_rc u).image (continuous_rayMap u))
    split_ifs
    · exact isCompact_singleton
    · exact isCompact_empty
  let A : Set (RadialInterval ≃ₜ RadialInterval) :=
    {f | MapsTo f K W_tot} ∩ ⋂ v ∈ FK, {f | MapsTo f {rayMap v 1} (openRay (target v))}
  let B : Set (RadialInterval ≃ₜ RadialInterval) := {g | MapsTo g C_tot U}
  have hAo : IsOpen A :=
    (isOpen_mapsTo_homeo hK hW_tot_open).inter
      (isOpen_biInter_finset fun v _ ↦ isOpen_mapsTo_homeo isCompact_singleton
        (isOpen_openRay (target v)))
  have hBo : IsOpen B := isOpen_mapsTo_homeo hC_tot_comp hU
  have hf₀A : f₀ ∈ A := by
    refine ⟨fun x hxK ↦ ?_, mem_iInter₂.mpr fun v _ x hx ↦ ?_⟩
    · rcases hFK_cov x hxK with rfl | ⟨v, hvFK, hxv⟩
      · have h0L : origin ∈ L := ⟨origin, hxK, homeo_fix_origin f₀⟩
        rw [homeo_fix_origin]; left; left; simp [h0L]
      · have hfx : f₀ x ∈ openRay (target v) := htarget v ▸ mem_image_of_mem f₀ hxv
        obtain ⟨s, hspos, hseq⟩ := hfx
        have hsW : s ∈ W_r (target v) := hL_W (target v) s hspos.le (hseq ▸ ⟨x, hxK, rfl⟩)
        left; right
        exact mem_iUnion₂.mpr ⟨target v, Finset.mem_image_of_mem target hvFK, s, ⟨hsW, hspos⟩, hseq⟩
    · rw [mem_singleton_iff.mp hx]
      exact htarget v ▸ mem_image_of_mem f₀ ⟨1, zero_lt_one, rfl⟩
  have hg₀B : g₀ ∈ B := by
    rintro y (h0 | hC)
    · by_cases hL0 : origin ∈ L
      · simp only [hL0, ↓reduceIte, mem_singleton_iff] at h0
        subst h0
        obtain ⟨x, hxK, hfx⟩ := hL0
        have := hfg₀ hxK
        simpa [hfx] using this
      · simp [hL0] at h0
    · obtain ⟨u, _, t, htC, rfl⟩ := mem_iUnion₂.mp hC
      exact hC_U u t htC
  refine mem_nhds_iff.mpr ⟨A ×ˢ B, ?_, hAo.prod hBo, ⟨hf₀A, hg₀B⟩⟩
  rintro ⟨f, g⟩ ⟨⟨hfW, hflock⟩, hgC⟩ x hxK
  change g (f x) ∈ U
  apply hgC
  rcases hFK_cov x hxK with rfl | ⟨v, hvFK, hxv⟩
  · have h0L : origin ∈ L := ⟨origin, hxK, homeo_fix_origin f₀⟩
    rw [homeo_fix_origin]; left; simp [h0L]
  · have hlock_v : f (rayMap v 1) ∈ openRay (target v) :=
      (mem_iInter₂.mp hflock v hvFK) (mem_singleton _)
    have hf_ray : f '' openRay v = openRay (target v) :=
      homeo_image_openRay_eq ⟨1, zero_lt_one, rfl⟩ hlock_v
    have hfx_ray : f x ∈ openRay (target v) := hf_ray ▸ mem_image_of_mem f hxv
    obtain ⟨s, hspos, hseq⟩ := hfx_ray
    have hfx_W : f x ∈ W_tot := hfW hxK
    have hsW : s ∈ W_r (target v) := by
      rcases hfx_W with (h1 | h2) | h3
      · exfalso
        have h0 : f x = origin := by
          split_ifs at h1 with hL0
          · exact h1
          · exact h1.elim
        exact origin_notMem_openRay (target v) (h0 ▸ ⟨s, hspos, hseq⟩)
      · obtain ⟨u, _, t, ht, hteq⟩ := mem_iUnion₂.mp h2
        have hu_eq : u = target v := by
          by_contra hne
          exact Set.disjoint_left.mp (openRay_disjoint hne)
            ⟨t, ht.2, hteq⟩ ⟨s, hspos, hseq⟩
        subst hu_eq
        rw [← rayMap_injective (target v) (hteq.trans hseq.symm)]
        exact ht.1
      · exfalso
        obtain ⟨u, hu⟩ := mem_iUnion.mp h3
        have hne : u.val ≠ target v := fun h ↦
          u.property (h ▸ Finset.mem_image_of_mem target hvFK)
        exact Set.disjoint_left.mp (openRay_disjoint hne) hu ⟨s, hspos, hseq⟩
    right
    exact mem_iUnion₂.mpr ⟨target v, Finset.mem_image_of_mem target hvFK, s,
      hW_C (target v) ⟨hsW, hspos.le⟩, hseq⟩

end RadialIntervalHomeo

/-- `RadialInterval` has a compact-open topological homeomorphism group: both composition and
inversion are continuous on `Homeo(RadialInterval)` in the compact-open topology. -/
theorem radialInterval_compactOpenHomeoGroup : CompactOpenHomeoGroup RadialInterval where
  continuous_comp := RadialIntervalHomeo.continuous_comp_radialInterval
  continuous_symm := RadialIntervalHomeo.continuous_symm_radialInterval

end TopologyByExample

