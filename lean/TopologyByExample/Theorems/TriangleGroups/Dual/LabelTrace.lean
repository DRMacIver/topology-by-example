/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Labels
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace

/-!
# Rational traces on free chains

Compute the rational trace in the basis of orbit representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual.Labels

open OrbitLefschetz

variable {G S : Type} [Group G] [MulAction G S]

theorem trace_rational (P : Labels (fun (g : G) (x : S) ↦ g • x))
    (F : Module.End ℤ (Ch S)) :
    LinearMap.trace ℚ _ (P.projection.down P.projection F) = (P.trace F : ℚ) := by
  classical
  let := Fintype.ofFinite P.I
  let b : Module.Basis P.I ℚ (V P.I) := Finsupp.basisSingleOne
  rw [LinearMap.trace_eq_matrix_trace ℚ b, Matrix.trace, trace,
    finsum_eq_sum_of_fintype, Int.cast_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Matrix.diag_apply, LinearMap.toMatrix_apply]
  change P.projection.down P.projection F (Finsupp.single i 1) i = _
  rw [Projection.down_single]
  rfl

end TopologyByExample.TriangleGroups.Dual.Labels
