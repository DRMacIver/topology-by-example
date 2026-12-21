/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanActing
public import TopologyByExample.Theorems.InducedAcyclic
import TopologyByExample.Theorems.TinyBundle071

/-!
# An acyclic label group with an involution

Use an infinite cyclic subgroup of Higman's group to induce the shift
action on the kernel. The nonidentity involution in that kernel persists
in a finitely generated group with acyclic classifying spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.InducedLabels

open Copies HigmanActing

/-- Finitely supported copies of the shift kernel acted on by Higman's group. -/
abbrev G := Induced.W t ht

/-- The four generators of Higman's group and two generators at one coset suffice. -/
theorem finitelyGenerated : Group.FG G := by
  have := HigmanActing.fg
  exact Induced.fg t ht

/-- There are countably many finite words in the generators and their inverses. -/
theorem countable : Countable G := by
  obtain ⟨S, hS, hf⟩ := Group.fg_iff.mp finitelyGenerated
  have h := SatD.countable_closure_subgroup hf.countable
  rw [hS, Subgroup.coe_top] at h
  exact Set.countable_univ_iff.mp h

/-- A conditional interchange in a single copy gives an involution. -/
theorem torsion : ∃ g : G, g ≠ 1 ∧ g * g = 1 := Induced.torsion t ht

variable {Y : Type} [TopologicalSpace Y]
  (h : ∀ y : Y, Nonempty (G ≃* FundamentalGroup Y y))

include h

/-- Transport the generators to the fundamental group at each point. -/
theorem fg_fundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Y := by
  have := finitelyGenerated
  constructor
  intro y
  obtain ⟨e⟩ := h y
  exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- The fundamental group inherits the involution. -/
theorem not_torsionFree [Nonempty Y] : ¬TorsionFreeFundamentalGroupSpace Y := by
  intro htf
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨e⟩ := h y
  obtain ⟨g, hg, hs⟩ := torsion
  apply hg
  apply e.injective
  rw [map_one]
  apply htf.out _ _ 2 (by decide)
  rw [← map_pow, sq, hs, map_one]

/-- The classifying space of the induced group has zero reduced integral homology. -/
theorem acyclic [PathConnectedSpace Y] [AsphericalSpace Y] : AcyclicSpace Y := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨e⟩ := h y
  have := HigmanActing.acyclic
  have := HigmanActing.aspherical
  have := HigmanActing.countable
  exact Induced.acyclic x t ht y e

end TopologyByExample.InducedLabels
