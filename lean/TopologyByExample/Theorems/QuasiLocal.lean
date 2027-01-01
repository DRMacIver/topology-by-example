/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiBase
public import TopologyByExample.Theorems.QuasiForward

/-!
# Locally compact sober spaces with a countable base

For each intersection of two basic opens, including the whole space as a
basic open, cover the intersection by basic opens contained in compact
subsets of the intersection. If the sequence eventually stays in a member
of each eventually visited cover, then its cluster set meets every such
intersection. Stabilization of basic membership makes the cluster set
irreducible. Its generic point realizes the limiting membership pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Filter Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A locally compact sober space with a countable base is quasi-Polish. -/
theorem QuasiPolishSpace.of_locallyCompact [SecondCountableTopology X]
    [LocallyCompactSpace X] [SoberSpace X] : QuasiPolishSpace X := by
  obtain ⟨b, hc, _, hb⟩ := exists_countable_basis X
  obtain ⟨B, he⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  have hB : IsTopologicalBasis (range B) := by
    rw [← he]
    refine IsTopologicalBasis.of_isOpen_of_subset ?_ hb (subset_insert _ _)
    rintro s (rfl | hs)
    · exact isOpen_univ
    · exact hb.isOpen hs
  have ho (i) := hB.isOpen (mem_range_self i)
  let C (p : ℕ × ℕ) :=
    {k | ∃ K, IsCompact K ∧ B k ⊆ K ∧ K ⊆ B p.1 ∩ B p.2}
  refine ⟨inferInstance, complete_of_covers B hB C ?_⟩
  intro u hmem hcov
  let F := {x | MapClusterPt x atTop u}
  have hits (i j : ℕ) (hi : ∀ᶠ n in atTop, u n ∈ B i)
      (hj : ∀ᶠ n in atTop, u n ∈ B j) : (F ∩ (B i ∩ B j)).Nonempty := by
    have hev : ∀ᶠ n in atTop, ∃ k ∈ C (i, j), u n ∈ B k := by
      filter_upwards [hi.and hj] with n hn
      obtain ⟨K, hK, hnK, hsub⟩ := exists_compact_subset ((ho i).inter (ho j)) hn
      obtain ⟨_, ⟨k, rfl⟩, hnk, hk⟩ := hB.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hnK)
      exact ⟨k, ⟨K, hK, hk, hsub⟩, hnk⟩
    obtain ⟨k, ⟨K, hK, hk, hsub⟩, hevk⟩ := hcov (i, j) hev
    have ht : map u atTop ≤ 𝓟 K :=
      le_principal_iff.mpr (mem_map.mpr (hevk.mono fun _ h ↦ hk h))
    obtain ⟨x, hx, hc⟩ := hK.exists_mapClusterPt ht
    exact ⟨x, hc, hsub hx⟩
  have visits (i) (h : (F ∩ B i).Nonempty) : ∀ᶠ n in atTop, u n ∈ B i := by
    obtain ⟨x, hx, hxi⟩ := h
    exact (hmem i).resolve_right (mapClusterPt_iff_frequently.mp hx _ ((ho i).mem_nhds hxi))
  have refine_open (U : Set X) (hU : IsOpen U) (h : (F ∩ U).Nonempty) :
      ∃ i, B i ⊆ U ∧ ∀ᶠ n in atTop, u n ∈ B i := by
    obtain ⟨x, hx, hxU⟩ := h
    obtain ⟨_, ⟨i, rfl⟩, hxi, hi⟩ := hB.mem_nhds_iff.mp (hU.mem_nhds hxU)
    exact ⟨i, hi, visits i ⟨x, hx, hxi⟩⟩
  have hirr : IsIrreducible F := by
    constructor
    · obtain ⟨i, hi⟩ : univ ∈ range B := he ▸ mem_insert _ _
      have hu : ∀ᶠ n in atTop, u n ∈ B i := by simp [hi]
      exact (hits i i hu hu).mono inter_subset_left
    · intro U V hU hV hu hv
      obtain ⟨i, hi, hui⟩ := refine_open U hU hu
      obtain ⟨j, hj, hvj⟩ := refine_open V hV hv
      exact (hits i j hui hvj).mono (inter_subset_inter_right _ (inter_subset_inter hi hj))
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_setOfPred_clusterPt
  refine ⟨x, fun i ↦ (hx.mem_open_set_iff (ho i)).trans ⟨visits i, fun hi ↦ ?_⟩⟩
  obtain ⟨y, hy, hyi, _⟩ := hits i i hi hi
  exact ⟨y, hy, hyi⟩

end TopologyByExample
