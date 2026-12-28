/-
Copyright (c) 2026 The Tau Ceti contributors, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors, David R. MacIver
-/
-- Adapted for Topology by Example. See the ComplexDynamics port notes.
module

public import TauCeti.AlgebraicTopology.Part01
public import Mathlib.Algebra.Category.ModuleCat.Biproducts
public import Mathlib.Algebra.Category.ModuleCat.Products
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.DirectSum.Basis

/-!
# Counting path components by reduced homology

These consequences of the degree-zero coproduct isomorphism use the same reduced
homology as the Hilbert–Smith development. Extracted from
`TauCeti.AlgebraicTopology.Singular.Reduced` for the proof of Jordan–Brouwer separation.

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open CategoryTheory Limits AlgebraicTopology

universe w

namespace TauCeti

section Rank

variable {K : Type w} [Ring K] [StrongRankCondition K]

/-- **The rank of reduced zeroth homology counts path components.** With coefficients in a ring
with the strong rank condition, such as a field, the rank of the reduced zeroth singular homology
of `X` is the number of path components of `X` other than that of a chosen point `x`. -/
theorem rank_reducedSingularHomologyFunctor_zero {X : TopCat.{w}} (x : X) :
    Module.rank K ((reducedSingularHomologyFunctor (ModuleCat.of K K) 0).obj X) =
      Cardinal.mk {c : ZerothHomotopy X // c ≠ ZerothHomotopy.mk x} := by
  classical
  have := ((ModuleCat.coprodIsoDirectSum _).symm ≪≫
    (reducedSingularHomology₀Iso (ModuleCat.of K K) x).symm).toLinearEquiv.rank_eq
  simpa only [rank_directSum, Module.rank_self, Cardinal.sum_const', mul_one] using this.symm

end Rank

/-- A nonempty space whose reduced zeroth singular homology vanishes, with coefficients in a
nontrivial ring, is path-connected. This is the converse of
`TauCeti.isZero_reducedSingularHomologyFunctor_zero`. -/
theorem pathConnectedSpace_of_isZero_reducedSingularHomologyFunctor_zero {K : Type w} [Ring K]
    [Nontrivial K] {X : TopCat.{w}} [Nonempty X]
    (h : IsZero ((reducedSingularHomologyFunctor (ModuleCat.of K K) 0).obj X)) :
    PathConnectedSpace X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  -- Every summand `K` of the coproduct `reducedSingularHomology₀Iso` is a retract of it, so
  -- there is no path component other than that of `x`.
  have hc : ∀ c : ZerothHomotopy X, c = .mk x := fun c ↦ by_contra fun hc ↦
    not_subsingleton K <| ModuleCat.subsingleton_of_isZero <|
      (h.of_iso (reducedSingularHomology₀Iso (ModuleCat.of K K) x).symm).of_mono
        (Sigma.ι (fun _ : {c : ZerothHomotopy X // c ≠ .mk x} ↦ ModuleCat.of K K) ⟨c, hc⟩)
  exact pathConnectedSpace_iff_zerothHomotopy.2 ⟨⟨.mk x⟩, ⟨fun c d ↦ by rw [hc c, hc d]⟩⟩

end TauCeti
