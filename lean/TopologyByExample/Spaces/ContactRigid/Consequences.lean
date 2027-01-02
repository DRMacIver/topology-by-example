/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.TinyBundle037
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Algebra.IsUniformGroup.Basic

/-!
# Consequences of a countable homeomorphism group

An infinite connected Hausdorff space that is homogeneous with only countably many homeomorphisms
is countable. Since a countable completely regular space is totally disconnected, such a space is
neither compact nor metrizable and carries no topological group structure. It is also neither
strongly locally homogeneous nor countable dense homogeneous. An infinite homogeneous space with
enough homeomorphisms fixing a point has a nonabelian homeomorphism group.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ContactRigid

variable (X : Type) [TopologicalSpace X] [Infinite X] [HomogeneousSpace X]

omit [HomogeneousSpace X] in
private theorem not_regular [Countable X] [PreconnectedSpace X] : ¬ T35Space X := by
  intro h
  have hn : (Set.univ : Set X).Subsingleton :=
    countable_univ.isTotallyDisconnected _ Subset.rfl isPreconnected_univ
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  exact hne (hn (mem_univ x) (mem_univ y))

/-- Properties excluded for an infinite connected Hausdorff homogeneous space with a countable
homeomorphism group. -/
theorem excluded [T2Space X] [PreconnectedSpace X] [CountableHomeomorphismGroup X] :
    ¬ CompactSpace X ∧ ¬ TopologicalSpace.MetrizableSpace X ∧
    ¬ StronglyLocallyHomogeneousSpace X ∧ ¬ CountableDenseHomogeneousSpace X ∧
    ¬ AdmitsTopologicalGroupStructure X := by
  have : Countable X := HomeoGroups.homogeneous_countableHomeo_countable
  refine ⟨fun h ↦ not_regular X inferInstance, fun h ↦ not_regular X inferInstance, fun h ↦ ?_,
    HomeoGroups.countable_not_discrete_not_cdh fun h ↦ ?_, fun h ↦ ?_⟩
  · exact Infinite.not_finite (HomeoGroups.finite_of_countable_slh_countableHomeo X)
  · exact not_regular X inferInstance
  · obtain ⟨grp, top⟩ := h.out
    let : UniformSpace X := IsTopologicalGroup.rightUniformSpace X
    exact not_regular X inferInstance

/-- There are infinitely many homeomorphisms. -/
theorem not_finite_homeo : ¬ FiniteHomeomorphismGroup X :=
  fun _ ↦ Infinite.not_finite (HomeoGroups.homogeneous_finiteHomeo_finite (X := X))

omit [Infinite X] in
private theorem eq_refl [AbelianHomeomorphismGroup X] (e : X ≃ₜ X) (x : X) (h : e x = x) :
    e = Homeomorph.refl X :=
  have := HomeoGroups.homogeneous_abelian_uniquelyHomogeneous (X := X)
  (UniquelyHomogeneousSpace.out x x).unique h rfl

/-- If every homeomorphism fixes a point then some two homeomorphisms do not commute. -/
theorem not_abelian_of_fixed_point [HomeomorphismFixedPointProperty X] :
    ¬ AbelianHomeomorphismGroup X := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out e
  rw [eq_refl X e z hz] at he
  exact hxy he

/-- A strongly 2-homogeneous infinite space has homeomorphisms that do not commute. -/
theorem not_abelian_of_two [StronglyTwoHomogeneousSpace X] : ¬ AbelianHomeomorphismGroup X := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨z, hz⟩ := ((finite_singleton y).insert x).exists_notMem
  rw [mem_insert_iff, mem_singleton_iff, not_or] at hz
  obtain ⟨e, he, he'⟩ := StronglyTwoHomogeneousSpace.out x y x z hxy (Ne.symm hz.1)
  rw [eq_refl X e x he] at he'
  exact hz.2 he'.symm

end TopologyByExample.ContactRigid
