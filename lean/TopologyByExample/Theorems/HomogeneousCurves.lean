/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcDetours
public import TopologyByExample.Theorems.ArcDispersion
import TopologyByExample.Theorems.PeanoRecognitionBranch
import TopologyByExample.Theorems.OneManifoldClassification
import TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Convex.Topology

/-!
# Homogeneous spaces without a circle

A contractible second-countable homogeneous Hausdorff Baire space containing
no circle is locally path connected. If nondegenerate,
it is the real line. In particular this recognizes the line among homogeneous
contractible Polish spaces of covering dimension at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

open unitInterval

variable {X : Type*} [TopologicalSpace X]

namespace ContinuumArcs

/-- The interior of an embedded interval gives path connected neighbourhoods. -/
private theorem interval_nhds {p : I → X} (hp : IsEmbedding p)
    {x : X} (hx : range p ∈ 𝓝 x) {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, IsPathConnected V ∧ V ⊆ U := by
  obtain ⟨t, rfl⟩ := mem_of_mem_nhds hx
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  obtain ⟨V, ⟨hv, hc⟩, hs⟩ := (path_connected_basis t).mem_iff.mp
    (hp.continuous.continuousAt.preimage_mem_nhds hU)
  have hm := hp.isInducing.image_mem_nhdsWithin hv
  rw [nhdsWithin_eq_nhds.mpr hx] at hm
  exact ⟨p '' V, hm, hc.image hp.continuous, image_subset_iff.mpr hs⟩

variable [ContractibleSpace X] [T2Space X] [HomogeneousSpace X]
  (hu : NoSimpleClosedCurve X)

include hu

/-- If a single arc has interior, the whole space is locally path connected. -/
theorem locallyPathConnected_of_interior {a b : X} (hi : (interior (arc a b)).Nonempty) :
    LocallyPathConnectedSpace X := by
  obtain ⟨x, hx⟩ := hi
  refine ⟨fun y ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  have hm : arc (e a) (e b) ∈ 𝓝 y := by
    rw [← he]
    exact mem_of_superset (e.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hx))
      (image_subset_iff.mpr fun _ h ↦ map_mem e h)
  by_cases h : e a = e b
  · rw [h, arc_self] at hm
    have hy : y = e b := mem_of_mem_nhds hm
    rw [← hy] at hm
    exact ⟨{y}, hm, isPathConnected_singleton _, singleton_subset_iff.mpr
      (mem_of_mem_nhds hU)⟩
  obtain ⟨p, hp, ha, hb⟩ := parametrization h
  rw [← ha, ← hb, arc_eq_range hu hp] at hm
  exact interval_nhds hp hm hU

variable [SecondCountableTopology X] [BaireSpace X]

/-- Homogeneous second-countable contractible Hausdorff Baire spaces without
simple closed curves are locally path connected. -/
theorem locallyPathConnected : LocallyPathConnectedSpace X := by
  by_cases h : ∀ x : X, ∃ z ∈ detour x, z ≠ x
  · obtain ⟨_, _, hi⟩ := interior_arc hu h
    exact locallyPathConnected_of_interior hu hi
  push Not at h
  obtain ⟨x, hx⟩ := h
  refine ⟨fun y ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨e, he⟩ := HomogeneousSpace.out y x
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hU
  have hs : detour y ⊆ V := by
    intro z hz
    have hz' := map_detour e hz
    rw [he] at hz'
    rwa [e.injective ((hx _ hz').trans he.symm)]
  have hm : pathComponentIn V y ∈ 𝓝 y := by
    filter_upwards [eventually_subset ho hs] with z hz
    exact (connected hu y z).subset_pathComponentIn (left _ _) hz (right _ _)
  exact ⟨pathComponentIn V y, hm, isPathConnected_pathComponentIn hy,
    pathComponentIn_subset.trans hv⟩

/-- A countable set meets every nondegenerate connected subset. -/
theorem dispersion : HasCountableDispersionSet X := by
  have := locallyPathConnected hu
  have : InjectivelyPathConnectedSpace X := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact DendriteTheory.hasCountableDispersionSet_of_noSimpleClosedCurve hu

end ContinuumArcs

namespace PolishSpaces

variable [HomogeneousSpace X] [ContractibleSpace X]

open ContinuumArcs

/-- Every nondegenerate contractible homogeneous second-countable Hausdorff
Baire space without a simple closed curve is homeomorphic to the real line. -/
theorem line_of_contractible_noSimpleClosedCurve [T2Space X] [SecondCountableTopology X]
    [BaireSpace X] [Nontrivial X] (hu : NoSimpleClosedCurve X) : Nonempty (X ≃ₜ ℝ) := by
  have := ContinuumArcs.locallyPathConnected hu
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨x, hx, ha, hb⟩ := ContinuumArcs.exists_between hu hab
  have hcut : ¬IsPreconnected (univ \ {x}) := by
    intro h
    have ha' : a ∈ (univ \ {x} : Set X) := ⟨trivial, ha.symm⟩
    have hb' : b ∈ (univ \ {x} : Set X) := ⟨trivial, hb.symm⟩
    have hp := (isOpen_univ.sdiff isClosed_singleton).isConnected_iff_isPathConnected.mp
      ⟨⟨a, ha'⟩, h⟩
    exact (hx _ hp ha' hb').2 rfl
  have hc := charts_of_homogeneous_local_cut isOpen_univ isPreconnected_univ (mem_univ x) hcut
  refine (Characterisations.connected_oneManifold hc (not_isEmpty_of_nonempty X)).resolve_right ?_
  rintro ⟨e⟩
  exact hu ⟨e.symm, e.symm.continuous⟩ e.symm.injective

/-- The dimension version uses normality to extend circle-valued maps. -/
theorem line_of_contractible_dimAtMostOne [T2Space X] [NormalSpace X] [SecondCountableTopology X]
    [BaireSpace X] [Nontrivial X] [DimAtMostOneSpace X] : Nonempty (X ≃ₜ ℝ) :=
  line_of_contractible_noSimpleClosedCurve
    DendriteTheory.noSimpleClosedCurve_of_contractible_dimAtMostOne

variable [IsCompletelyMetrizableSpace X] [SeparableSpace X]

/-- A contractible homogeneous Polish space of dimension at most one embeds in the line. -/
theorem embeddableInRealLine_of_contractible_dimAtMostOne [DimAtMostOneSpace X] :
    EmbeddableInRealLine X := by
  rcases subsingleton_or_nontrivial X with h | h
  · exact embeddableInRealLine_of_subsingleton
  let := upgradeIsCompletelyMetrizable X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  obtain ⟨e⟩ := line_of_contractible_dimAtMostOne (X := X)
  exact ⟨e, e.isEmbedding⟩

end PolishSpaces

end TopologyByExample
