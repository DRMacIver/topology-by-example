/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Minimal
public import TopologyByExample.Theorems.DomainQuasiSober
public import TopologyByExample.Theorems.DomainQuasiCountCore

/-!
# A criterion using only the topology on compact subspaces

For the converse of the ambient theorem one may test bases in each
compact subspace itself. A smaller compact neighbourhood in its interior
lets a test at a minimal point serve as an ambient neighbourhood of the
current point. This also gives a local criterion without a Gδ requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

/-- A countable family of opens of K giving bases in K at its minimal
points. We write each relative open as a trace of an ambient open. -/
def RelativeBases (K : Set X) : Prop :=
  ∃ B : Set (Set X), B.Countable ∧ (∀ U ∈ B, IsOpen U) ∧
    ∀ x ∈ minima K, ∀ U ∈ 𝓝 x, ∃ W ∈ B, x ∈ W ∧ W ∩ K ⊆ U

theorem BasesAlong.relative {K : Set X} (h : BasesAlong (minima K)) :
    RelativeBases K := by
  obtain ⟨B, hc, ho, ht⟩ := h
  refine ⟨B, hc, ho, fun x hx U hu ↦ ?_⟩
  obtain ⟨W, hw, hm, hs⟩ := ht x hx U hu
  exact ⟨W, hw, hm, inter_subset_left.trans hs⟩

theorem of_relative [SoberSpace X] [LocallyCompactSpace X]
    (h : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ K ∈ 𝓝 x, IsCompact K ∧ K ⊆ U ∧
      RelativeBases K) : ConvergentlyStronglyChoquetSpace X := by
  apply of_countable_tests
  intro U hu x hx
  obtain ⟨K, hk, hc, hs, B, hb, ho, ht⟩ := h U hu x hx
  obtain ⟨L, hl, hm, hi⟩ := exists_compact_subset isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hk)
  obtain ⟨T, he⟩ := (hb.insert univ).exists_eq_range (insert_nonempty _ _)
  refine ⟨L, mem_interior_iff_mem_nhds.mp hm, hl, fun n ↦ T n ∩ K, fun y hy ↦ ?_⟩
  obtain ⟨f, hf, hfy, hm⟩ := SecondScott.exists_minimal_below hc (interior_subset (hi hy))
  refine ⟨f, hs hf, fun V hv ↦ ?_⟩
  obtain ⟨W, hw, hf, hs⟩ := ht f ⟨hf, hm⟩ V hv
  obtain ⟨n, rfl⟩ := (show W ∈ range T from he ▸ mem_insert_of_mem _ hw)
  exact ⟨n, inter_mem ((specLE_iff_specializes.mp hfy) ((ho _ hw).mem_nhds hf))
    (mem_interior_iff_mem_nhds.mp (hi hy)), hs⟩

theorem iff_local [SoberSpace X] [LocallyCompactSpace X] :
    ConvergentlyStronglyChoquetSpace X ↔
      ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ K ∈ 𝓝 x, IsCompact K ∧ K ⊆ U ∧ RelativeBases K := by
  refine ⟨fun h U hu x hx ↦ ?_, of_relative⟩
  obtain ⟨L, hl, hm, hs⟩ := exists_compact_subset hu hx
  obtain ⟨K, hk, he, hc, _, Y, hy, hi, B, hb, ho, ht⟩ :=
    h.compact_between_gdelta hl hu.isGδ hs
  refine ⟨K, mem_of_superset (mem_interior_iff_mem_nhds.mp hm) hk, hc, he,
    BasesAlong.relative ⟨B, hb, ho, fun y hm ↦ ?_⟩⟩
  obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp (hi hm.1)
  exact ht y (hm.2 z (hy hz) hzy ▸ hz)

theorem iff_relative [SoberSpace X] [LocallyCompactSpace X] :
    ConvergentlyStronglyChoquetSpace X ↔
      ∀ K : Set X, IsCompact K → IsGδ K → RelativeBases K := by
  refine ⟨fun h K hc hg ↦ (h.bases_minima hc hg).relative, fun h ↦ of_relative ?_⟩
  intro U hu x hx
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  obtain ⟨L, hl, hc, hs, V, hv, hb⟩ := QuasiMartin.compact_neighbourhood hu hx
  have hg : IsGδ (saturation L) := by
    have he : saturation L = ⋂ n, V n := by
      refine subset_antisymm (subset_iInter fun n _ h ↦ h _ (hv n)) ?_
      intro y hy W hw
      obtain ⟨n, hsub⟩ := hb W hw.1 hw.2
      exact hsub (mem_iInter.mp hy n)
    rw [he]
    exact IsGδ.iInter fun n ↦ (hv n).1.isGδ
  exact ⟨saturation L, mem_of_superset hl (subset_saturation _), IsCompact.saturation hc,
    fun _ hy ↦ hy _ ⟨hu, hs⟩, h _ (IsCompact.saturation hc) hg⟩

/-- In the domain study the core-compact case needs no separate local
compactness check once sobriety is established. -/
theorem iff_core_d [CoreCompactSpace X] [DSpace X] :
    ConvergentlyStronglyChoquetSpace X ↔ SoberSpace X ∧
      ∀ K : Set X, IsCompact K → IsGδ K → RelativeBases K := by
  refine ⟨fun h ↦ ⟨h.sober, fun K hk hg ↦ (h.bases_minima hk hg).relative⟩, ?_⟩
  rintro ⟨hs, ht⟩
  have : LocallyCompactSpace X := locallyCompactSpace_of_sober_of_coreCompact
  exact iff_relative.mpr ht

end TopologyByExample.ConvergentlyStronglyChoquetSpace
