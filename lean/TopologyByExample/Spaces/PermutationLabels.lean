/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CopyDescent
public import TopologyByExample.Theorems.CountablePermutations
public import TopologyByExample.Theorems.LabelQuotient
public import TopologyByExample.Theorems.LabelHomogeneous
public import TopologyByExample.Theorems.LabelLocal
public import TopologyByExample.Theorems.LabelSize

/-!
# An acyclic aspherical space with torsion in its fundamental group

Use the group of countably supported permutations of the real line as labels.
Commuting copies give integral acyclicity, while a transposition provides torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PermutationLabels

open CountablePermutations

/-- Labelled sequences modulo simultaneous left multiplication. -/
abbrev Space := LabelCover.Space G

/-- The orbit of the sequence carrying the identity on even indices is a point. -/
theorem nonempty : Nonempty Space := LabelCover.nonempty

/-- Coordinate permutations and right multiplication act transitively. -/
theorem homogeneous : HomogeneousSpace Space := LabelCover.homogeneous

/-- The space has at most continuum many points. -/
theorem size : Cardinal.mk Space ≤ Cardinal.continuum :=
  LabelCover.size CountablePermutations.size

/-- Finite prescriptions give a base of size at most continuum. -/
theorem weight : WeightAtMostContinuum Space := LabelCover.weight CountablePermutations.size

/-- Each lift admits a countable neighbourhood basis. -/
theorem firstCountable : FirstCountableTopology Space := LabelCover.firstCountable

/-- Finite prescriptions form a basis of contractible sets on each sheet. -/
theorem localContractible : LocalHomotopy.LocalContractible Space := LabelCover.localContractible

/-- The space is covered by a contractible space. -/
theorem aspherical : AsphericalSpace Space := LabelCover.aspherical

/-- The covering action identifies the fundamental group at every basepoint. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) :=
  LabelCover.fundamentalGroup x

/-- A transposition has order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  obtain ⟨_, hg, hs⟩ := torsion
  exact LabelCover.not_torsionFreeFundamentalGroup hg hs

/-- Commuting copies in the permutation group make positive-degree homology vanish. -/
theorem acyclic : AcyclicSpace Space := by
  have : PathConnectedSpace Space := LabelCover.pathConnected
  have : AsphericalSpace Space := aspherical
  let x := LabelCover.project (LabelCover.first G)
  obtain ⟨e⟩ := fundamentalGroup x
  exact Copies.acyclic_of_hasCopies x e copies

end TopologyByExample.PermutationLabels
