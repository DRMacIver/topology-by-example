/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumPositiveHomology
public import TopologyByExample.Spaces.CWConnectedSumCharts
public import TopologyByExample.Spaces.BlowUp.BlowFundamental
import TopologyByExample.Spaces.CWManifoldBase

/-!
# The first projection on fundamental groups

The fundamental group of a connected sum in dimension at least three
is unchanged when the second punctured summand is simply connected.
We prove this for the actual projection at every basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function

namespace TopologyByExample.CWConnectedSum

open CWComplexes CWManifolds

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y]
  [HomogeneousSpace X] [HomogeneousSpace Y] {A : Set X} {B : Set Y}
  [PathConnectedSpace A] [SimplyConnectedSpace B]
  {d : ℕ} (a : CellAttach X A (d + 3)) (b : CellAttach Y B (d + 3))

/-- With a simply connected second skeleton in dimension at least
three, projection to the first summand is bijective on fundamental groups. -/
theorem fst_fundamentalGroup (x : Space a b) : Bijective (FundamentalGroup.map (fst a b) x) := by
  let U : Set X := {a.center}ᶜ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  have := euclSphere_simplyConnected d
  have := pathConnected a b
  have : PathConnectedSpace (left a b) := pathConnectedSpace_of_homotopyEquiv (leftEquiv a b)
  have : SimplyConnectedSpace (right a b) :=
    (rightEquiv a b).simplyConnectedSpace_iff.mpr inferInstance
  have h : IsSimplyConnected (left a b ∩ right a b) :=
    (interEquiv a b).simplyConnectedSpace
  let e := leftHomeomorph a b
  have : PathConnectedSpace U := pathConnectedSpace_of_homotopyEquiv e.symm.toHomotopyEquiv
  have := a.openCell_contractible
  have : SimplyConnectedSpace (Aᶜ : Set X) := SimplyConnectedSpace.ofContractible _
  have h' : IsSimplyConnected (U ∩ Aᶜ) := by
    have := h.simplyConnectedSpace
    exact (interHomeomorph a b).symm.toHomotopyEquiv.simplyConnectedSpace
  let z := Classical.arbitrary (left a b)
  let i : C(U, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let j : C(left a b, Space a b) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hi : Bijective (FundamentalGroup.map i (e z)) :=
    SimplyConnectedAttachment.manifold hu a.isClosed_A.isOpen_compl (cover_cell a) h'
      (n := d + 2) (charts_of_open_cell a).out _
  have hj : Bijective (FundamentalGroup.map j z) :=
    SimplyConnectedAttachment.manifold (open_left a b) (open_right a b) (cover a b) h
      (n := d + 2) (charts a b).out z
  apply bijective_fundamentalGroup_map_of_joined (fst a b) (PathConnectedSpace.joined (j z) x)
  apply (Bijective.of_comp_iff _ hj).mp
  change Bijective ((FundamentalGroup.map (fst a b) (j z)).comp (FundamentalGroup.map j z))
  rw [← fundamentalGroup_map_comp]
  change Bijective (FundamentalGroup.map (i.comp e.toContinuousMap) z)
  rw [fundamentalGroup_map_comp]
  exact hi.comp (bijective_fundamentalGroup_map_of_homotopyEquiv e.toHomotopyEquiv z)

end TopologyByExample.CWConnectedSum
