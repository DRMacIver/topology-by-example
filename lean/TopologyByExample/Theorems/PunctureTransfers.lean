/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalParovicenko
public import TopologyByExample.Operators.ConsolidatedPart01
public import Mathlib.Topology.Separation.Regular

/-!
# Homeomorphisms and closed subspaces of punctures

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace OnePoint
namespace TopologyByExample.SpecialPoints

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism restricts to the corresponding punctures. -/
def puncturedHomeomorph (e : X ≃ₜ Y) (p : X) : Punctured p ≃ₜ Punctured (e p) :=
  e.subtype fun _ ↦ e.injective.ne_iff.symm

/-- P-points are preserved by homeomorphisms. -/
theorem IsPPoint.homeomorph {p : X} (hp : IsPPoint p) (e : X ≃ₜ Y) : IsPPoint (e p) := by
  have h : IsPPoint (e.symm (e p)) := by simpa only [e.symm_apply_apply] using hp
  exact h.of_isInducing e.symm.isInducing

/-- Removing infinity from a one-point compactification recovers the original space. -/
def onePointPunctureHomeomorph (X : Type*) [TopologicalSpace X] :
    X ≃ₜ Punctured (∞ : OnePoint X) :=
  OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr OnePoint.compl_infty.symm)

/-- A punctured closed subspace is closed in the ambient puncture. -/
theorem isClosedEmbedding_punctured_inclusion {K : Set X} (hK : IsClosed K)
    {p : X} (hp : p ∈ K) :
    IsClosedEmbedding (fun x : Punctured (⟨p, hp⟩ : K) ↦
      (⟨x.val.val, fun he ↦ x.property (Subtype.ext he)⟩ : Punctured p)) := by
  let f : Punctured (⟨p, hp⟩ : K) → Punctured p :=
    fun x ↦ ⟨x.val.val, fun he ↦ x.property (Subtype.ext he)⟩
  have hf : IsEmbedding f := by
    refine ⟨?_, ?_⟩
    · have hc : IsInducing ((Subtype.val : Punctured p → X) ∘ f) := by
        change IsInducing ((Subtype.val : K → X) ∘
          (Subtype.val : Punctured (⟨p, hp⟩ : K) → K))
        exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
      exact IsInducing.subtypeVal.of_comp_iff.mp hc
    · intro x y he
      exact Subtype.ext (Subtype.ext (congrArg (fun z : Punctured p ↦ z.val) he))
  refine ⟨hf, ?_⟩
  have he : range f = (Subtype.val : Punctured p → X) ⁻¹' K := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact y.val.property
    · intro hx
      exact ⟨⟨⟨x.val, hx⟩, fun he ↦ x.property (congrArg Subtype.val he)⟩, Subtype.ext rfl⟩
  rw [he]
  exact hK.preimage continuous_subtypeVal

/-- Normality of an ambient puncture would imply normality of every closed subspace puncture. -/
theorem normalSpace_closed_puncture {K : Set X} (hK : IsClosed K)
    {p : X} (hp : p ∈ K) [NormalSpace (Punctured p)] :
    NormalSpace (Punctured (⟨p, hp⟩ : K)) :=
  (isClosedEmbedding_punctured_inclusion hK hp).normalSpace

end TopologyByExample.SpecialPoints
