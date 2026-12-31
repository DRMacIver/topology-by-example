/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Growth
public import TopologyByExample.Theorems.LineBridges.Local
public import TopologyByExample.Theorems.ChartLoops.Aspherical
public import TopologyByExample.Theorems.ChartLoops.Algebra

/-!
# Homotopy and homology of spaces with rows of bridges

When the old part is contractible, each bridge contributes one
generator to a free fundamental group. The order of addition
of the bridges has no bearing on the calculation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

variable [ContractibleSpace Y]

/-- Reduce to a well-ordered cover with two-sided overlaps. -/
theorem from_cover {Q : Prop}
    (h : ∀ [LinearOrder (I × ℕ)] [WellFoundedLT (I × ℕ)],
      ChartLoops.Cover D.Space (I × ℕ) → Q) : Q := by
  let : LinearOrder (I × ℕ) := WellOrderingRel.isWellOrder.linearOrder
  have : WellFoundedLT (I × ℕ) := ⟨(WellOrderingRel.isWellOrder (α := I × ℕ)).wf.apply⟩
  exact h D.ordered

/-- Every bridge contributes one generator. For a locally path connected
old part the higher homotopy groups vanish as well. -/
theorem calculation :
    (∀ y : D.Space, Nonempty (FundamentalGroup D.Space y ≃* FreeGroup (I × ℕ))) ∧
      Nonempty (SingularHomology ℤ D.Space 1 ≃ₗ[ℤ] ((I × ℕ) →₀ ℤ)) ∧
      (∀ (R : Type) [CommRing R] (n : ℕ), Subsingleton (SingularHomology R D.Space (n + 2))) ∧
      (LocallyPathConnectedSpace Y → AsphericalSpace D.Space) := by
  apply D.from_cover
  intro _ _ C
  refine ⟨C.free, C.first, fun R _ ↦ C.higher R, ?_⟩
  intro h
  have := D.locally_path_connected
  exact C.aspherical

end Rows

end TopologyByExample.LineBridges
