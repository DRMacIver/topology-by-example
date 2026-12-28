/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitOrdinal
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountableKernels

/-!
# The poles and the closed ordinal subspace

The closure of the isolated points of a neighbourhood of either pole
contains a tail of the closed copy of ω₁. This rules out both Urysohn
separation and compact containment of the isolated points there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample.SplitOrdinal

open Space

theorem near_pole {b : Bool} {U : Set Space} (hu : IsOpen U) (hx : pole b ∈ U) :
    ∃ V : Set Index, IsOpen V ∧ ∞ ∈ V ∧ ∀ x : OmegaOne, (↑x : Index) ∈ V →
      ord x ∈ closure (U ∩ {z | IsOpen ({z} : Set Space)}) := by
  obtain ⟨V, hv, hi, he⟩ := hu.2 b ∞ hx
  refine ⟨V, hv, hi, fun x hx ↦ ?_⟩
  have hinj : Function.Injective (fun r : ℝ ↦ ((↑x : Index), r)) :=
    fun _ _ e ↦ congrArg Prod.snd e
  exact mem_closure_of_tendsto (row_limit b ↑x)
    ((hinj.tendsto_cofinite.eventually he).mono fun _ h ↦ ⟨h hx, (clopen_leaf b _).isOpen⟩)

theorem not_urysohn : ¬ T25Space Space := fun _ ↦ by
  obtain ⟨s, hs, t, ht, hst⟩ :=
    exists_nhds_disjoint_closure (x := pole false) (y := pole true) (by simp)
  obtain ⟨U, hsu, hu, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨V, htv, hv, hy⟩ := mem_nhds_iff.mp ht
  obtain ⟨W, hw, hi, ha⟩ := near_pole hu hx
  obtain ⟨Z, hz, hj, hb⟩ := near_pole hv hy
  obtain ⟨_, ⟨h₁, h₂⟩, x, rfl⟩ :=
    dense_iff_inter_open.mp (show Dense (range ((↑) : OmegaOne → Index)) from
      OnePoint.denseRange_coe) _ (hw.inter hz) ⟨∞, hi, hj⟩
  exact disjoint_left.mp hst (closure_mono (inter_subset_left.trans hsu) (ha x h₁))
    (closure_mono (inter_subset_left.trans htv) (hb x h₂))

theorem not_vanDouwen : ¬ VanDouwenDSpace Space := fun h ↦
  OmegaOne.not_compactSpace
    ((h.of_closedEmbedding closed_embedding).compact_of_limitPointCompact
      limitPointCompact_of_countablyCompactSpace)

private theorem escape (b : Bool) (V L : Set Space) (ho : IsOpen V) (hx : pole b ∈ V)
    (hc : IsCompact L) :
    ∃ d, IsOpen ({d} : Set Space) ∧ d ∈ V ∧ d ∉ L := by
  by_contra! h
  have hsub : V ∩ {z | IsOpen ({z} : Set Space)} ⊆ L :=
    fun z hz ↦ h z hz.2 hz.1
  obtain ⟨U, hu, hi, ha⟩ := near_pole ho hx
  have hw := ((OnePoint.isOpen_iff_of_mem hi).mp hu).2.union
    (closed_embedding.isCompact_preimage hc)
  have he : ((↑) ⁻¹' U : Set OmegaOne)ᶜ ∪ ord ⁻¹' L = univ := by
    apply eq_univ_of_forall
    intro x
    exact or_iff_not_imp_left.mpr fun h ↦ closure_minimal hsub hc.isClosed
      (ha x (not_not.mp h))
  rw [he] at hw
  exact OmegaOne.not_compactSpace ⟨hw⟩

theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space := by
  let D (r : ℝ) := leaf false (∞, r)
  let K := insert (pole false) (range D)
  have hK : IsCompact K := (row_limit false ∞).isCompact_insert_range_of_cofinite
  have hmem : pole false ∈ closure (K ∩ {z | IsOpen ({z} : Set Space)}) :=
    mem_closure_of_tendsto (row_limit false ∞) (Eventually.of_forall fun r ↦
      ⟨mem_insert_of_mem _ (mem_range_self r), (clopen_leaf _ _).isOpen⟩)
  have hne : pole true ∉ K := by simp [K, D]
  refine HomeoGroups.not_compactOpenHomeoGroup_of_isolated_escape hK hmem hne ?_
  intro y hy
  rcases hy with rfl | rfl
  · exact escape false
  · exact escape true

end TopologyByExample.SplitOrdinal
