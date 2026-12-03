/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentRelativeControl

/-!
# The new ray and its retained insertion chart

The omitted vertical ray has its explicit half-open interval parametrization.
A rotation and translation of the standard attachment chart places its fibre
on this ray, so later stages retain a concrete tame chart around every compact
head without straightening an arbitrary embedded arc.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- A quarter turn and translation from Cartesian coordinates to the new vertical ray. -/
def rayTurn : (ℝ × ℝ) ≃ₜ ℝ × ℝ where
  toFun p := (p.2, 1 - p.1)
  invFun q := (1 - q.2, q.1)
  left_inv p := by ext <;> simp
  right_inv q := by ext <;> simp
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The same rotation and translation in complex coordinates. -/
def rayPlane : ℂ ≃ₜ ℝ × ℝ := Complex.equivRealProdCLM.toHomeomorph.trans rayTurn

/-- The new fibre parametrizes the omitted vertical ray. -/
def verticalRay (t : Fibre) : ℝ × ℝ := (0, 1 + (fibreHalfLine t : ℝ))

@[simp] theorem rayPlane_fibre (t : Fibre) :
    rayPlane (fibreSlitComplement t) = verticalRay t := by
  simp [rayPlane, rayTurn, fibreSlitComplement, halfLineSlitComplement, verticalRay]

/-- The new fibre is a closed embedded half-open interval in the plane. -/
theorem isClosedEmbedding_verticalRay : IsClosedEmbedding verticalRay := by
  have h := rayPlane.isClosedEmbedding.comp
    (Complex.isOpen_slitPlane.isClosed_compl.isClosedEmbedding_subtypeVal.comp
      fibreSlitComplement.isClosedEmbedding)
  convert h using 1
  funext t
  exact (rayPlane_fibre t).symm

/-- The new fibre fills exactly the central vertical ray from height one upward. -/
theorem range_verticalRay : range verticalRay = {p : ℝ × ℝ | p.1 = 0 ∧ 1 ≤ p.2} := by
  ext p
  constructor
  · rintro ⟨t, rfl⟩
    exact ⟨rfl, le_add_of_nonneg_right (fibreHalfLine t).property⟩
  · rintro ⟨hx, hy⟩
    let u : Ici (0 : ℝ) := ⟨p.2 - 1, sub_nonneg.mpr hy⟩
    refine ⟨fibreHalfLine.symm u, ?_⟩
    simp only [verticalRay, Homeomorph.apply_symm_apply]
    apply Prod.ext
    · exact hx.symm
    · dsimp [u]
      ring

@[simp] theorem verticalRay_zero : verticalRay fibreZero = (0, 1) := by
  simp [verticalRay, fibreHalfLine, fibreZero]

/-- A fixed standard attachment chart maps its new fibre onto the vertical ray. -/
def verticalRayChart : Attached planeSlit ≃ₜ ℝ × ℝ := (coordinate planeSlit).trans rayPlane

@[simp] theorem verticalRayChart_fibre (t : Fibre) :
    verticalRayChart (fibre planeSlit t) = verticalRay t := by
  exact rayPlane_fibre t

/-- The range of the relative slit map is its explicit open target. -/
theorem range_relativeMap (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x) :
    range (relativeMap c) = RelativeTarget c := by
  apply subset_antisymm
  · rintro _ ⟨p, rfl⟩
    exact relativeMap_mem c hc p
  · intro p hp
    obtain ⟨q, _, hq⟩ := relativeMap_surjective c hc hp
    exact ⟨q, hq⟩

/-- The relative slit map is an open embedding into the ambient plane. -/
theorem isOpenEmbedding_relativeMap (c : ℝ → ℝ) (hcont : Continuous c)
    (hc : ∀ x, 0 ≤ c x) : IsOpenEmbedding (relativeMap c) := by
  have ht : IsOpen (RelativeTarget c) :=
    (isOpen_lt continuous_const (hcont.comp continuous_fst)).union
      (isOpen_lt continuous_snd continuous_const)
  exact ht.isOpenEmbedding_subtypeVal.comp (relativeHomeomorph c hcont hc).isOpenEmbedding

/-- A coefficient vanishing exactly at zero leaves precisely the new vertical fibre missing. -/
theorem verticalRay_complementary (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) : range verticalRay = (range (relativeMap c))ᶜ := by
  rw [range_verticalRay, range_relativeMap c hc]
  ext p
  simp only [RelativeTarget, mem_compl_iff, mem_ofPred_eq, not_or, not_lt]
  constructor
  · rintro ⟨hx, hy⟩
    exact ⟨(hzero p.1).mpr hx ▸ le_rfl, hy⟩
  · rintro ⟨hx, hy⟩
    exact ⟨(hzero p.1).mp (le_antisymm hx (hc p.1)), hy⟩

end TopologyByExample.PrueferAttachment
