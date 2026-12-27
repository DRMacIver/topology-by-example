/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.SchurDual
import TopologyByExample.Theorems.Banach.Sequence.Separable
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Scatteredness characterized by operators on continuous functions

The absence of a quotient onto ℓ² characterizes scatteredness for
C₀ spaces with nonzero Banach coefficients whose dual has the Schur
property. Equivalently all operators into ℓ² are compact, in which
case the target may also be replaced by any reflexive space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function
open scoped ZeroAtInfty lp

namespace TopologyByExample.BanachCK

open Banach

variable {X Y E F : Type*} [TopologicalSpace X] [T2Space X] [TopologicalSpace Y] [T2Space Y]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

namespace C0

variable [WeaklyLocallyCompactSpace X] [WeaklyLocallyCompactSpace Y]

/-- For a scattered base and Schur coefficient dual, all operators into
reflexive spaces are compact. -/
theorem isCompactOperator_of_scattered [ScatteredSpace X]
    (h : HasSchurProperty (StrongDual ℝ E)) (hf : IsReflexive F) (q : C₀(X, E) →L[ℝ] F) :
    IsCompactOperator q :=
  (hasSchurProperty_dual h).isCompactOperator_of_dual q hf

variable [CompleteSpace E]

/-- Scatteredness is inherited by the base of a Banach quotient. -/
theorem scatteredSpace_of_surjective [ScatteredSpace X] [Nontrivial F]
    (h : HasSchurProperty (StrongDual ℝ E)) {q : C₀(X, E) →L[ℝ] C₀(Y, F)} (hq : Surjective q) :
    ScatteredSpace Y := by
  by_contra hn
  obtain ⟨r, hr⟩ := exists_l2_quotient_of_not_scattered F hn
  exact (hasSchurProperty_dual h).not_surjective_lp (by norm_num) (by norm_num)
    (r.comp q) (hr.comp hq)

/-- Scatteredness is preserved by isomorphisms of spaces of scalar-valued functions. -/
theorem scatteredSpace_iff_of_equiv (e : C₀(X, ℝ) ≃L[ℝ] C₀(Y, ℝ)) :
    ScatteredSpace X ↔ ScatteredSpace Y :=
  ⟨fun _ ↦ scatteredSpace_of_surjective hasSchurProperty_of_finiteDimensional
    (q := e.toContinuousLinearMap) e.surjective,
   fun _ ↦ scatteredSpace_of_surjective hasSchurProperty_of_finiteDimensional
    (q := e.symm.toContinuousLinearMap) e.symm.surjective⟩

variable [Nontrivial E]

/-- The ℓ² quotient test for scatteredness. -/
theorem scatteredSpace_iff_no_l2_quotient (h : HasSchurProperty (StrongDual ℝ E)) :
    ScatteredSpace X ↔ ∀ q : C₀(X, E) →L[ℝ] ℓ²(ℕ, ℝ), ¬ Surjective q := by
  refine ⟨fun _ ↦ (hasSchurProperty_dual h).not_surjective_lp (by norm_num) (by norm_num),
    fun hs ↦ ?_⟩
  by_contra hn
  obtain ⟨q, hq⟩ := exists_l2_quotient_of_not_scattered E hn
  exact hs q hq

/-- The compact operator test for scatteredness, with fixed target ℓ². -/
theorem scatteredSpace_iff_compact_to_l2 (h : HasSchurProperty (StrongDual ℝ E)) :
    ScatteredSpace X ↔ ∀ q : C₀(X, E) →L[ℝ] ℓ²(ℕ, ℝ), IsCompactOperator q := by
  refine ⟨fun _ ↦ isCompactOperator_of_scattered h (isReflexive_lp ℕ
    (by norm_num) (by norm_num)), fun hs ↦ (scatteredSpace_iff_no_l2_quotient h).mpr ?_⟩
  exact fun q hq ↦ infiniteDimensional_lp (finiteDimensional_of_compact_surjection (hs q) hq)

end C0

variable [CompactSpace X] [CompactSpace Y]

/-- Scatteredness is inherited by the compact base of a Banach quotient. -/
theorem scatteredSpace_of_surjective [ScatteredSpace X] [CompleteSpace E] [CompleteSpace F]
    [Nontrivial F] (h : HasSchurProperty (StrongDual ℝ E)) {q : C(X, E) →L[ℝ] C(Y, F)}
    (hq : Surjective q) : ScatteredSpace Y :=
  scatteredSpace_of_hasSchurProperty_dual ((hasSchurProperty_dual h).dual_of_surjective hq)

/-- Isomorphic scalar C(K) spaces are simultaneously scattered or nonscattered on the base. -/
theorem scatteredSpace_iff_of_equiv (e : C(X, ℝ) ≃L[ℝ] C(Y, ℝ)) :
    ScatteredSpace X ↔ ScatteredSpace Y :=
  C0.scatteredSpace_iff_of_equiv
    ((compactEquivZeroAtInfty.symm.toContinuousLinearEquiv.trans e).trans
      compactEquivZeroAtInfty.toContinuousLinearEquiv)

/-- Among compact Hausdorff spaces, the scattered ones are precisely those
for which C(K) has no ℓ² quotient. -/
theorem scatteredSpace_iff_no_l2_quotient :
    ScatteredSpace X ↔ ∀ q : C(X, ℝ) →L[ℝ] ℓ²(ℕ, ℝ), ¬ Surjective q := by
  refine ⟨fun _ ↦ hasSchurProperty_dual_real.not_surjective_lp (by norm_num) (by norm_num),
    fun hs ↦ ?_⟩
  by_contra hn
  obtain ⟨q, hq, -⟩ := exists_l2_quotient_of_not_scattered hn
  exact hs q hq

/-- The compact operator test for scalar C(K) spaces. -/
theorem scatteredSpace_iff_compact_to_l2 :
    ScatteredSpace X ↔ ∀ q : C(X, ℝ) →L[ℝ] ℓ²(ℕ, ℝ), IsCompactOperator q := by
  refine ⟨fun _ q ↦ hasSchurProperty_dual_real.isCompactOperator_of_dual q
    (isReflexive_lp ℕ (by norm_num) (by norm_num)),
    fun hs ↦ scatteredSpace_iff_no_l2_quotient.mpr ?_⟩
  exact fun q hq ↦ infiniteDimensional_lp (finiteDimensional_of_compact_surjection (hs q) hq)

end TopologyByExample.BanachCK
