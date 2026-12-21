/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartialGroup
public import TopologyByExample.Theorems.LabelCovers
public import TopologyByExample.Theorems.PartialBaire
public import TopologyByExample.Theorems.PartialSober
public import TopologyByExample.Theorems.PartialCoherent
public import TopologyByExample.Theorems.LabelQuotient
public import Mathlib.Data.ZMod.Basic
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Partial signs modulo simultaneous sign change

The two-element group gives a coherent quotient. The fundamental group and
the first integral homology group both have order two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PartialSigns

open PartialLabels

/-- Signs at the nonblank positions, identified under global reversal. -/
abbrev Space := PartialLabels.Space (Multiplicative (ZMod 2))

/-- The total space contracts. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := contractible (G := Multiplicative (ZMod 2))
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- A single sign represents an orbit. -/
theorem nonempty : Nonempty Space := pathConnected.nonempty

/-- A path upstairs projects to one downstairs. -/
theorem path_connected : PathPreconnectedSpace Space := ⟨pathConnected.joined⟩

/-- Two label tests at each position give a countable subbasis upstairs. -/
theorem secondCountable : SecondCountableTopology Space := by
  let G := Multiplicative (ZMod 2)
  have : SecondCountableTopology (Total G) := by
    refine ⟨⟨{U | ∃ n a, U = slice n a}, ?_, rfl⟩⟩
    apply (countable_range fun i : ℕ × G ↦ slice i.1 i.2).mono
    rintro _ ⟨n, a, rfl⟩
    exact ⟨(n, a), rfl⟩
  exact (quotient_covering (G := G)).isOpenQuotientMap.secondCountableTopology

/-- Open principal upper sets form a basis. -/
theorem bSpace : BSpace Space := PartialLabels.bSpace

/-- A fully labelled point belongs to every one-coordinate neighbourhood. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace Space :=
  PartialLabels.not_countablyMetacompact

/-- The dense fully labelled sequences upstairs form a Baire space. -/
theorem baire : BaireSpace Space := PartialLabels.baire

/-- The sheets are T₀. -/
theorem t0 : T0Space Space := PartialLabels.t0

/-- Irreducible closed sets have generic points. -/
theorem quasiSober : QuasiSober Space := PartialLabels.quasiSober

/-- The quotient by the finite group is proper. -/
theorem coherent : CoherentSpace Space := PartialLabels.coherent

/-- Finite prescriptions have only finitely many restrictions. -/
theorem compactOpen : CompactOpenHomeoGroup Space := PartialLabels.compactOpen

/-- The contractible cover kills the higher homotopy groups. -/
theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover quotient_covering contractible

/-- The acting group has order two. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* Multiplicative (ZMod 2)) := by
  obtain ⟨e⟩ := LabelCover.group_of_cover quotient_covering contractible x
  exact ⟨e.symm⟩

attribute [local instance] pathConnected

/-- Each fundamental group is finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.1

/-- Each fundamental group is abelian. -/
theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.1

/-- A sign change gives an element of order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.1

/-- The nonzero element of first homology has order two. -/
theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.2.2.1

/-- Abelianisation preserves the nontrivial group. -/
theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.2.1

end TopologyByExample.PartialSigns
