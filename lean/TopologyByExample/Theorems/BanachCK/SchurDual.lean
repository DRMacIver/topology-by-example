/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.SchurTransfer
public import TopologyByExample.Theorems.Banach.Sequence.SchurSum
public import TopologyByExample.Theorems.BanachCK.Quotient
public import TopologyByExample.Theorems.BanachCK.Values
import TopologyByExample.Theorems.BanachCK.VectorDual
import TopologyByExample.Theorems.BanachCK.C0Dual
import TopologyByExample.Operators.OnePoint

/-!
# The Schur property for duals of spaces of continuous functions

The dual of C₀(X,E) has the Schur property precisely when X is
scattered and the dual of E has the Schur property, provided X
is nonempty and E is nonzero. Necessity follows by splitting off
the scalar functions and E, and using the ℓ² quotient obstruction.
Sufficiency follows from atomic duality and the ℓ¹ sum theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function
open scoped ZeroAtInfty lp

namespace TopologyByExample.BanachCK

open Banach

variable {X E : Type*} [TopologicalSpace X] [T2Space X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The vector-valued scattered compact dual is Schur whenever the coefficient dual is. -/
theorem hasSchurProperty_dual [CompactSpace X] [ScatteredSpace X]
    (h : HasSchurProperty (StrongDual ℝ E)) : HasSchurProperty (StrongDual ℝ C(X, E)) :=
  (hasSchurProperty_l1 (E := fun _ : X ↦ StrongDual ℝ E) fun _ ↦ h).of_equiv
    (vectorDualEquivL1 X E).toContinuousLinearEquiv

/-- The scalar scattered compact dual has the Schur property. -/
theorem hasSchurProperty_dual_real [CompactSpace X] [ScatteredSpace X] :
    HasSchurProperty (StrongDual ℝ C(X, ℝ)) :=
  (hasSchurProperty_l1_real X).of_equiv (dualEquivL1 X).toContinuousLinearEquiv

namespace C0

variable [WeaklyLocallyCompactSpace X]

/-- The Schur property for the dual of C₀ on a scattered locally compact space. -/
theorem hasSchurProperty_dual [ScatteredSpace X] (h : HasSchurProperty (StrongDual ℝ E)) :
    HasSchurProperty (StrongDual ℝ C₀(X, E)) :=
  (BanachCK.hasSchurProperty_dual (X := OnePoint X) h).dual_of_leftInverse
    (i := zeroExtension.toContinuousLinearMap) (p := based) (fun g ↦ based_zeroExtension g)

/-- The scalar dual of C₀ on a scattered locally compact space is Schur. -/
theorem hasSchurProperty_dual_real [ScatteredSpace X] :
    HasSchurProperty (StrongDual ℝ C₀(X, ℝ)) :=
  (hasSchurProperty_l1_real X).of_equiv (dualEquivL1 X).toContinuousLinearEquiv

/-- The Schur property of the dual forces the base space to be scattered. -/
theorem scatteredSpace_of_hasSchurProperty_dual [Nontrivial E]
    (h : HasSchurProperty (StrongDual ℝ C₀(X, E))) : ScatteredSpace X := by
  obtain ⟨c⟩ := hasComplementedEmbedding_scalar (X := X) E
  have hs := h.dual_of_leftInverse (i := c.embed) (p := c.proj) (fun f ↦ c.proj_embed f)
  by_contra hn
  obtain ⟨q, hq⟩ := exists_l2_quotient_of_not_scattered ℝ hn
  exact hs.not_surjective_lp (by norm_num) (by norm_num) q hq

/-- Schur duals of vector-valued C₀ spaces, characterized on both factors. -/
theorem hasSchurProperty_dual_iff [Nonempty X] [Nontrivial E] :
    HasSchurProperty (StrongDual ℝ C₀(X, E)) ↔
      ScatteredSpace X ∧ HasSchurProperty (StrongDual ℝ E) := by
  refine ⟨fun h ↦ ⟨scatteredSpace_of_hasSchurProperty_dual h, ?_⟩,
    fun ⟨_, h⟩ ↦ hasSchurProperty_dual h⟩
  obtain ⟨c⟩ := hasComplementedEmbedding_values (E := E) (X := X)
  exact h.dual_of_leftInverse (i := c.embed) (p := c.proj) (fun f ↦ c.proj_embed f)

end C0

variable [CompactSpace X]

/-- The Schur property of the dual forces the compact base space to be scattered. -/
theorem scatteredSpace_of_hasSchurProperty_dual [Nontrivial E]
    (h : HasSchurProperty (StrongDual ℝ C(X, E))) : ScatteredSpace X := by
  let e := (vectorCompactEquivZeroAtInfty (K := X) E).toContinuousLinearEquiv
  exact C0.scatteredSpace_of_hasSchurProperty_dual (h.dual_of_leftInverse
    (i := e.symm.toContinuousLinearMap) (p := e.toContinuousLinearMap)
    (fun f ↦ e.apply_symm_apply f))

/-- Schur duals of vector-valued C(K) spaces, characterized on both factors. -/
theorem hasSchurProperty_dual_iff [Nonempty X] [Nontrivial E] :
    HasSchurProperty (StrongDual ℝ C(X, E)) ↔
      ScatteredSpace X ∧ HasSchurProperty (StrongDual ℝ E) := by
  let e := (vectorCompactEquivZeroAtInfty (K := X) E).toContinuousLinearEquiv
  refine ⟨fun h ↦ C0.hasSchurProperty_dual_iff.mp ?_, fun ⟨_, h⟩ ↦ hasSchurProperty_dual h⟩
  exact h.dual_of_leftInverse (i := e.symm.toContinuousLinearMap) (p := e.toContinuousLinearMap)
    (fun f ↦ e.apply_symm_apply f)

end TopologyByExample.BanachCK
