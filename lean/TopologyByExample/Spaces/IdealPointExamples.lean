/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointIndicators
public import TopologyByExample.Spaces.IdealPointRankedProperties
public import TopologyByExample.Theorems.DowkerTransfers
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# A Lindelöf pointwise function space without the D-property

The domain has just one nonisolated point. The labels isolated in
the domain become the coordinates of the closed copy of the ideal,
obtained by requiring each function to take only the values zero and
one, with value zero at the distinguished point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] [T2Space Y] [Nontrivial Y] (I : System D)

/-- The D-property for a function space with nontrivial Hausdorff target
would imply the D-property for the ideal itself. -/
theorem of_functions (h : VanDouwenDSpace (I.Functions Y)) : VanDouwenDSpace I.bits := by
  obtain ⟨a, b, hne⟩ := exists_pair_ne Y
  let e : Bool → Y := fun i ↦ if i then b else a
  have hi : Function.Injective e := by
    intro i j
    cases i <;> cases j <;> simp [e, hne, Ne.symm hne]
  exact h.of_closedEmbedding (I.isClosedEmbedding_indicator _ hi)

/-- Each nonempty power contains a closed diagonal copy. -/
theorem of_power {J : Type} [Nonempty J] (h : VanDouwenDSpace (J → I.Functions Y)) :
    VanDouwenDSpace I.bits := by
  obtain ⟨j⟩ := ‹Nonempty J›
  exact I.of_functions (Y := Y) (h.of_closedEmbedding
    (f := fun x _ ↦ x) (Function.LeftInverse.isClosedEmbedding (fun _ ↦ rfl)
      (continuous_apply j) (continuous_pi fun _ ↦ continuous_id)))

end System

namespace Ranked

/-- The ideal fails the D-property. -/
theorem not_d_bits : ¬ VanDouwenDSpace family.bits :=
  fun h ↦ RankedIdeal.not_vanDouwenDSpace (h.of_closedEmbedding homeomorph.isClosedEmbedding)

/-- The space of continuous real functions on the one-point extension,
with its topology of pointwise convergence. -/
abbrev RealCp := family.Functions ℝ

/-- The real function space is Lindelöf. -/
theorem lindelof : LindelofSpace RealCp :=
  family.lindelof_functions lindelof_bits ℝ

/-- As a regular Lindelöf space, the function space is normal. -/
theorem normal : NormalSpace RealCp := by
  have := lindelof
  infer_instance

/-- The closed copy of the ideal rules out the D-property. -/
theorem not_d : ¬ VanDouwenDSpace RealCp :=
  fun h ↦ not_d_bits (family.of_functions h)

end Ranked

end TopologyByExample.IdealPoint
