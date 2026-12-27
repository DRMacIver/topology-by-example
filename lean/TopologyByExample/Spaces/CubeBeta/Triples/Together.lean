/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Triples.Hull
public import TopologyByExample.Theorems.FiniteFactorLimits
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PrivateOrbits
public import TopologyByExample.Theorems.PrivateRay
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.FiniteHSpace
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.MarkedSheet

/-!
# Pseudoradial extensions with finitely many orbits

A homogeneous extension can be made semiregular by adding a pair of
private isolated points at every point. Multiplication by a finite
marker rules out any multiplication with a homotopy unit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CubeBeta

open RadialMore HomeoGroups CWComplexes

/-- The private extension of the homogeneous hull times a finite marker. -/
abbrev Together (X : Type) := PrivateExtension (Hull X) × MarkedSheet.Space

attribute [local instance] MarkedSheet.nonempty MarkedSheet.finite MarkedSheet.simplyConnected
  MarkedSheet.semiregular

variable {X : Type} [TopologicalSpace X]

theorem together_embedding :
    ∃ f : X → Together X, IsEmbedding f :=
  ⟨_, (isEmbedding_prodMkLeft (Classical.arbitrary MarkedSheet.Space)).comp
    (PrivateExtension.embedding.isEmbedding.comp Hull.embedding)⟩

theorem together_pseudo (h : Pseudo X) : Pseudo (Together X) := by
  have := PrivateExtension.pseudo_iff.mpr (Hull.pseudo h)
  exact pseudo_prod_finite

theorem together_beta (h : ContainsBetaNat X) : ContainsBetaNat (Together X) := by
  obtain ⟨_, hf⟩ := h.out
  obtain ⟨_, hg⟩ := together_embedding (X := X)
  exact ⟨_, hg.comp hf⟩

theorem together_orbits : FinitelyManyOrbitsSpace (Together X) := by
  have : HomogeneousSpace (Hull X) := Hull.homogeneous
  have : FinitelyManyOrbitsSpace (Hull X) := homogeneous_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace (PrivateExtension (Hull X)) := PrivateExtension.finitelyManyOrbits
  have : FinitelyManyOrbitsSpace MarkedSheet.Space := finite_finitelyManyOrbits
  exact prod_finitelyManyOrbits

theorem together_semiregular : SemiregularSpace (Together X) := inferInstance

theorem together_not_h_space : ¬AdmitsHSpaceStructure (Together X) := by
  intro h
  have := contractibleSpace_of_finite_admitsHSpaceStructure (prod_admitsHSpaceStructure_iff.mp h).2
  exact MarkedSheet.not_aspherical contractible_aspherical

/-- The three additional properties can be required simultaneously. -/
theorem together (hb : ContainsBetaNat X) (hp : Pseudo X) :
    ContainsBetaNat (Together X) ∧ Pseudo (Together X) ∧
    FinitelyManyOrbitsSpace (Together X) ∧ SemiregularSpace (Together X) ∧
    ¬AdmitsHSpaceStructure (Together X) :=
  ⟨together_beta hb, together_pseudo hp, together_orbits, together_semiregular,
    together_not_h_space⟩

end TopologyByExample.CubeBeta
