/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Bridge.Indices
public import TopologyByExample.Forcing.Internal.Bridge.Subspace
public import TopologyByExample.Forcing.Internal.Paracompact
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Compactness.Paracompact

/-!
# Interpreting locally finite refinements in the full universe

Covers and refinements use possibly different index sets, with local
finiteness tested on indices. This avoids identifying multiple equal
members of a family during translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set Topology Filter Internal TransitiveModel

variable {α ι : Type} [TopologicalSpace α] {X I : ZFSet.{0}} (c : UniverseCode α X)
  (d : UniverseCode ι I) {s : ι → Set α}

/-- An indexed open cover agrees with the usual open cover. -/
theorem indexedCover_iff :
    IndexedCover X c.opens I (d.graph c.pow s) ↔
      (∀ i, IsOpen (s i)) ∧ ⋃ i, s i = univ := by
  simp only [IndexedCover, d.all_iff, d.apply_graph, c.pow_enc, c.mem_opens, c.all_iff,
    d.ex_iff, c.enc_mem, iUnion_eq_univ_iff]

/-- Local finiteness can be tested on open neighbourhoods. -/
theorem locallyFiniteFamily_iff :
    LocallyFiniteFamily univ X c.opens I (d.graph c.pow s) ↔ LocallyFinite s := by
  simp only [LocallyFiniteFamily, c.all_iff, c.ex_open, c.enc_mem, d.ex_finSubsets, d.all_iff,
    d.apply_graph, c.pow_enc, c.ex_subset_iff, d.enc_mem]
  constructor
  · intro h x
    obtain ⟨U, hu, hx, F, hf, hs⟩ := h x
    refine ⟨U, hu.mem_nhds hx, hf.subset ?_⟩
    rintro i ⟨y, hy, hyu⟩
    exact hs i ⟨y, hy, hyu⟩
  · intro h x
    obtain ⟨U, ⟨hx, hu⟩, hf⟩ := h.exists_mem_basis (nhds_basis_opens x)
    exact ⟨U, hu, hx, _, hf, fun _ h ↦ h⟩

/-- Paracompactness translates with no restriction on the size of the cover. -/
theorem paracompact_iff : Paracompact univ X c.opens ↔ ParacompactSpace α := by
  have h : ParacompactSpace α ↔
      ∀ (ι : Type) (s : ι → Set α), ((∀ i, IsOpen (s i)) ∧ ⋃ i, s i = univ) →
        ∃ (κ : Type) (t : κ → Set α), ((∀ j, IsOpen (t j)) ∧ ⋃ j, t j = univ) ∧
          LocallyFinite t ∧ ∀ j, ∃ i, t j ⊆ s i := by
    simp only [and_imp, and_assoc]
    exact ⟨fun h ↦ h.locallyFinite_refinement, fun h ↦ ⟨h⟩⟩
  rw [h, Paracompact]
  apply forall_types_iff
  intro ι I d
  rw [d.all_maps c.pow]
  refine forall_congr' fun s ↦ imp_congr (c.indexedCover_iff d) ?_
  apply exists_type_iff
  intro κ J e
  simp only [e.ex_maps c.pow, c.indexedCover_iff e, c.locallyFiniteFamily_iff e, e.all_iff,
    d.ex_iff, e.apply_graph, d.apply_graph, c.pow_enc, c.subsetCode_subset_iff]

/-- All subspaces, with their induced topologies, are accounted for. -/
theorem hereditarilyParacompact_iff :
    HereditarilyParacompact univ X c.opens ↔ HereditarilyParacompactSpace α := by
  simp only [HereditarilyParacompact, c.all_pow, c.subspaceOpens_eq, paracompact_iff]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

end TopologyByExample.Forcing.UniverseCode
