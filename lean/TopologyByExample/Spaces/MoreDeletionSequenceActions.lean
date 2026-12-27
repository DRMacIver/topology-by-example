/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionMobile
public import TopologyByExample.Spaces.MoreDeletionSymmetry
public import TopologyByExample.Spaces.DeletionMetric
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Homeomorphisms of the refined sequence spaces

The original sequence spaces have many local symmetries, as well as
fixed-point-free translations and coordinate shifts of infinite order.
The same maps act on the refinements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

theorem power_not_torsion [Nontrivial X] :
    ¬ TorsionHomeomorphismGroup (CountableDeletion (ℕ → X)) :=
  not_torsion HomeoGroups.countablePower_not_torsion

/-- Any nontrivial original topological group admits a fixed-point-free
translation, which stays a homeomorphism of the refinement. -/
theorem group_not_fixed [Nontrivial X] (h : AdmitsTopologicalGroupStructure X) :
    ¬ HomeomorphismFixedPointProperty (CountableDeletion X) := by
  apply not_homeo_fixed
  intro hh
  have : Subsingleton X := HomeoGroups.admitsGroup_hfpp_subsingleton
  obtain ⟨x, y, he⟩ := exists_pair_ne X
  exact he (Subsingleton.elim _ _)

/-- Countable deletions on a strongly locally homogeneous crowded
separable Baire space obstruct compact-open inversion. -/
theorem slh_not_compact_open [T2Space X] [BaireSpace X] [SeparableSpace X] [Nonempty X]
    (hn : ¬ HasIsolatedPoint X) (h : StronglyLocallyHomogeneousSpace X) :
    ¬ CompactOpenHomeoGroup (CountableDeletion X) :=
  not_compact_open (uncountable_open hn) isOpen_univ univ_nonempty (mobile_univ h)

theorem cantor_two : StronglyTwoHomogeneousSpace (CountableDeletion (ℕ → Bool)) :=
  strongly_two HomeoGroups.cantor_stronglyTwoHomogeneous

theorem baire_two : StronglyTwoHomogeneousSpace (CountableDeletion (ℕ → ℕ)) :=
  strongly_two HomeoGroups.baire_stronglyTwoHomogeneous

theorem cantor_not_fixed : ¬ HomeomorphismFixedPointProperty (CountableDeletion (ℕ → Bool)) :=
  group_not_fixed PolishSpaces.cantorSet_admitsTopologicalGroupStructure

theorem baire_not_fixed : ¬ HomeomorphismFixedPointProperty (CountableDeletion (ℕ → ℕ)) :=
  group_not_fixed PolishSpaces.baireSpace_admitsTopologicalGroupStructure

theorem cantor_not_compact_open : ¬ CompactOpenHomeoGroup (CountableDeletion (ℕ → Bool)) :=
  slh_not_compact_open power_crowded HomeoGroups.cantor_slh

theorem baire_not_compact_open : ¬ CompactOpenHomeoGroup (CountableDeletion (ℕ → ℕ)) :=
  slh_not_compact_open power_crowded HomeoGroups.baire_slh

end TopologyByExample.CountableDeletion
