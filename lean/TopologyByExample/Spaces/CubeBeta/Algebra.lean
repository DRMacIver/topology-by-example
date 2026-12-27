/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedSheet
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.FiniteHSpace
public import TopologyByExample.Theorems.FiniteCovers
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.SingularHomologyHurewicz
public import TopologyByExample.Theorems.LeafBundle026
public import TopologyByExample.Theorems.SemilocalProducts

/-!
# Homotopy and homology of the marked extension

The first factor is contractible. Thus the product retains the homotopy
type of the marked sign space. A multiplication with a homotopy unit
would descend to the finite factor, forcing it to be contractible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function

namespace TopologyByExample.CubeBeta

open TopologicalSpace CWComplexes LocalHomotopy

/-- Adjoin a closed point and multiply by the marked sign space. -/
abbrev Marked (X : Type) := OpenExtension X × MarkedSheet.Space

attribute [local instance] MarkedSheet.finite MarkedSheet.simplyConnected
  GapTransfers.contractibleSpace_openExtension

variable (X : Type) [TopologicalSpace X]

theorem marked_simply : SimplyConnectedSpace (Marked X) :=
  prod_simplyConnected_iff.mpr ⟨contractible_simplyConnected, MarkedSheet.simplyConnected⟩

theorem marked_not_hSpace : ¬AdmitsHSpaceStructure (Marked X) := by
  intro h
  have := contractibleSpace_of_finite_admitsHSpaceStructure (prod_admitsHSpaceStructure_iff.mp h).2
  exact MarkedSheet.not_aspherical contractible_aspherical

theorem marked_semilocally_contractible : SemiContractible (Marked X) :=
  (semi_of_weak weak_of_contractible).prod (semi_of_weak (weak_of_local local_of_alexandrov))

theorem marked_fg_homology : FinitelyGeneratedHomologySpace (Marked X) :=
  prod_finitelyGeneratedHomology_iff_of_contractible_left.mpr
    (FiniteOpens.fgHomology inferInstance)

theorem marked_torsion_homology : TorsionFreeHomologySpace (Marked X) :=
  prod_torsionFreeHomology_iff_of_contractible_left.mpr MarkedSheet.torsionFree

end TopologyByExample.CubeBeta
