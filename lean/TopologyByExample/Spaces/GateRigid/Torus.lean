/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Space
public import TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Theorems.RigidCountableHomotopy
import TopologyByExample.Theorems.InfinitePowerHomology
import TopologyByExample.Theorems.BinaryHomology

/-!
# Retracting the rigid parameters onto a countable torus

Infinitely many cells are unrestricted over the zero parameter.
Their first circle coordinates split off a retract which obstructs
semilocal simple connectivity and finite generation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.GateRigid

open Function

open LocalHomotopy CWManifolds CWComplexes


open scoped Classical in
private def cells (z : ℕ → Circle) (j : Index) : Cell :=
  if Inside j 0 then (z j.2.2.2, 0) else rim 1

private theorem cells_allowed (z : ℕ → Circle) (j : Index) : Allowed j 0 (cells z j) := by
  unfold cells
  split
  · exact .inl ‹_›
  · exact allowed_rim _ _ _

private theorem continuous_cells : Continuous cells := by
  refine continuous_pi fun j ↦ ?_
  by_cases h : Inside j 0
  · simp only [cells, ite_eq_left h]
    exact (continuous_apply _).prodMk continuous_const
  simp only [cells, ite_eq_right h]
  exact continuous_const

/-- Embed a countable torus over the zero parameter. -/
def torus : C(ℕ → Circle, B) :=
  ⟨fun z ↦ ⟨(0, cells z), cells_allowed z⟩,
    (continuous_const.prodMk continuous_cells).subtype_mk _⟩

/-- Read the first circle in the repeated cells indexed by [0,0]. -/
def readTorus : C(B, ℕ → Circle) :=
  ⟨fun b n ↦ (coordinate (0, 0, 0, n) b).1, continuous_pi fun n ↦
    (coordinate (0, 0, 0, n)).continuous.fst⟩

/-- The coordinate map retracts onto the embedded torus. -/
theorem torus_retract : LeftInverse readTorus torus := by
  intro z
  funext n
  change (cells z (0, 0, 0, n)).1 = z n
  simp [cells, Inside]

/-- No semilocal fundamental group test works for the parameter space. -/
theorem not_semiSimple : ¬SemiSimple B := fun h ↦
  circle_not_finiteFundamentalGroup
    (semiSimple_piNat_iff.mp (h.of_retract torus readTorus torus_retract)).1

/-- The parameter space does not have finitely generated fundamental groups. -/
theorem not_fgFundamentalGroup : ¬FinitelyGeneratedFundamentalGroupSpace B :=
  fun _ ↦ circle_not_finiteFundamentalGroup
    (piNat_fg_trivial (fgFundamentalGroup_of_retract torus readTorus torus_retract)).1

/-- Finite generation of total homology would force the torus, hence the
circle, to be acyclic. -/
theorem not_fgHomology : ¬FinitelyGeneratedHomologySpace B := fun h ↦
  circle_not_acyclic (piNat_acyclic_reflect (ProductDomination.power_fg_iff.mp
    (fgHomology_of_retract torus readTorus torus_retract h)))

end TopologyByExample.GateRigid
