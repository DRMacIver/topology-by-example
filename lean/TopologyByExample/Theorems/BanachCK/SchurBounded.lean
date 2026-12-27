/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.StoneCechScattered
import TopologyByExample.Theorems.Banach.Sequence.Separable

/-!
# The Schur property and quotients of bounded continuous functions

For nonempty X and nontrivial real Banach E, the dual of Cᵇ(X,E)
is Schur exactly when the Stone–Čech compactification of X is scattered
and E has Schur dual. In the latter coefficient class one can test
scatteredness by the absence of ℓ² quotients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function
open scoped BoundedContinuousFunction lp

namespace TopologyByExample.BanachCK

open Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Bounded continuous functions with Schur coefficient dual have Schur
dual when the Stone–Čech compactification is scattered. -/
theorem hasSchurProperty_dual_bounded [CompleteSpace E] [ScatteredSpace (StoneCech X)]
    (h : HasSchurProperty (StrongDual ℝ E)) :
    HasSchurProperty (StrongDual ℝ (X →ᵇ E)) :=
  (hasSchurProperty_dual h).dual_of_surjective
    (q := stoneCechEquivOfScattered.toLinearIsometry.toContinuousLinearMap)
    stoneCechEquivOfScattered.surjective

variable [Nontrivial E]

/-- Failure of scatteredness of the Stone–Čech compactification suffices
for a quotient onto ℓ². -/
theorem exists_l2_quotient_of_not_scattered_stoneCech (E : Type*) [NormedAddCommGroup E]
    [NormedSpace ℝ E] [Nontrivial E] (h : ¬ ScatteredSpace (StoneCech X)) :
    ∃ q : (X →ᵇ E) →L[ℝ] ℓ²(ℕ, ℝ), Surjective q := by
  obtain ⟨q, hq, -⟩ := exists_l2_quotient_of_not_scattered h
  obtain ⟨r, hr⟩ := exists_scalar_stoneCech_quotient (X := X) E
  exact ⟨q.comp r, hq.comp hr⟩

variable [CompleteSpace E]

/-- Characterization of the Schur property for duals of bounded functions. -/
theorem hasSchurProperty_dual_bounded_iff [Nonempty X] :
    HasSchurProperty (StrongDual ℝ (X →ᵇ E)) ↔
      ScatteredSpace (StoneCech X) ∧ HasSchurProperty (StrongDual ℝ E) := by
  refine ⟨fun h ↦ ?_, fun ⟨_, h⟩ ↦ hasSchurProperty_dual_bounded h⟩
  obtain ⟨r, hr⟩ := exists_scalar_stoneCech_quotient (X := X) E
  have : ScatteredSpace (StoneCech X) :=
    scatteredSpace_of_hasSchurProperty_dual (h.dual_of_surjective hr)
  have : Nonempty (StoneCech X) := Nonempty.map stoneCechUnit ‹Nonempty X›
  let e := (stoneCechEquivOfScattered (𝕜 := ℝ) (X := X) (E := E)).symm
  exact hasSchurProperty_dual_iff.mp (h.dual_of_surjective
    (q := e.toLinearIsometry.toContinuousLinearMap) e.surjective)

/-- A quotient test for scatteredness of the compactification. -/
theorem scatteredSpace_stoneCech_iff_no_l2_quotient (h : HasSchurProperty (StrongDual ℝ E)) :
    ScatteredSpace (StoneCech X) ↔ ∀ q : (X →ᵇ E) →L[ℝ] ℓ²(ℕ, ℝ), ¬ Surjective q := by
  refine ⟨fun _ ↦ (hasSchurProperty_dual_bounded h).not_surjective_lp
    (by norm_num) (by norm_num), fun hs ↦ ?_⟩
  by_contra hn
  obtain ⟨q, hq⟩ := exists_l2_quotient_of_not_scattered_stoneCech E hn
  exact hs q hq

/-- A compact operator test for scatteredness of the compactification. -/
theorem scatteredSpace_stoneCech_iff_compact_to_l2 (h : HasSchurProperty (StrongDual ℝ E)) :
    ScatteredSpace (StoneCech X) ↔ ∀ q : (X →ᵇ E) →L[ℝ] ℓ²(ℕ, ℝ), IsCompactOperator q := by
  refine ⟨fun _ q ↦ (hasSchurProperty_dual_bounded h).isCompactOperator_of_dual q
    (isReflexive_lp ℕ (by norm_num) (by norm_num)),
    fun hs ↦ (scatteredSpace_stoneCech_iff_no_l2_quotient h).mpr ?_⟩
  exact fun q hq ↦ infiniteDimensional_lp (finiteDimensional_of_compact_surjection (hs q) hq)

end TopologyByExample.BanachCK
