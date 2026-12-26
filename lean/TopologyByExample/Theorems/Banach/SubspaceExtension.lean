/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HomogeneousSplitting

/-!
# Extending homeomorphisms of closed subspaces

A homeomorphism between two closed subspaces of Banach spaces extends
to the full spaces whenever the quotient spaces are homeomorphic.
One can preserve norms and homogeneity if the original map and the
quotient map have the corresponding properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  (S : Submodule ℝ E) [IsClosed (S : Set E)]

/-- A choice of homogeneous norm-preserving splitting at a closed subspace. -/
def normPreservingSplit : E ≃ₜ S × (E ⧸ S) :=
  (exists_normPreserving_submoduleProdHomeomorph S).choose

/-- The chosen splitting is homogeneous. -/
theorem normPreservingSplit_smul (r : ℝ) (x : E) :
    normPreservingSplit S (r • x) = r • normPreservingSplit S x :=
  (exists_normPreserving_submoduleProdHomeomorph S).choose_spec.1 r x

/-- The chosen splitting preserves norms. -/
@[simp]
theorem norm_normPreservingSplit (x : E) : ‖normPreservingSplit S x‖ = ‖x‖ :=
  (exists_normPreserving_submoduleProdHomeomorph S).choose_spec.2.1 x

/-- The chosen splitting fixes the subspace in the first factor. -/
@[simp]
theorem normPreservingSplit_apply_submodule (x : S) :
    normPreservingSplit S x.val = (x, 0) :=
  (exists_normPreserving_submoduleProdHomeomorph S).choose_spec.2.2 x

variable {S} {T : Submodule ℝ F} [IsClosed (T : Set F)]
  (e : S ≃ₜ T) (q : (E ⧸ S) ≃ₜ (F ⧸ T))

/-- Transport homeomorphisms of the subspaces and quotients to the ambient spaces. -/
def extendSubmoduleHomeomorph : E ≃ₜ F :=
  ((normPreservingSplit S).trans (e.prodCongr q)).trans (normPreservingSplit T).symm

/-- A quotient homeomorphism preserving the origin gives an extension of the subspace map. -/
theorem extendSubmoduleHomeomorph_apply (hq : q 0 = 0) (x : S) :
    extendSubmoduleHomeomorph e q x.val = (e x).val := by
  apply (normPreservingSplit T).injective
  simp [extendSubmoduleHomeomorph, hq]

/-- Extension preserves homogeneity of the input maps. -/
theorem extendSubmoduleHomeomorph_smul
    (he : ∀ (r : ℝ) (x : S), e (r • x) = r • e x)
    (hq : ∀ (r : ℝ) (y : E ⧸ S), q (r • y) = r • q y)
    (r : ℝ) (x : E) :
    extendSubmoduleHomeomorph e q (r • x) = r • extendSubmoduleHomeomorph e q x := by
  apply (normPreservingSplit T).injective
  simp only [extendSubmoduleHomeomorph, Homeomorph.trans_apply, Homeomorph.apply_symm_apply,
    normPreservingSplit_smul]
  exact Prod.ext (he r _) (hq r _)

/-- Extension preserves norms when both input maps do. -/
theorem norm_extendSubmoduleHomeomorph (he : ∀ x, ‖e x‖ = ‖x‖) (hq : ∀ y, ‖q y‖ = ‖y‖)
    (x : E) : ‖extendSubmoduleHomeomorph e q x‖ = ‖x‖ := by
  rw [← norm_normPreservingSplit T, extendSubmoduleHomeomorph, Homeomorph.trans_apply,
    Homeomorph.apply_symm_apply, Homeomorph.trans_apply, ← norm_normPreservingSplit S x]
  simp [Prod.norm_def, he, hq]

include q in
/-- Existence of any homeomorphism of the quotients suffices for extension. -/
theorem exists_extension_of_quotient_homeomorph :
    ∃ H : E ≃ₜ F, ∀ x : S, H x.val = (e x).val := by
  let u := q.trans (Homeomorph.addRight (-(q 0)))
  have hu : u 0 = 0 := add_neg_cancel _
  exact ⟨_, extendSubmoduleHomeomorph_apply e u hu⟩

end TopologyByExample.Banach
