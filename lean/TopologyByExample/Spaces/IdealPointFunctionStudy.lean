/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointCantor
public import TopologyByExample.Spaces.IdealPointCategory
public import TopologyByExample.Spaces.IdealPointCircleChart
public import TopologyByExample.Spaces.IdealPointComponentTests
public import TopologyByExample.Spaces.IdealPointEuler
public import TopologyByExample.Spaces.IdealPointMixed
public import TopologyByExample.Spaces.IdealPointWinding
public import TopologyByExample.Theorems.SparseCubeDiagonal
public import TopologyByExample.Theorems.SparseCubeResolvable
public import TopologyByExample.Theorems.SparseCubeSigma
public import TopologyByExample.Theorems.LindelofPowers

/-!
# The pointwise function spaces of the ranked ideal

The targets include the integers, the real line, their product and the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- The constant zero function belongs to the space. -/
theorem has_constant (G : Type) [TopologicalSpace G] [Zero G] : Nonempty (Cp G) :=
  ⟨⟨fun _ ↦ 0, continuous_const⟩⟩

variable (Y : Type) [TopologicalSpace Y] [SecondCountableTopology Y]

/-- Regrouping countably many target coordinates preserves Lindelöfness. -/
theorem powerfully : PowerfullyLindelof (Cp Y) :=
  family.lindelof_power Y ℕ lindelof_bits

omit [SecondCountableTopology Y] in
/-- Even a single closed binary subspace prevents a Lindelöf Σ representation. -/
theorem not_sigma [Nontrivial Y] [T2Space Y] : ¬ LindelofSigma (Cp Y) :=
  fun h ↦ not_d_bits (family.of_functions (SparseCube.Greedy.of_sigma h))

/-- The real-valued example is a normal non-D space all of whose countable
powers are Lindelöf. -/
theorem real_properties :
    NormalSpace (Cp ℝ) ∧ ¬VanDouwenDSpace (Cp ℝ) ∧ PowerfullyLindelof (Cp ℝ) :=
  ⟨normal, not_d, powerfully ℝ⟩

end Ranked

end TopologyByExample.IdealPoint
