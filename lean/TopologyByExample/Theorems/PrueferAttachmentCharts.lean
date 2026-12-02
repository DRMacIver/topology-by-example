/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachment
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Topology.MetricSpace.Thickening

/-!
# Plane charts for the slit attachment

An explicit homeomorphism from the real plane to the slit plane is obtained by
exponentiating a horizontal strip. The same coordinates give compact tubular
neighborhoods of every compact initial segment of the new fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- Doubling identifies the tangent interval with the logarithm interval. -/
def doubleAngle : Ioo (-(Real.pi / 2)) (Real.pi / 2) ≃o Ioo (-Real.pi) Real.pi where
  toFun x := ⟨2 * x, by constructor <;> linarith [x.property.1, x.property.2]⟩
  invFun x := ⟨x / 2, by constructor <;> linarith [x.property.1, x.property.2]⟩
  left_inv x := by ext; dsimp; ring
  right_inv x := by ext; dsimp; ring
  map_rel_iff' := by intro x y; change 2 * (x : ℝ) ≤ 2 * (y : ℝ) ↔ x ≤ y; simp

/-- A real coordinate for the imaginary part of the logarithm strip. -/
def angle : ℝ ≃ₜ Ioo (-Real.pi) Real.pi :=
  Real.tanOrderIso.symm.toHomeomorph.trans doubleAngle.toHomeomorph

/-- Cartesian coordinates identify the real plane with the logarithm strip. -/
def planeLogStrip : (ℝ × ℝ) ≃ₜ {z : ℂ | z.im ∈ Ioo (-Real.pi) Real.pi} where
  toFun p := ⟨⟨p.1, angle p.2⟩, (angle p.2).property⟩
  invFun z := (z.val.re, angle.symm ⟨z.val.im, z.property⟩)
  left_inv p := by simp
  right_inv z := by
    apply Subtype.ext
    apply Complex.ext
    · rfl
    · exact congrArg Subtype.val (angle.apply_symm_apply ⟨z.val.im, z.property⟩)
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact Complex.equivRealProdCLM.symm.continuous.comp
      (continuous_fst.prodMk (angle.continuous.comp continuous_snd).subtypeVal)
  continuous_invFun := by
    exact (Complex.continuous_re.comp continuous_subtypeVal).prodMk
      (angle.symm.continuous.comp
        ((Complex.continuous_im.comp continuous_subtypeVal).subtype_mk _))

/-- The explicit exponential chart from the real plane onto the slit plane. -/
def planeSlit : (ℝ × ℝ) ≃ₜ Complex.slitPlane :=
  planeLogStrip.trans Complex.expOpenPartialHomeomorph.toHomeomorphSourceTarget

variable {X : Type*} [TopologicalSpace X]

/-- Every old-plane chart supplies an actual attachment chart. -/
def ofPlane (e : X ≃ₜ ℝ × ℝ) : X ≃ₜ Complex.slitPlane := e.trans planeSlit

/-- The completed attachment in real Cartesian coordinates. -/
def planeCoordinate (e : X ≃ₜ Complex.slitPlane) : Attached e ≃ₜ ℝ × ℝ :=
  (coordinate e).trans Complex.equivRealProdCLM.toHomeomorph

/-- The fibre half-line parametrization also preserves the order. -/
def fibreHalfLineOrder : Fibre ≃o Ici (0 : ℝ) where
  toEquiv := fibreHalfLine.toEquiv
  map_rel_iff' := by
    intro s t
    change (s : ℝ) / (1 - s) ≤ (t : ℝ) / (1 - t) ↔ s ≤ t
    rw [div_le_div_iff₀ (sub_pos.mpr s.property.2) (sub_pos.mpr t.property.2)]
    change _ ↔ (s : ℝ) ≤ t
    constructor <;> intro h <;> nlinarith

/-- Closed rectangular coordinate neighborhoods around an initial fibre segment. -/
def fibreTube (e : X ≃ₜ Complex.slitPlane) (t : Fibre) (ε : ℝ) : Set (Attached e) :=
  planeCoordinate e ⁻¹'
    (Icc (-(fibreHalfLine t : ℝ) - ε) ε ×ˢ Icc (-ε) ε)

/-- The coordinate tube is compact, including at its two end caps. -/
theorem isCompact_fibreTube (e : X ≃ₜ Complex.slitPlane) (t : Fibre) (ε : ℝ) :
    IsCompact (fibreTube e t ε) := by
  exact (planeCoordinate e).isCompact_preimage.mpr (isCompact_Icc.prod isCompact_Icc)

@[simp] theorem planeCoordinate_fibre (e : X ≃ₜ Complex.slitPlane) (t : Fibre) :
    planeCoordinate e (fibre e t) = (-(fibreHalfLine t : ℝ), 0) := by
  simp [planeCoordinate, fibreSlitComplement, halfLineSlitComplement]

/-- Every compact initial segment of the new fibre has an explicit compact tube. -/
theorem fibre_initial_subset_interior_tube (e : X ≃ₜ Complex.slitPlane)
    (t : Fibre) {ε : ℝ} (hε : 0 < ε) :
    fibre e '' Iic t ⊆ interior (fibreTube e t ε) := by
  rintro _ ⟨s, hs, rfl⟩
  have hst : (fibreHalfLine s : ℝ) ≤ fibreHalfLine t := by
    change (s : ℝ) / (1 - s) ≤ (t : ℝ) / (1 - t)
    rw [div_le_div_iff₀ (sub_pos.mpr s.property.2) (sub_pos.mpr t.property.2)]
    nlinarith [show (s : ℝ) ≤ t from hs]
  have hnonneg : (0 : ℝ) ≤ fibreHalfLine s := (fibreHalfLine s).property
  apply mem_interior_iff_mem_nhds.mpr
  apply (planeCoordinate e).continuous.continuousAt.preimage_mem_nhds
  rw [planeCoordinate_fibre]
  exact prod_mem_nhds
    (Icc_mem_nhds (by linarith) (by linarith)) (Icc_mem_nhds (by linarith) hε)

/-- A compact fibre head is a horizontal segment in the defining chart. -/
theorem image_initial_fibre (e : X ≃ₜ Complex.slitPlane) (t : Fibre) :
    planeCoordinate e '' (fibre e '' Iic t) =
      Icc (-(fibreHalfLine t : ℝ)) 0 ×ˢ ({0} : Set ℝ) := by
  ext p
  constructor
  · rintro ⟨_, ⟨s, hs, rfl⟩, rfl⟩
    simp only [planeCoordinate_fibre, mem_prod, mem_Icc, mem_singleton_iff, and_true]
    exact ⟨neg_le_neg (fibreHalfLineOrder.monotone hs),
      neg_nonpos.mpr (fibreHalfLine s).property⟩
  · rintro ⟨⟨hp, hp'⟩, hzero⟩
    let u : Ici (0 : ℝ) := ⟨-p.1, neg_nonneg.mpr hp'⟩
    let s := fibreHalfLine.symm u
    have hsu : fibreHalfLine s = u := fibreHalfLine.apply_symm_apply u
    have hst : s ≤ t := fibreHalfLineOrder.le_iff_le.mp (by
      change (fibreHalfLine s : ℝ) ≤ fibreHalfLine t
      rw [hsu]
      dsimp [u]
      linarith)
    refine ⟨fibre e s, ⟨s, hst, rfl⟩, ?_⟩
    rw [planeCoordinate_fibre, hsu]
    apply Prod.ext
    · simp [u]
    · exact hzero.symm

/-- A rectangle of thickness `ε` around a horizontal segment lies in its metric thickening. -/
theorem rectangle_subset_cthickening {a ε : ℝ} (ha : a ≤ 0) (hε : 0 ≤ ε) :
    Icc (a - ε) ε ×ˢ Icc (-ε) ε ⊆
      Metric.cthickening ε (Icc a 0 ×ˢ ({0} : Set ℝ)) := by
  rintro p ⟨hp, hy⟩
  let q : ℝ × ℝ := (max a (min 0 p.1), 0)
  have hq : q ∈ Icc a 0 ×ˢ ({0} : Set ℝ) := by
    exact ⟨⟨le_max_left _ _, max_le ha (min_le_left _ _)⟩, rfl⟩
  apply Metric.mem_cthickening_of_dist_le p q ε _ hq
  rw [Prod.dist_eq, max_le_iff, Real.dist_eq, Real.dist_eq]
  constructor
  · dsimp [q]
    rw [abs_le]
    rcases le_total p.1 a with hpa | hap
    · rw [min_eq_right (hpa.trans ha), max_eq_left hpa]
      constructor <;> linarith [hp.1, hp.2]
    · rcases le_total p.1 0 with hp0 | h0p
      · rw [min_eq_right hp0, max_eq_right hap]
        simp [hε]
      · rw [min_eq_left h0p, max_eq_right ha]
        constructor <;> linarith [hp.1, hp.2]
  · simpa only [q, sub_zero, abs_le, mem_Icc] using hy

/-- The explicit tubes can be chosen inside every open neighborhood of a compact fibre head. -/
theorem exists_fibreTube_subset (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {U : Set (Attached e)} (hU : IsOpen U) (ht : fibre e '' Iic t ⊆ U) :
    ∃ ε : ℝ, 0 < ε ∧ fibreTube e t ε ⊆ U := by
  have hseg : Icc (-(fibreHalfLine t : ℝ)) 0 ×ˢ ({0} : Set ℝ) ⊆
      planeCoordinate e '' U := by
    rw [← image_initial_fibre e t]
    exact image_mono ht
  have hcompact : IsCompact (Icc (-(fibreHalfLine t : ℝ)) 0 ×ˢ ({0} : Set ℝ)) :=
    isCompact_Icc.prod isCompact_singleton
  obtain ⟨ε, hε, hsub⟩ := hcompact.exists_cthickening_subset_open
    ((planeCoordinate e).isOpenMap U hU) hseg
  refine ⟨ε, hε, fun p hp ↦ ?_⟩
  have hmem := hsub (rectangle_subset_cthickening
    (neg_nonpos.mpr (fibreHalfLine t).property) hε.le hp)
  exact (planeCoordinate e).injective.mem_set_image.mp hmem

end TopologyByExample.PrueferAttachment
