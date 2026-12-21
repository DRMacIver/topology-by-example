/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightSigma.Base
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.ZeroDimensionalUnions
import Mathlib.NumberTheory.Real.Irrational

/-!
# A cover of the sigma subspace by two zero-dimensional pieces

Each point avoids one of the two dense sets of cuts in every coordinate.
The corresponding piece embeds into a power of the complement of that set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TightSigma

private def avoiding (D : Set ℝ) : Set Space := {x | ∀ i, x.val i ∉ D}

private theorem avoiding_zero {D : Set ℝ} (hd : Dense D) :
    ZeroDimensionalSpace (avoiding D) := by
  have hz : ZeroDimensionalSpace (Dᶜ : Set ℝ) := by
    apply PolishSpaces.zeroDimensional_of_embedding_real_dense_compl IsEmbedding.subtypeVal
    rwa [Subtype.range_coe, compl_compl]
  have hp : ZeroDimensionalSpace (ℝ → ↥(Dᶜ : Set ℝ)) :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  let f : avoiding D → ℝ → ↥(Dᶜ : Set ℝ) := fun x i ↦ ⟨x.val.val i, x.property i⟩
  have hval : IsInducing (Subtype.val : Space → ℝ → ℝ) := ⟨rfl⟩
  have hf : IsInducing f := (IsInducing.piMap (fun _ : ℝ ↦
    IsInducing.subtypeVal (t := Dᶜ))).of_comp_iff.mp
      (hval.comp IsInducing.subtypeVal)
  exact hf.hasSmallInductiveDimensionLT hp

/-- At most one cut coordinate suffices for a two-piece zero-dimensional cover. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  let R := range ((↑) : ℚ → ℝ) \ {0}
  let S := range (fun q : ℚ ↦ √2 + q) \ {0}
  have hr : Dense R := Dense.sdiff_singleton Rat.denseRange_cast 0
  have hs : Dense S := Dense.sdiff_singleton
    ((Homeomorph.addLeft (√2)).surjective.denseRange.comp Rat.denseRange_cast
      (Homeomorph.addLeft (√2)).continuous) 0
  have hd : Disjoint R S := by
    apply disjoint_left.mpr
    rintro _ ⟨⟨p, rfl⟩, _⟩ ⟨⟨q, he⟩, _⟩
    exact (irrational_sqrt_two.add_ratCast q).ne_rat p he
  apply PolishSpaces.countableDimensionalSpace_of_union (avoiding R) (fun _ ↦ avoiding S) _
    (avoiding_zero hr) (fun _ ↦ avoiding_zero hs)
  refine eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr fun hx ↦ ?_
  obtain ⟨i, hi⟩ := not_forall_not.mp hx
  refine mem_iUnion.mpr ⟨0, fun j hj ↦ ?_⟩
  have he : i = j := x.property.2
    ⟨Or.inl hi.1, hi.2⟩
    ⟨Or.inr hj.1, hj.2⟩
  exact disjoint_left.mp hd hi (he.symm ▸ hj)

end TopologyByExample.TightSigma
