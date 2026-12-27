/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.ClosedSplitting

/-!
# Norm-preserving reconstruction from a closed subspace and its complement

Radially normalize the inverse of the restriction splitting. On the two
coordinate axes the original reconstruction already has the right norm.
Hence the normalized map still agrees with the chosen extension operator
on the first axis and extension by zero on the second axis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function NormedSpace
open scoped ZeroAtInfty NNReal

namespace TopologyByExample.BanachCK

open Banach

variable {K E : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set K} [CompactSpace A]
  (hA : IsClosed A) {s : C(A, E) → C(K, E)} (hs : Continuous s)
  (hr : ∀ f (x : A), s f x = f x) (hm : ∀ (r : ℝ) f, s (r • f) = r • s f)

omit [CompactSpace A] in
/-- Extending by zero on a closed subset preserves the norm. -/
theorem norm_extendZero_compl (g : C₀(↥(Aᶜ), E)) : ‖extendZero hA.isOpen_compl g‖ = ‖g‖ :=
  (vectorRestrictionKernelEquiv E hA).symm.norm_map g

/-- Adjust the radial coordinate of reconstruction to preserve norms. -/
def reconstruction : (C(A, E) × C₀(↥(Aᶜ), E)) ≃ₜ C(K, E) :=
  radialHomeomorph (splitRestrictionHomeomorph hA hs hr).symm
    (symm_smul_of_homogeneous _ (splitRestrictionHomeomorph_smul hA hs hr hm))

/-- The adjusted reconstruction preserves the maximum norm. -/
@[simp] theorem norm_reconstruction (p : C(A, E) × C₀(↥(Aᶜ), E)) :
    ‖reconstruction hA hs hr hm p‖ = ‖p‖ := norm_radialHomeomorph _ _ _

/-- The adjusted reconstruction still commutes with real scalars. -/
theorem reconstruction_smul (r : ℝ) (p : C(A, E) × C₀(↥(Aᶜ), E)) :
    reconstruction hA hs hr hm (r • p) = r • reconstruction hA hs hr hm p :=
  radialHomeomorph_smul _ _ _ _

/-- The first coordinate axis is sent to the given norm-preserving extensions. -/
theorem reconstruction_fst (hn : ∀ f, ‖s f‖ = ‖f‖) (f : C(A, E)) :
    reconstruction hA hs hr hm (f, 0) = s f := by
  have hz : extendZero hA.isOpen_compl (0 : C₀(↥(Aᶜ), E)) = 0 :=
    norm_eq_zero.mp ((norm_extendZero_compl hA _).trans norm_zero)
  change ‖(f, (0 : C₀(↥(Aᶜ), E)))‖ • normalize
    ((splitRestrictionHomeomorph hA hs hr).symm (f, 0)) = _
  rw [Prod.norm_def, norm_zero, max_eq_left (norm_nonneg _),
    splitRestrictionHomeomorph_symm, hz, zero_add, ← hn, norm_smul_normalize]

/-- The second coordinate axis is sent to the functions extended by zero. -/
theorem reconstruction_snd (g : C₀(↥(Aᶜ), E)) :
    reconstruction hA hs hr hm (0, g) = extendZero hA.isOpen_compl g := by
  have hz : s 0 = 0 := by simpa only [zero_smul] using hm 0 0
  change ‖((0 : C(A, E)), g)‖ • normalize
    ((splitRestrictionHomeomorph hA hs hr).symm (0, g)) = _
  rw [Prod.norm_def, norm_zero, max_eq_right (norm_nonneg _),
    splitRestrictionHomeomorph_symm, hz, add_zero, ← norm_extendZero_compl hA g,
    norm_smul_normalize]

/-- A Lipschitz extension operator gives a bi-Lipschitz reconstruction. -/
theorem lipschitz_reconstruction {c : ℝ≥0} (hl : LipschitzWith c s) :
    ∃ b d : ℝ≥0, LipschitzWith b (reconstruction hA hl.continuous hr hm) ∧
      LipschitzWith d (reconstruction hA hl.continuous hr hm).symm := by
  obtain ⟨_, _, h, h'⟩ := lipschitz_splitRestrictionHomeomorph hA hr hl
  let a := splitRestrictionHomeomorph hA hl.continuous hr
  have ha := splitRestrictionHomeomorph_smul hA hl.continuous hr hm
  have hf := lipschitz_radialHomeomorph a.symm (symm_smul_of_homogeneous a ha) h' h
  have hi := lipschitz_radialHomeomorph a ha h h'
  exact ⟨_, _, hf, hi⟩

end TopologyByExample.BanachCK
