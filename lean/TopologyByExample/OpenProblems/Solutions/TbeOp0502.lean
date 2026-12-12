/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Crooked
public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Nesting

/-!
# A hereditarily indecomposable tree-like continuum without the fixed-point property

This gives the negative answer to Rogers's Question 7 (TBE-OP-0502). The result is
the period-one case of P. Minc, *A hereditarily indecomposable tree-like continuum
without the fixed point property*, Trans. Amer. Math. Soc. 352 (2000), Theorem 1.1.

We adapt Minc’s perturbation method and pass to a natural extension.
Here we use a subcontinuum of Lucas Wiman's labelled example in
`TreeLike.PeriodicPointFree`. The perturbation on a dense ray comes from an odd
degree-two lift on the real line. We obtain crooked iterates at all scales by
the Baire theorem and detect nesting of subcontinua through the scaled
interval projections. The itinerary shift on the split fibres prevents fixed
points. The shift of the natural extension is a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

open Opit1GeneralContinuaAlgCp

/-- A hereditarily indecomposable tree-like metric continuum can admit
a fixed-point-free homeomorphism. -/
theorem counterexample : ∃ (X : Type) (_ : TopologicalSpace X),
    IsTreeLikeContinuum X ∧ IsHereditarilyIndecomposable X ∧
      ∃ f : X ≃ₜ X, ∀ x, f x ≠ x := by
  obtain ⟨v⟩ := exists_scalar
  refine ⟨TreeLike.natExt (perturb v), inferInstance,
    TreeLike.treeLike_natExt _ core_treeLike (perturb_surjective v),
    hereditary_perturb v, TreeLike.shift (perturb v), fun x hx => ?_⟩
  exact perturb_no_fixed v (TreeLike.proj (perturb v) 0 x)
    (congrArg (TreeLike.proj (perturb v) 0) hx)

/-- Rogers's Question 7 has a negative answer. -/
theorem not_rogers : ¬ RogersHereditarilyIndecomposableTreeLikeFPP := by
  obtain ⟨X, _, ht, hh, f, hf⟩ := counterexample
  intro h
  obtain ⟨x, hx⟩ := h X ht hh _ f.continuous
  exact hf x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0502
