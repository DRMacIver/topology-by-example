/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionPseudocompact
public import TopologyByExample.Theorems.AlphaProductsSelectionBoolean
import TopologyByExample.Theorems.AbelianExceptionalPoints
import TopologyByExample.Theorems.FunctionallyCountablePSpace
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.Subspaces.CompactTests
import TopologyByExample.Theorems.InducedTightness
import Mathlib.Topology.Piecewise

/-!
# Finite spaces from pseudocompactness and abelian homeomorphisms

On each orbit either there is a pair of inseparable points, which must
exhaust the orbit, or the orbit is Hausdorff and admits a compatible
topological group structure. In this case unique homogeneity and
pseudocompactness give discreteness, hence finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.SemitopologicalGroups

open CdhLocallyCompact HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- The five alternatives are inherited by clopen subsets. -/
theorem TraceHypothesis.clopen (h : TraceHypothesis X)
    {V : Set X} (hv : IsClopen V) : TraceHypothesis V := by
  rcases h with h | h | h | h | h
  · exact .inl hv.isOpen.isOpenEmbedding_subtypeVal.separableSpace
  · exact .inr (.inl (CountablyTightSpace.subtype V))
  · exact .inr (.inr (.inl (isCountablyCompact_iff_countablyCompactSpace.mp
      (h.isCountablyCompact_univ.of_isClosed_subset hv.isClosed (subset_univ _)))))
  · exact .inr (.inr (.inr (.inl (Subspaces.kOne hv.isClosed.isClosedEmbedding_subtypeVal))))
  exact .inr (.inr (.inr (.inr
    (RadialMore.Pseudo.of_closedEmbedding hv.isClosed.isClosedEmbedding_subtypeVal))))

variable [RegularSpace X] [PseudocompactSpace X] [AbelianHomeomorphismGroup X]

/-- In the homogeneous case a failure of T₀ forces the space to be a pair. -/
theorem finite_of_homogeneous [HomogeneousSpace X] [AdmitsTopologicalGroupStructure X] :
    Finite X := by
  by_cases h₀ : T0Space X
  · have : UniquelyHomogeneousSpace X := homogeneous_abelian_uniquelyHomogeneous
    have : DiscreteTopology X := discrete_unique
    exact discrete_uniquelyHomogeneous_finite
  rw [t0Space_iff_inseparable] at h₀
  push Not at h₀
  obtain ⟨x, y, hxy, hne⟩ := h₀
  have hf : (orbit x).Finite := by
    rw [orbit, AbelianExceptionalPoints.orbit_eq_pair hne.symm hxy]
    exact (finite_singleton y).insert x
  exact finite_univ_iff.mp (hf.subset (fun z _ ↦ HomogeneousSpace.out x z))

variable [OpenOrbitsSpace X]

omit [RegularSpace X] [PseudocompactSpace X] [AbelianHomeomorphismGroup X] in
/-- Each orbit is a continuous image of the ambient space. -/
theorem onto_orbit (x : X) : ∃ f : X → orbit x, Continuous f ∧ Function.Surjective f := by
  classical
  let r := (orbit x).piecewise id (fun _ ↦ x)
  have hr : Continuous r := continuous_piecewise
    (by simp [isClopen_iff_frontier_eq_empty.mp (clopen_orbit x)])
    continuousOn_id continuousOn_const
  have hi (y) : r y ∈ orbit x := by
    by_cases h : y ∈ orbit x
    · simp [r, h]
    simp [r, h, mem_orbit_self]
  refine ⟨_, hr.subtype_mk hi, fun y ↦ ⟨y.val, Subtype.ext ?_⟩⟩
  exact piecewise_eq_of_mem _ id (fun _ ↦ x) y.property

omit [RegularSpace X] [AbelianHomeomorphismGroup X] in
/-- Pseudocompactness passes to each open orbit. -/
theorem pseudocompact_orbit (x : X) : PseudocompactSpace (orbit x) := by
  obtain ⟨_, hc, hs⟩ := onto_orbit x
  exact PseudocompactSpace.of_surjective hc hs

/-- Each orbit need only admit its own compatible group structure. -/
theorem finite_of_orbit_groups
    (h : ∀ x : X, AdmitsTopologicalGroupStructure (orbit x)) : Finite X := by
  have locally : IsLocallyConstant (orbit : X → Set X) := by
    refine (IsLocallyConstant.iff_exists_open _).mpr fun x ↦
      ⟨orbit x, (clopen_orbit x).isOpen, mem_orbit_self x, ?_⟩
    rintro _ ⟨e, rfl⟩
    exact Set.ext fun y ↦ ⟨fun ⟨f, hf⟩ ↦ ⟨e.trans f, hf⟩,
      fun ⟨f, hf⟩ ↦ ⟨e.symm.trans f, by simpa using hf⟩⟩
  have hf := PseudocompactSpace.finite_range locally
  have each (U) (hu : U ∈ range (orbit : X → Set X)) : U.Finite := by
    obtain ⟨x, rfl⟩ := hu
    have := abelianHomeomorphismGroup_of_isClopen (clopen_orbit x)
    have := CdhOrbits.homogeneous_orbit x
    have := pseudocompact_orbit x
    have := h x
    exact Set.finite_coe_iff.mp finite_of_homogeneous
  exact finite_univ_iff.mp ((hf.biUnion each).subset fun x _ ↦
    mem_iUnion₂.mpr ⟨_, mem_range_self x, mem_orbit_self x⟩)

omit [RegularSpace X] in
/-- A completely regular pseudocompact space with open orbits and abelian
homeomorphism group is finite under any one of the five trace hypotheses. -/
theorem finite_of_pseudocompact [CompletelyRegularSpace X]
    (h : TraceHypothesis X) : Finite X := by
  refine finite_of_orbit_groups fun x ↦ ?_
  have : Nonempty (orbit x) := ⟨x, mem_orbit_self x⟩
  have := abelianHomeomorphismGroup_of_isClopen (clopen_orbit x)
  have := CdhOrbits.homogeneous_orbit x
  have := pseudocompact_orbit x
  exact admits_of_pseudocompact (h.clopen (clopen_orbit x))

end TopologyByExample.Alpha.SemitopologicalGroups
