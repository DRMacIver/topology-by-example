/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BartleGraves
public import TopologyByExample.Theorems.Banach.OpenSplitting
public import TopologyByExample.Theorems.Banach.RadialNormalization

/-!
# Homogeneous splittings of Banach spaces

The Bartle–Graves section splits a bounded surjection as projection
onto a factor by a homogeneous homeomorphism. In the case of the quotient
by a closed subspace, we may also arrange that the splitting preserves
norms and still fixes the subspace pointwise. Radial adjustment can
change the second projection, so the two conclusions are stated separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function NormedSpace
open scoped NNReal

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A Lipschitz section gives explicit Lipschitz bounds on the splitting
and its inverse. -/
theorem lipschitz_sectionProdHomeomorph (q : E →L[ℝ] F) {S : Submodule ℝ E}
    (hk : S = q.ker) {s : F → E} {C : ℝ≥0} (hs : LipschitzWith C s) (hr : RightInverse s q) :
    ∃ D D' : ℝ≥0, LipschitzWith D (sectionProdHomeomorph q hk hs.continuous hr) ∧
      LipschitzWith D' (sectionProdHomeomorph q hk hs.continuous hr).symm := by
  have h (x : E) : x - s (q x) ∈ S := by
    rw [hk]
    change q (x - s (q x)) = 0
    rw [map_sub, hr, sub_self]
  exact ⟨_, _, ((LipschitzWith.id.sub (hs.comp q.lipschitzWith)).subtype_mk h).prodMk
    q.lipschitzWith, ((LipschitzWith.subtypeVal (S : Set E)).comp LipschitzWith.prod_fst).add
      (hs.comp LipschitzWith.prod_snd)⟩

variable [CompleteSpace E]

/-- Homogeneous splitting over a surjective bounded linear map. -/
theorem exists_homogeneous_prodHomeomorph [CompleteSpace F] (q : E →L[ℝ] F)
    {S : Submodule ℝ E} (hk : S = q.ker) (hq : Surjective q) :
    ∃ e : E ≃ₜ S × F, (∀ (r : ℝ) (x : E), e (r • x) = r • e x) ∧
      (∀ x, (e x).2 = q x) ∧ ∀ x : S, e x.val = (x, 0) := by
  obtain ⟨s, hs, hr, hm, -⟩ := exists_continuous_homogeneous_section q hq
  have hz : s 0 = 0 := by simpa using hm 0 0
  exact ⟨_, sectionProdHomeomorph_smul q hk hs hr hm, sectionProdHomeomorph_snd q hk hs hr,
    sectionProdHomeomorph_apply_submodule q hk hs hr hz⟩

variable (S : Submodule ℝ E) [IsClosed (S : Set E)]

/-- A real Banach space splits homogeneously over every closed subspace quotient. -/
theorem exists_homogeneous_submoduleProdHomeomorph :
    ∃ e : E ≃ₜ S × (E ⧸ S), (∀ (r : ℝ) (x : E), e (r • x) = r • e x) ∧
      (∀ x, (e x).2 = S.mkQ x) ∧ ∀ x : S, e x.val = (x, 0) :=
  exists_homogeneous_prodHomeomorph S.mkQL S.ker_mkQ.symm S.mkQ_surjective

/-- A homogeneous norm-preserving splitting fixing the given subspace pointwise. -/
theorem exists_normPreserving_submoduleProdHomeomorph :
    ∃ e : E ≃ₜ S × (E ⧸ S), (∀ (r : ℝ) (x : E), e (r • x) = r • e x) ∧
      (∀ x, ‖e x‖ = ‖x‖) ∧ ∀ x : S, e x.val = (x, 0) := by
  obtain ⟨e, hm, -, he⟩ := exists_homogeneous_submoduleProdHomeomorph S
  refine ⟨_, radialHomeomorph_smul e hm, norm_radialHomeomorph e hm, fun x ↦ ?_⟩
  change ‖x‖ • normalize (e x.val) = (x, 0)
  have hn : ‖(x, (0 : E ⧸ S))‖ = ‖x‖ := by simp [Prod.norm_def]
  rw [he, ← hn, norm_smul_normalize]

end TopologyByExample.Banach
