/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetCharacterization

/-!
# Countably complete filters on Alster spaces

A space is Alster if and only if each proper countably complete
filter can be refined to a proper countably complete filter
containing the neighbourhoods of some compact set. Refinements
can also be made along an arbitrary map into an Alster space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alster

variable {X : Type*} [TopologicalSpace X]

/-- Every Gδ set containing a limit compactum belongs to the filter. -/
theorem mem_of_isGδ {l : Filter X} [CountableInterFilter l] {K G : Set X}
    (hl : l ≤ 𝓝ˢ K) (hg : IsGδ G) (hs : K ⊆ G) : G ∈ l := by
  obtain ⟨D, ho, hc, rfl⟩ := hg
  exact (countable_sInter_mem hc).mpr fun U hu ↦ hl
    ((ho U hu).mem_nhdsSet.mpr (hs.trans (sInter_subset_of_mem hu)))

private theorem frequently (h : Alster X) (l : Filter X) [l.NeBot] [CountableInterFilter l] :
    ∃ K : Set X, IsCompact K ∧ ∀ G, IsGδ G → K ⊆ G → ∃ᶠ x in l, x ∈ G := by
  classical
  by_contra! hn
  let 𝒢 := {G : Set X | IsGδ G ∧ Gᶜ ∈ l}
  have hc (K : Set X) (hk : IsCompact K) :
      ∃ D : Finset (Set X), (∀ U ∈ D, U ∈ 𝒢) ∧ K ⊆ ⋃ U ∈ D, U := by
    obtain ⟨G, hg, hs, hm⟩ := hn K hk
    refine ⟨{G}, ?_, ?_⟩
    · simpa only [Finset.mem_singleton, forall_eq] using
        (show G ∈ 𝒢 from ⟨hg, hm⟩)
    simpa using hs
  obtain ⟨D, hd, hdc, he⟩ := h 𝒢 (fun _ ha ↦ ha.1) hc
  have hm : (⋃₀ D)ᶜ ∈ l := by
    rw [compl_sUnion, sInter_image]
    exact (countable_bInter_mem hdc).mpr fun _ hu ↦ (hd hu).2
  rw [he] at hm
  exact compl_notMem univ_mem hm

/-- A countably complete filter can be refined to converge to a compact
set along any given map into an Alster space. -/
theorem refine_map (h : Alster X) {A : Type*} (l : Filter A) [l.NeBot]
    [CountableInterFilter l] (p : A → X) :
    ∃ m : Filter A, m ≤ l ∧ m.NeBot ∧ CountableInterFilter m ∧
      ∃ K : Set X, IsCompact K ∧ Tendsto p m (𝓝ˢ K) := by
  obtain ⟨K, hk, hK⟩ := h.frequently (map p l)
  let g := countableGenerate {U : Set X | IsOpen U ∧ K ⊆ U}
  have hg : g ≤ 𝓝ˢ K := by
    intro S hs
    obtain ⟨U, ho, hku, hus⟩ := mem_nhdsSet_iff_exists.mp hs
    exact mem_of_superset (show U ∈ g from CountableGenerateSets.basic ⟨ho, hku⟩) hus
  refine ⟨l ⊓ comap p g, inf_le_left, ?_, inferInstance, K, hk,
    tendsto_iff_comap.mpr (inf_le_right.trans (comap_mono hg))⟩
  refine neBot_inf_comap_iff_map.mpr (inf_neBot_iff_frequently_right.mpr fun {q} hq ↦ ?_)
  obtain ⟨D, hd, hdc, hs⟩ := mem_countableGenerate_iff.mp (show {x | q x} ∈ g from hq)
  exact (hK _ ⟨D, fun _ hu ↦ (hd hu).1, hdc, rfl⟩
    (subset_sInter fun _ hu ↦ (hd hu).2)).mono fun _ hx ↦ hs hx

/-- The filter criterion for the Alster property. -/
theorem iff_filter : Alster X ↔
    ∀ l : Filter X, l.NeBot → CountableInterFilter l →
      ∃ m : Filter X, m ≤ l ∧ m.NeBot ∧ CountableInterFilter m ∧
        ∃ K : Set X, IsCompact K ∧ m ≤ 𝓝ˢ K := by
  refine ⟨fun h l _ _ ↦ ?_, fun h 𝒢 hg hc ↦ ?_⟩
  · obtain ⟨m, hm, hn, hi, K, hk, hs⟩ := h.refine_map l id
    exact ⟨m, hm, hn, hi, K, hk, tendsto_id'.mp hs⟩
  classical
  by_contra hn
  let l := countableGenerate ((fun U : Set X ↦ Uᶜ) '' 𝒢)
  have hl : l.NeBot := by
    refine neBot_iff.mpr fun he ↦ ?_
    have hm : (∅ : Set X) ∈ l := he ▸ mem_bot
    obtain ⟨D, hd, hd', hs⟩ := mem_countableGenerate_iff.mp hm
    refine hn ⟨(fun U : Set X ↦ Uᶜ) '' D, ?_, hd'.image _, eq_univ_of_forall fun x ↦ ?_⟩
    · rintro _ ⟨U, hu, rfl⟩
      obtain ⟨V, hv, rfl⟩ := hd hu
      simpa only [compl_compl] using hv
    by_contra hnx
    exact hs (mem_sInter.mpr fun U hu ↦ by
      by_contra hx
      exact hnx (mem_sUnion.mpr ⟨Uᶜ, mem_image_of_mem _ hu, hx⟩))
  obtain ⟨m, hm, hm', hi, K, hk, hs⟩ := h l hl inferInstance
  obtain ⟨D, hd, hD⟩ := hc K hk
  have hsub : K ⊆ ⋃₀ (D : Set (Set X)) := by
    simpa only [sUnion_eq_biUnion, Finset.mem_coe] using hD
  have hx := mem_of_isGδ hs (IsGδ.sUnion D.finite_toSet fun U hu ↦ hg U (hd U hu)) hsub
  apply compl_notMem hx
  rw [compl_sUnion, sInter_image]
  exact (countable_bInter_mem D.finite_toSet.countable).mpr fun U hu ↦ hm
    (CountableGenerateSets.basic (mem_image_of_mem _ (hd U hu)))

end TopologyByExample.Alster
