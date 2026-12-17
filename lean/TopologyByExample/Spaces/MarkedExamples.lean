/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedBranchesProfile
public import TopologyByExample.Spaces.MarkedBranchesChain
public import TopologyByExample.Spaces.MarkedBranchesLocal
public import TopologyByExample.Spaces.PathlessConstruction
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle020
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import Mathlib.Topology.InductiveDimension.Functions

/-!
# Three choices of entries for arrays with marked branches

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.MarkedBranches

/-- Binary arrays and binary marks. -/
abbrev Binary := Space false true

/-- Interval-valued arrays and marks. -/
abbrev Intervals := Space (0 : I) 1

/-- Two distinct points of the pathless circle limit. -/
def pair : {x : Pathless.continuum × Pathless.continuum // x.1 ≠ x.2} :=
  Classical.choice (by
    obtain ⟨x,y,h⟩ := exists_pair_ne Pathless.continuum
    exact ⟨⟨(x,y),h⟩⟩)

/-- Arrays and marks valued in the pathless circle limit. -/
abbrev Circles := Space pair.val.1 pair.val.2

instance : Nontrivial Binary := (many Bool.false_ne_true).nontrivial
instance : Nontrivial Intervals := (many (zero_ne_one : (0 : I) ≠ 1)).nontrivial
instance : Nontrivial Circles := (many pair.property).nontrivial

instance : FirstCountableTopology Binary := first Bool.false_ne_true
instance : FirstCountableTopology Intervals := first zero_ne_one
instance : FirstCountableTopology Circles := first pair.property

instance : PathConnectedSpace Intervals := by
  have := UnitInterval.pathConnectedSpace
  exact inferInstanceAs (PathConnectedSpace (Space (0 : I) 1))

instance : LocallyPathConnectedSpace Intervals := by
  have := UnitInterval.pathConnectedSpace
  have := UnitInterval.locallyPathConnectedSpace
  exact inferInstanceAs (LocallyPathConnectedSpace (Space (0 : I) 1))

instance : TotallyPathDisconnectedSpace Circles := by
  constructor
  intro x y h
  apply Subtype.ext
  refine Prod.ext (funext fun i ↦ ?_) (funext fun i ↦ ?_)
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _
      (h.map (show Continuous (fun z : Circles ↦ z.val.1 i) by fun_prop))
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _
      (h.map (show Continuous (fun z : Circles ↦ z.val.2 i) by fun_prop))

instance : ZeroDimensionalSpace Binary := by
  have : ZeroDimensionalSpace ((ℕ × ℕ) → Bool) :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  have : ZeroDimensionalSpace (C → Bool) :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  have h : IsInducing (Subtype.val : Binary → Ambient Bool) := ⟨rfl⟩
  exact h.hasSmallInductiveDimensionLT inferInstance

end TopologyByExample.MarkedBranches
