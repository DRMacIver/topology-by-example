/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Finite
public import TopologyByExample.Theorems.Banach.Selection.Iteration
import TopologyByExample.Theorems.Banach.Reflexivity.Markushevich

/-!
# The selection theorem for reflexive Banach targets

A countably paracompact collectionwise normal domain admits continuous
selections of all lower hemicontinuous maps into the nonempty closed
convex subsets of a real reflexive Banach space. Total biorthogonal
systems give the uniform approximations and completeness turns the
approximations into an exact selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.Banach.IsReflexive

variable {X E : Type*} [TopologicalSpace X] [CollectionwiseNormalSpace X]
  [CountablyParacompactSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Continuous approximate selections into reflexive spaces, including
nonclosed values. -/
theorem hasApproximateSelections (hE : IsReflexive E) : HasApproximateSelections X E := by
  obtain ⟨ι, v, f, hdiag, hoff, hd, ht⟩ := hE.exists_markushevichBasis
  have h : TotalBiorthogonal v f := ⟨hdiag, hoff, ht⟩
  exact fun _ hF hcv hne _ hε ↦ SelectionApproximation.exists_approximate_selection
    hE h hd hF hcv hne hε

/-- **Selection theorem for reflexive spaces** on countably paracompact
collectionwise normal spaces. -/
theorem exists_continuous_selection (hE : IsReflexive E) {F : X → Set E}
    (hF : LowerHemicontinuous F) (hne : ∀ x, (F x).Nonempty)
    (hcv : ∀ x, Convex ℝ (F x)) (hcl : ∀ x, IsClosed (F x)) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ F x := by
  have := hE.completeSpace
  exact hE.hasApproximateSelections.exists_continuous_selection hF hcv hne hcl

end TopologyByExample.Banach.IsReflexive
