/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactFilters

/-!
# Cluster points of filters with a countable member

The neighbourhoods governing sequences have a stronger version that
works for filters with a countable member. It holds in preregular
spaces of pointwise countable type, regular ω-bounded spaces and
core-compact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {X : Type*} [TopologicalSpace X]

/-- For filters with a countable member, membership of the sets of V
forces a cluster point in U. -/
def FilterClusters (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V : ℕ → Set X, Antitone V ∧ (∀ n, V n ∈ 𝓝 x) ∧
    ∀ f : Filter X, NeBot f → (∃ D ∈ f, D.Countable) → (∀ n, V n ∈ f) →
      ∃ z ∈ U, ClusterPt z f

/-- The filter condition implies the one for diagonal sequences. -/
theorem FilterClusters.clusters (h : FilterClusters X) : Clusters X := by
  intro U hu x hx
  obtain ⟨V, hd, hv, he⟩ := h U hu x hx
  refine ⟨V, hd, hv, fun a ha ↦ he (map a atTop) inferInstance
    ⟨range a, range_mem_map, countable_range a⟩ fun n ↦ ?_⟩
  exact (eventually_ge_atTop n).mono fun m hm ↦ hd hm (ha m)

/-- Regularity and compact closure of countable sets suffice. -/
theorem filter_bounded [RegularSpace X] (h : ∀ D : Set X, D.Countable → IsCompact (closure D)) :
    FilterClusters X := by
  intro U hu x hx
  obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  refine ⟨fun _ ↦ F, antitone_const, fun _ ↦ hf, ?_⟩
  rintro f _ ⟨D, hd, hdc⟩ hm
  obtain ⟨z, hz, he⟩ := ((h D hdc).inter_right hc).exists_clusterPt (f := f)
    (le_principal_iff.mpr (inter_mem (mem_of_superset hd subset_closure) (hm 0)))
  exact ⟨z, hs hz.2, he⟩

/-- The way-below relation supplies cluster points of arbitrary filters. -/
theorem filter_core [CoreCompactSpace X] : FilterClusters X := by
  intro U hu x hx
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U hu x hx
  refine ⟨fun _ ↦ V, antitone_const, fun _ ↦ hv.mem_nhds hxv, fun f _ _ hm ↦ ?_⟩
  by_contra! hn
  let B := {W : Set X | IsOpen W ∧ ∀ᶠ z in f, z ∉ W}
  have hc : U ⊆ ⋃₀ B := by
    intro z hz
    have hh := hn z hz
    rw [clusterPt_iff_frequently] at hh
    push Not at hh
    obtain ⟨N, hN, hmiss⟩ := hh
    obtain ⟨W, he, ho, hzw⟩ := mem_nhds_iff.mp hN
    exact ⟨W, ⟨ho, hmiss.mono fun _ hn hmem ↦ hn (he hmem)⟩, hzw⟩
  obtain ⟨F, hf, hfin, hcov⟩ := hw.2 B (fun _ h ↦ h.1) hc
  have he : ∀ᶠ z in f, ∀ W ∈ F, z ∉ W :=
    (eventually_all_finite hfin).mpr fun W hW ↦ (hf hW).2
  obtain ⟨z, hz, hz'⟩ := ((eventually_mem_set.mpr (hm 0)).and he).exists
  obtain ⟨W, hW, ha⟩ := hcov hz
  exact hz' W hW ha

/-- The countable outer base of a compact set controls arbitrary filters
after shrinking on the compact set. -/
theorem filter_type [R1Space X] (h : PointwiseCountableType X) : FilterClusters X := by
  intro U hu x hx
  obtain ⟨K, hxk, hk, hb⟩ := h x
  obtain ⟨V, hv, hs⟩ := shrink hk hu hx
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  refine ⟨fun n ↦ V ∩ B n, fun _ _ h ↦ inter_subset_inter_right _ (hh.antitone h),
    fun n ↦ inter_mem hv ((ho n).1.mem_nhds ((ho n).2 hxk)), fun f hf _ hm ↦ ?_⟩
  have ht : f ≤ 𝓝ˢ K := by
    intro W hw
    obtain ⟨n, hn⟩ := hh.mem_iff.mp hw
    exact mem_of_superset (hm n) (inter_subset_right.trans hn)
  have he : ∃ z ∈ K, ClusterPt z f := by
    by_contra! hn
    have hd : Disjoint (𝓝ˢ K) f := hk.disjoint_nhdsSet_left.mpr fun z hz ↦
      disjoint_iff.mpr (not_neBot.mp (hn z hz))
    exact hf.ne (disjoint_self.mp (hd.mono_left ht))
  obtain ⟨z, hz, hc⟩ := he
  exact ⟨z, hs ⟨hz, hc.mem_closure_of_mem _ (mem_of_superset (hm 0) inter_subset_left)⟩, hc⟩

/-- In a core-compact space take an open neighbourhood way below U. -/
theorem clusters_core [CoreCompactSpace X] : Clusters X :=
  filter_core.clusters

/-- A compact set of countable character through each point suffices
if the space is preregular. -/
theorem clusters_type [R1Space X] (h : PointwiseCountableType X) : Clusters X :=
  (filter_type h).clusters

end TopologyByExample.Alpha.CompactProducts
