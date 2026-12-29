/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThreeCellContraction
public import TopologyByExample.Theorems.PunctureGroup
public import TopologyByExample.Theorems.TopCellComplement
import TopologyByExample.Spaces.CWConnectedSumParameters
import TopologyByExample.Spaces.CWConnectedSumSphere
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An H-space structure from a single open three-cell

When a puncture of a closed three-manifold contracts, collapse the
complement of an open cell. Its quotient is modelled on the unit
quaternions, whose multiplication supplies the desired operation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CWComplexes

open CWConnectedSum LocalModels

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X] [CWComplexSpace X]
  [SimplyConnectedSpace X] {A : Set X}

/-- A simply connected closed three-manifold of Euler characteristic zero
with a three-cell whose exterior is a CW-complex admits an H-space structure. -/
theorem CellAttach.three_hSpace (a : CellAttach X A 3) (ha : A.Nonempty → CWComplexSpace A)
    (h : ∀ x : X, At x (Fin 3 → ℝ)) (hχ : EulerCharacteristicZeroSpace X) :
    AdmitsHSpaceStructure X := by
  have := a.simple_exterior
  have hn : A.Nonempty := nonempty_coe_sort.mp inferInstance
  have := ha hn
  let p := (1 : ThreeSphere)
  let s := sphereCell threeSphereHomeomorphEuclSphere3 p
  let b : CellAttach ThreeSphere {p} 3 :=
    attachOfMap isClosed_singleton s.param s.cont s.bij (fun _ hv ↦ s.bdry hv)
  have := a.puncture_contractible h hχ
  exact hSpace_of_puncture_group a.isClosed_A hn (a.eBall.symm.trans b.eBall) a.center_mem_compl

assert_standard_axioms CellAttach.three_hSpace

end TopologyByExample.CWComplexes
