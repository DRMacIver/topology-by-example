/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductPacking
public import TopologyByExample.Spaces.FiniteBooleanPower

/-!
# The Boolean subspace of a weak product

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

open OpenProblems.Solutions.SigmaProductCantorCube

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable [∀ i, T1Space (X i)] [∀ i, Nontrivial (X i)]

theorem boolean_embedding (b : ∀ i, X i) :
    ∃ f : SigmaProduct I → Space b, IsEmbedding f := by
  choose d hd using fun i ↦ exists_ne (b i)
  let f : SigmaProduct I → Space b := fun x ↦ ⟨fun i ↦ bit b d i (x.val i),
    (show {i | x.val i = true}.Finite from x.property).subset fun i hi ↦
      by_contra fun h ↦ hi (ite_eq_right h)⟩
  have he : IsEmbedding (Subtype.val ∘ f) :=
    (IsEmbedding.piMap (bit_embedding b d hd)).comp IsEmbedding.subtypeVal
  exact ⟨f, IsEmbedding.of_comp (IsInducing.subtypeVal.continuous_iff.mpr he.continuous)
    continuous_subtypeVal he⟩

theorem not_completely_normal [Uncountable I] : ¬ CompletelyNormalSpace (Space b) := by
  intro h
  obtain ⟨f, hf⟩ := boolean_embedding b
  exact FiniteBooleanPower.not_completelyNormal hf.isInducing.completelyNormalSpace

end TopologyByExample.WeakProduct
