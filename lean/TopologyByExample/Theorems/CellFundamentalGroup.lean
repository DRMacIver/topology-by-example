/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VanKampen.Union
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.FundamentalGroupMaps
import TopologyByExample.Spaces.CWManifoldBase
import Mathlib.Tactic.TypeStar

/-!
# Attaching cells of dimension at least three

The open cell and the complement of its centre overlap in a space
homotopy equivalent to the boundary sphere. Seifert–van Kampen gives an
isomorphism on fundamental groups for inclusion of the punctured space.
The punctured cell retracts radially, so inclusion of the old space also
induces an isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function

namespace TopologyByExample.CWComplexes.CellAttach

open CWManifolds

variable {X : Type*} [TopologicalSpace X] [T2Space X] {A : Set X} [PathConnectedSpace A]
    {d : ℕ} (a : CellAttach X A (d + 3))

omit [T2Space X] [PathConnectedSpace A] in
private theorem cover : {a.center}ᶜ ∪ Aᶜ = (univ : Set X) := by
  refine eq_univ_of_forall fun x ↦ ?_
  by_cases h : x = a.center
  · exact Or.inr (h.symm ▸ a.center_mem_compl)
  · exact Or.inl h

omit [T2Space X] [PathConnectedSpace A] in
/-- The punctured cell is simply connected in dimension at least three. -/
theorem puncturedCell_simplyConnected : IsSimplyConnected ({a.center}ᶜ ∩ Aᶜ) := by
  have := euclSphere_simplyConnected d
  exact (a.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
    ((puncturedBallHomotopyEquivSphere (d + 2)).trans
      (piSphereHomeomorphEuclSphere (d + 2)).toHomotopyEquiv)).simplyConnectedSpace

include a in
/-- The union with the new cell is path connected. -/
theorem pathConnected_of_three : PathConnectedSpace X := by
  have := a.openCell_contractible
  have hu := isPathConnected_iff_pathConnectedSpace.mpr
    (pathConnectedSpace_of_homotopyEquiv a.puncturedHomotopyEquiv)
  have hv : IsPathConnected (Aᶜ : Set X) := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  rw [pathConnectedSpace_iff_univ, ← a.cover]
  exact hu.union hv a.puncturedCell_simplyConnected.nonempty

/-- Restoring the centre of the cell induces an isomorphism on fundamental groups. -/
theorem punctured_inclusion_bijective (u : ({a.center}ᶜ : Set X)) :
    Bijective (FundamentalGroup.map (⟨Subtype.val, continuous_subtypeVal⟩ :
      C(({a.center}ᶜ : Set X), X)) u) := by
  have := a.openCell_contractible
  have := pathConnectedSpace_of_homotopyEquiv a.puncturedHomotopyEquiv
  exact VanKampen.inclusion_bijective isClosed_singleton.isOpen_compl
    a.isClosed_A.isOpen_compl a.cover a.puncturedCell_simplyConnected u

include a in
/-- Attaching a cell of dimension at least three preserves the fundamental group
at each point of the original path connected subspace. -/
theorem fundamentalGroup_inclusion (u : A) :
    Bijective (FundamentalGroup.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(A, X)) u) := by
  let i : C(({a.center}ᶜ : Set X), X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let e := a.puncturedHomotopyEquiv.symm
  change Bijective (FundamentalGroup.map (i.comp e.toFun) u)
  rw [fundamentalGroup_map_comp]
  exact (a.punctured_inclusion_bijective _).comp
    (bijective_fundamentalGroup_map_of_homotopyEquiv e u)

end TopologyByExample.CWComplexes.CellAttach
