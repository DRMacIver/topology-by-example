/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Restriction
public import TopologyByExample.Theorems.Banach.HomogeneousSplitting

/-!
# Topological splitting of a restriction operator

Any continuous choice of extensions from a closed set gives a product
decomposition. Its coordinates are restriction and the residual on the
open complement. The same formulas work with homogeneous or Lipschitz
choices, and retain these features in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ZeroAtInfty NNReal

namespace TopologyByExample.BanachCK

open Banach

variable {K E : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set K}
  (hA : IsClosed A) {s : C(A, E) → C(K, E)} (hs : Continuous s)
  (hr : ∀ f (x : A), s f x = f x)

/-- Reorder the two factors and identify the kernel by restriction to the complement. -/
def restrictionCoordinates :
    (vectorRestrictionKernel E A × C(A, E)) ≃L[ℝ] C(A, E) × C₀(↥(Aᶜ), E) :=
  (ContinuousLinearEquiv.prodComm ℝ _ _).trans
    ((ContinuousLinearEquiv.refl ℝ _).prodCongr
      (vectorRestrictionKernelEquiv E hA).toContinuousLinearEquiv)

/-- Split off the functions on a closed subspace using a continuous choice of extensions. -/
def splitRestrictionHomeomorph : C(K, E) ≃ₜ C(A, E) × C₀(↥(Aᶜ), E) :=
  (sectionProdHomeomorph (vectorRestrictCLM E A) rfl hs
    (fun f ↦ ContinuousMap.ext (hr f))).trans (restrictionCoordinates hA).toHomeomorph

/-- The first coordinate is restriction. -/
@[simp] theorem splitRestrictionHomeomorph_fst (f : C(K, E)) :
    (splitRestrictionHomeomorph hA hs hr f).1 = vectorRestrictCLM E A f := rfl

/-- The residual off the closed set gives the second coordinate. -/
@[simp] theorem splitRestrictionHomeomorph_snd (f : C(K, E)) (x : ↥(Aᶜ)) :
    (splitRestrictionHomeomorph hA hs hr f).2 x = f x - s (vectorRestrictCLM E A f) x := rfl

/-- Reconstruction by adding the chosen extension to the residual, extended by zero. -/
theorem splitRestrictionHomeomorph_symm (f : C(A, E)) (g : C₀(↥(Aᶜ), E)) :
    (splitRestrictionHomeomorph hA hs hr).symm (f, g) =
      extendZero hA.isOpen_compl g + s f := rfl

/-- Homogeneity of the extension operator gives homogeneity of the splitting. -/
theorem splitRestrictionHomeomorph_smul (hm : ∀ (r : ℝ) f, s (r • f) = r • s f)
    (r : ℝ) (f : C(K, E)) :
    splitRestrictionHomeomorph hA hs hr (r • f) = r • splitRestrictionHomeomorph hA hs hr f := by
  rw [splitRestrictionHomeomorph, Homeomorph.trans_apply, Homeomorph.trans_apply,
    sectionProdHomeomorph_smul _ _ _ _ hm]
  exact map_smul (restrictionCoordinates hA) _ _

variable [CompactSpace A]

/-- A Lipschitz extension operator gives bi-Lipschitz coordinates. -/
theorem lipschitz_splitRestrictionHomeomorph {c : ℝ≥0} (hl : LipschitzWith c s) :
    ∃ b d : ℝ≥0, LipschitzWith b (splitRestrictionHomeomorph hA hl.continuous hr) ∧
      LipschitzWith d (splitRestrictionHomeomorph hA hl.continuous hr).symm := by
  obtain ⟨_, _, h, h'⟩ := lipschitz_sectionProdHomeomorph (vectorRestrictCLM E A) rfl hl
    (fun f ↦ ContinuousMap.ext (hr f))
  let a := restrictionCoordinates (E := E) hA
  have hf := a.lipschitzWith.comp h
  have hi := h'.comp a.symm.lipschitzWith
  exact ⟨_, _, hf, hi⟩

end TopologyByExample.BanachCK
