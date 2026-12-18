/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NetworkMultiplicity
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.ClosedPointCovering
public import TopologyByExample.Theorems.ClosedPointActions
public import TopologyByExample.Theorems.DispersionTargets
public import TopologyByExample.ForbiddenTriples.SeparationTransitive
import all TopologyByExample.Theorems.NetworkMultiplicity
import all TopologyByExample.Theorems.DispersionTargets

/-!
# Counting fibres and their neighbours

Local countability bounds the fibres of the Kolmogorov quotient. In an R₀ space
with countably many homeomorphisms only finitely many points can fail to be
closed. Homogeneity spreads a local bound on the specialisation order to all points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.FibreRecognition

variable {X : Type*} [TopologicalSpace X]

/-- A countable neighbourhood contains the whole fibre of its centre. -/
theorem countable_fibre [LocallyCountableSpace X] (x : X) :
    {y : X | Inseparable y x}.Countable := by
  obtain ⟨s, hs, hc⟩ := LocallyCountableSpace.out x
  refine hc.mono fun y hy ↦ mem_of_mem_nhds ?_
  rwa [show 𝓝 y = 𝓝 x from hy]

/-- A locally countable space of weight at most the continuum has at most
two to the continuum many points. -/
theorem weight_bound [LocallyCountableSpace X] [WeightAtMostContinuum X] :
    #X ≤ 2 ^ 𝔠 :=
  NetworkMultiplicity.small_basis countable_fibre

/-- For a locally countable space a countable network suffices for the continuum bound. -/
theorem network_bound [LocallyCountableSpace X] [CountableNetwork X] : #X ≤ 𝔠 :=
  NetworkMultiplicity.small_network countable_fibre

/-- Outside a finite set every point is closed. -/
theorem finite_nonclosed [R0Space X] [CountableHomeomorphismGroup X] :
    {x : X | ¬ IsClosed ({x} : Set X)}.Finite := by
  refine HomeoGroups.finite_inseparable_points.subset fun x hx ↦ ?_
  change ∃ y ≠ x, Inseparable x y
  by_contra! hn
  apply hx
  refine closure_eq_iff_isClosed.mp (subset_antisymm ?_ subset_closure)
  intro y hy
  by_contra hne
  exact hn y hne (specializes_iff_mem_closure.mpr hy).inseparable

/-- Limit point compactness and countable compactness coincide in this family. -/
theorem countablyCompact [R0Space X] [CountableHomeomorphismGroup X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X :=
  countablyCompact_of_limitPointCompact_closedPoints finite_nonclosed
    (fun x ↦ ⟨x, subset_closure (mem_singleton x), Classical.em _⟩) hl

/-- In a homogeneous space without closed points, a countable dispersion set
and countably many of its translates cover the space. -/
theorem countable [HomogeneousSpace X] [HasCountableDispersionSet X]
    (hn : ¬ T1Space X) : Countable X := by
  obtain ⟨D, hc, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  by_cases hu : D = univ
  · exact countable_univ_iff.mp (hu ▸ hc)
  obtain ⟨x, hx⟩ := Set.nonempty_compl.mpr hu
  choose e he using fun z : X ↦ HomogeneousSpace.out z x
  apply countable_univ_iff.mp
  refine (hc.union (hc.biUnion fun z _ ↦ hc.image (e z).symm)).mono fun y _ ↦ ?_
  by_cases hy : y ∈ D
  · exact Or.inl hy
  right
  have hz : ∃ z ≠ y, y ⤳ z := by
    by_contra! h
    apply ForbiddenTriples.s7_1 X inferInstance _ hn
    refine ⟨y, closure_eq_iff_isClosed.mp (subset_antisymm ?_ subset_closure)⟩
    intro z hz
    by_contra hne
    exact h z hne (specializes_iff_mem_closure.mpr hz)
  obtain ⟨z, hne, hyz⟩ := hz
  have hzD : z ∈ D := by
    by_contra hz
    exact hne (DispersionTargets.eq_of_specializes hyz ht hy hz).symm
  refine mem_iUnion₂.mpr ⟨z, hzD, e z y, ?_, (e z).symm_apply_apply _⟩
  by_contra h
  exact hne ((e z).injective (DispersionTargets.eq_of_specializes
    (hyz.map (e z).continuous) ht h (by rw [he]; exact hx))).symm

end TopologyByExample.FibreRecognition
