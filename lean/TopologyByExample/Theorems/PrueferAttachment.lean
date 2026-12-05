/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.Topology.MetricSpace.ProperSpace.Real
public import Mathlib.Topology.Order.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
/-!
# An explicit planar attachment along a slit

The complement of the complex slit plane is parametrized by the half-open unit
interval. A chart into the slit plane therefore gives a topology on the exact
sum carrier of an old plane and one new half-open interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- The new fibre, with its usual interval topology. -/
abbrev Fibre := Ico (0 : ℝ) 1

/-- The origin of the new fibre. -/
def fibreZero : Fibre := ⟨0, by simp⟩

/-- The half-open unit interval parametrizes the nonnegative half-line. -/
def fibreHalfLine : Fibre ≃ₜ Ici (0 : ℝ) where
  toFun t := ⟨t / (1 - t), div_nonneg t.property.1 (sub_pos.mpr t.property.2).le⟩
  invFun u := ⟨u / (1 + u), by
    have hu : 0 < 1 + (u : ℝ) := by linarith [show (0 : ℝ) ≤ u from u.property]
    exact ⟨div_nonneg u.property hu.le, (div_lt_one hu).mpr (by linarith)⟩⟩
  left_inv t := by
    apply Subtype.ext
    dsimp
    have ht : 1 - (t : ℝ) ≠ 0 := ne_of_gt (sub_pos.mpr t.property.2)
    field_simp [ht]
    ring
  right_inv u := by
    apply Subtype.ext
    dsimp
    have hu : 1 + (u : ℝ) ≠ 0 := by
      linarith [show (0 : ℝ) ≤ u from u.property]
    field_simp [hu]
    ring
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_subtypeVal.div (continuous_const.sub continuous_subtypeVal)
      (fun t ↦ ne_of_gt (sub_pos.mpr t.property.2))
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact continuous_subtypeVal.div (continuous_const.add continuous_subtypeVal)
      (fun u ↦ ne_of_gt (by linarith [show (0 : ℝ) ≤ u from u.property]))

/-- The nonnegative half-line parametrizes the complement of the slit plane. -/
def halfLineSlitComplement : Ici (0 : ℝ) ≃ₜ (Complex.slitPlaneᶜ : Set ℂ) where
  toFun u := ⟨-((u : ℝ) : ℂ), by
    simp only [mem_compl_iff, Complex.mem_slitPlane_iff, Complex.neg_re,
      Complex.ofReal_re, Complex.neg_im, Complex.ofReal_im, neg_zero, ne_eq,
      not_true_eq_false, or_false, not_lt]
    exact neg_nonpos.mpr u.property⟩
  invFun z := ⟨-z.val.re, by
    have hz := z.property
    simp only [mem_compl_iff, Complex.mem_slitPlane_iff, not_or, not_lt, ne_eq,
      not_not] at hz
    exact neg_nonneg.mpr hz.1⟩
  left_inv u := by ext; simp
  right_inv z := by
    apply Subtype.ext
    apply Complex.ext
    · simp
    · have hz := z.property
      simp only [mem_compl_iff, Complex.mem_slitPlane_iff, not_or, not_lt, ne_eq,
        not_not] at hz
      simpa using hz.2.symm
  continuous_toFun := by fun_prop
  continuous_invFun := continuous_induced_rng.mpr
    (Complex.continuous_re.comp continuous_subtypeVal).neg

/-- The explicit parametrization of the deleted real ray. -/
def fibreSlitComplement : Fibre ≃ₜ (Complex.slitPlaneᶜ : Set ℂ) :=
  fibreHalfLine.trans halfLineSlitComplement

@[simp] theorem fibreSlitComplement_zero :
    (fibreSlitComplement fibreZero : ℂ) = 0 := by
  simp [fibreSlitComplement, fibreHalfLine, halfLineSlitComplement, fibreZero]

variable {X : Type*} [TopologicalSpace X]

/-- The carrier of one attachment. Its topology depends on the old-plane chart. -/
def Attached (_e : X ≃ₜ Complex.slitPlane) := X ⊕ Fibre

/-- The explicit bijection from the attachment carrier to the complex plane. -/
def coordinateEquiv (e : X ≃ₜ Complex.slitPlane) : Attached e ≃ ℂ := by
  classical
  exact (e.toEquiv.sumCongr fibreSlitComplement.toEquiv).trans
    (Equiv.Set.sumCompl Complex.slitPlane)

instance (e : X ≃ₜ Complex.slitPlane) : TopologicalSpace (Attached e) :=
  TopologicalSpace.induced (coordinateEquiv e) inferInstance

/-- The old stage inclusion. -/
def old (e : X ≃ₜ Complex.slitPlane) (x : X) : Attached e := Sum.inl x

/-- The newly attached fibre inclusion. -/
def fibre (e : X ≃ₜ Complex.slitPlane) (t : Fibre) : Attached e := Sum.inr t

/-- The new fibre's origin. -/
def origin (e : X ≃ₜ Complex.slitPlane) : Attached e := fibre e fibreZero

/-- The attachment is a plane by the defining coordinate bijection. -/
def coordinate (e : X ≃ₜ Complex.slitPlane) : Attached e ≃ₜ ℂ :=
  (coordinateEquiv e).toHomeomorphOfIsInducing (.induced _)

@[simp] theorem coordinate_old (e : X ≃ₜ Complex.slitPlane) (x : X) :
    coordinate e (old e x) = (e x : ℂ) := rfl

@[simp] theorem coordinate_fibre (e : X ≃ₜ Complex.slitPlane) (t : Fibre) :
    coordinate e (fibre e t) = (fibreSlitComplement t : ℂ) := rfl

@[simp] theorem coordinate_origin (e : X ≃ₜ Complex.slitPlane) :
    coordinate e (origin e) = 0 := by
  simpa only [origin, coordinate_fibre] using fibreSlitComplement_zero

/-- The given old topology is preserved by an open embedding. -/
theorem isOpenEmbedding_old (e : X ≃ₜ Complex.slitPlane) : IsOpenEmbedding (old e) := by
  apply (coordinate e).isOpenEmbedding.of_comp
  exact Complex.isOpen_slitPlane.isOpenEmbedding_subtypeVal.comp e.isOpenEmbedding

/-- The new fibre is a closed embedded half-open interval. -/
theorem isClosedEmbedding_fibre (e : X ≃ₜ Complex.slitPlane) :
    IsClosedEmbedding (fibre e) := by
  apply IsClosedEmbedding.of_comp (hg := (coordinate e).isEmbedding)
  exact Complex.isOpen_slitPlane.isClosed_compl.isClosedEmbedding_subtypeVal.comp
    fibreSlitComplement.isClosedEmbedding

/-- Deleting the nonpositive real ray leaves a dense complex domain. -/
theorem dense_slitPlane : Dense Complex.slitPlane := by
  rw [Metric.dense_iff]
  intro z ε hε
  by_cases hz : z ∈ Complex.slitPlane
  · exact ⟨z, Metric.mem_ball_self hε, hz⟩
  · have him : z.im = 0 := by
      by_contra him
      exact hz (Or.inr him)
    let w := z + ((ε / 2 : ℝ) : ℂ) * Complex.I
    refine ⟨w, ?_, Or.inr ?_⟩
    · rw [Metric.mem_ball, dist_eq_norm]
      simp only [w, add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_eq_abs,
        Complex.norm_I, mul_one, abs_of_pos (half_pos hε)]
      exact half_lt_self hε
    · simpa [w, him] using (ne_of_gt (half_pos hε))

/-- The old stage is dense in the completed attachment. -/
theorem denseRange_old (e : X ≃ₜ Complex.slitPlane) : DenseRange (old e) := by
  have hsub : DenseRange (Subtype.val : Complex.slitPlane → ℂ) := by
    simpa only [DenseRange, Subtype.range_coe] using dense_slitPlane
  have hchart := hsub.comp e.surjective.denseRange continuous_subtypeVal
  have hwhole := (coordinate e).symm.surjective.denseRange.comp hchart
    (coordinate e).symm.continuous
  convert hwhole using 1
  funext x
  apply (coordinate e).injective
  simp

/-- The closed coordinate disk of radius `r` at the new origin. -/
def originDisk (e : X ≃ₜ Complex.slitPlane) (r : ℝ) : Set (Attached e) :=
  coordinate e ⁻¹' Metric.closedBall 0 r

/-- Coordinate disks are compact. -/
theorem isCompact_originDisk (e : X ≃ₜ Complex.slitPlane) (r : ℝ) :
    IsCompact (originDisk e r) :=
  (coordinate e).isCompact_preimage.mpr (isCompact_closedBall (0 : ℂ) r)

/-- Every positive-radius coordinate disk is a neighborhood of the new origin. -/
theorem originDisk_mem_nhds (e : X ≃ₜ Complex.slitPlane) {r : ℝ} (hr : 0 < r) :
    originDisk e r ∈ 𝓝 (origin e) := by
  exact (coordinate e).continuous.continuousAt.preimage_mem_nhds
    (by simpa using Metric.closedBall_mem_nhds (0 : ℂ) hr)

/-- The old part of an origin disk is exactly its prescribed coordinate trace. -/
theorem old_preimage_originDisk (e : X ≃ₜ Complex.slitPlane) (r : ℝ) :
    old e ⁻¹' originDisk e r = {x | ‖(e x : ℂ)‖ ≤ r} := by
  ext x
  simp [originDisk, Metric.mem_closedBall, dist_zero_right]

/-- The positive real radius in the old chart approaches the new fibre's origin. -/
def incoming (e : X ≃ₜ Complex.slitPlane) (r : ℝ) : Attached e :=
  (coordinate e).symm (r : ℂ)

@[simp] theorem incoming_zero (e : X ≃ₜ Complex.slitPlane) :
    incoming e 0 = origin e := by
  apply (coordinate e).injective
  simp [incoming]

/-- The incoming radius, including its new endpoint, is continuous. -/
theorem continuous_incoming (e : X ≃ₜ Complex.slitPlane) : Continuous (incoming e) :=
  (coordinate e).symm.continuous.comp Complex.continuous_ofReal

/-- Positive parameters of the incoming radius belong to the old stage. -/
theorem incoming_pos (e : X ≃ₜ Complex.slitPlane) {r : ℝ} (hr : 0 < r) :
    incoming e r = old e (e.symm ⟨(r : ℂ), Or.inl hr⟩) := by
  apply (coordinate e).injective
  simp [incoming]

/-- The old incoming arc converges to the new origin. -/
theorem tendsto_incoming_zero (e : X ≃ₜ Complex.slitPlane) :
    Tendsto (incoming e) (𝓝[>] 0) (𝓝 (origin e)) := by
  simpa only [incoming_zero] using
    (continuous_incoming e).continuousAt (x := 0) |>.mono_left
      (nhdsWithin_le_nhds (s := Ioi (0 : ℝ)))

end TopologyByExample.PrueferAttachment
