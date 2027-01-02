/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.Separation.Regular

/-!
# Spaces whose homeomorphisms do not shrink compact open sets

Let `X` be a locally compact zero-dimensional Hausdorff space such that no homeomorphism of `X` maps
a compact open set onto a proper subset of itself. Then inversion is continuous in the compact-open
topology on the homeomorphism group. Indeed, if a homeomorphism `g` maps a compact open set `D` into
its image under a homeomorphism `f`, then `g` and `f` map `D` onto the same set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample

/-- Between a compact set and an open set there is a compact open set. -/
theorem exists_compact_open {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X]
    [ZeroDimensionalSpace X] {C U : Set X} (hC : IsCompact C) (hU : IsOpen U) (h : C ⊆ U) :
    ∃ D, IsCompact D ∧ IsOpen D ∧ D ⊆ U ∧ C ⊆ D := by
  refine hC.induction_on (p := fun S ↦ ∃ D, IsCompact D ∧ IsOpen D ∧ D ⊆ U ∧ S ⊆ D)
    ⟨∅, isCompact_empty, isOpen_empty, empty_subset _, subset_rfl⟩ ?_ ?_ fun x hx ↦ ?_
  · rintro S T hST ⟨D, h1, h2, h3, h4⟩
    exact ⟨D, h1, h2, h3, hST.trans h4⟩
  · rintro S T ⟨D, h1, h2, h3, h4⟩ ⟨E, h5, h6, h7, h8⟩
    exact ⟨D ∪ E, h1.union h5, h2.union h6, union_subset h3 h7, union_subset_union h4 h8⟩
  · obtain ⟨L, hL, hLU, hLc⟩ := local_compact_nhds (hU.mem_nhds (h hx))
    obtain ⟨V, ⟨hV, hxV⟩, hVL⟩ := (nhds_basis_isClopen x).mem_iff.1 hL
    exact ⟨V, mem_nhdsWithin_of_mem_nhds (hV.isOpen.mem_nhds hxV), V,
      hLc.of_isClosed_subset hV.isClosed hVL, hV.isOpen, hVL.trans hLU, subset_rfl⟩

/-- The homeomorphism group is a topological group if no compact open set is mapped onto a proper
subset of itself. -/
theorem compactOpenHomeoGroup {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X]
    [ZeroDimensionalSpace X]
    (hX : ∀ C : Set X, IsCompact C → IsOpen C → ∀ h : X ≃ₜ X, h '' C ⊆ C → h '' C = C) :
    CompactOpenHomeoGroup X := by
  let t : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous fun h : X ≃ₜ X ↦ h.toContinuousMap := continuous_induced_dom
  refine ⟨continuous_induced_rng.2 ?_, continuous_induced_rng.2 ?_⟩
  · exact (hc.comp continuous_snd).compCM (hc.comp continuous_fst)
  · refine ContinuousMap.continuous_compactOpen.2 fun C hC U hU ↦ ?_
    refine isOpen_iff_mem_nhds.2 fun f hf ↦ ?_
    obtain ⟨D, hD, hDo, hDU, hCD⟩ : ∃ D, IsCompact D ∧ IsOpen D ∧ D ⊆ U ∧ f.symm '' C ⊆ D :=
      exists_compact_open (hC.image f.symm.continuous) hU (image_subset_iff.2 hf)
    have h1 : {g : X ≃ₜ X | MapsTo g D (f '' D)} ∈ 𝓝 f := by
      refine ((ContinuousMap.isOpen_setOfPred_mapsTo hD ?_).preimage hc).mem_nhds (mapsTo_image f D)
      exact f.isOpenMap D hDo
    refine mem_of_superset h1 fun g hg x hx ↦ ?_
    have h2 := hX D hD hDo (g.trans f.symm) (by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨z, hz, h3⟩ := hg hy
      change f.symm (g y) ∈ D
      rwa [← h3, f.symm_apply_apply])
    have h5 : f.symm x ∈ D := hCD ⟨x, hx, rfl⟩
    rw [← h2] at h5
    obtain ⟨y, hy, h3⟩ := h5
    have h4 : g y = x := f.symm.injective h3
    change g.symm x ∈ U
    rw [← h4, g.symm_apply_apply]
    exact hDU hy

end TopologyByExample
