/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis
public import TopologyByExample.Theorems.FullPermutationActions

/-!
# Coordinate permutations on powers of closed-ray spaces

All permutations of the one-coordinate perturbations of a constant
point extend to the entire power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open FullPermutationActions Topology

variable {I A : Type} [Infinite I] [LinearOrder A] [Nontrivial A]

omit [LinearOrder A] in
theorem nondegenerate : Nontrivial (Space I A) := by
  have := nontrivial (A := A)
  infer_instance

omit [LinearOrder A] in
theorem inhabited : Nonempty (Space I A) := by
  have := nondegenerate (I := I) (A := A)
  infer_instance

theorem not_countable_homeos : ¬ CountableHomeomorphismGroup (Space I A) := by
  have := nontrivial (A := A)
  exact not_countable (power (I := I) (X := WithUpperSet A))

theorem not_abelian_homeos : ¬ AbelianHomeomorphismGroup (Space I A) := by
  have := nontrivial (A := A)
  exact not_abelian (power (I := I) (X := WithUpperSet A))

theorem not_torsion_homeos : ¬ TorsionHomeomorphismGroup (Space I A) := by
  have := nontrivial (A := A)
  exact not_torsion (power (I := I) (X := WithUpperSet A))

end TopologyByExample.RayPowers
