/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneExactCompact
public import TopologyByExample.Theorems.SaturatedSubspaces

/-!
# Coherence and well-filteredness at infinity

When compact sets have compact closures, the one-point compactification
preserves both properties. Saturating traces on a closed compact set
allows the test to be made in the original space even without separation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

variable {X : Type*} [TopologicalSpace X] {A B : Set (OnePoint X)} {K : Set X}

private theorem trace_compact (ha : IsCompact A) (hc : IsClosed K) (hk : IsCompact K) :
    IsCompact (((↑) : X → OnePoint X) ⁻¹' A ∩ K) := by
  rw [isOpenEmbedding_coe.isEmbedding.isCompact_iff, image_preimage_inter]
  exact ha.inter_right (isClosed_image_coe.mpr ⟨hc, hk⟩)

private theorem sat_mono {C D : Set X} (h : C ⊆ D) : saturation C ⊆ saturation D :=
  fun _ hx U hu ↦ hx U ⟨hu.1, h.trans hu.2⟩

private theorem sat_trace (ha : IsSaturated A) :
    saturation (((↑) : X → OnePoint X) ⁻¹' A ∩ K) ⊆ ((↑) : X → OnePoint X) ⁻¹' A := by
  have hs := ha.preimage OnePoint.continuous_coe
  exact (sat_mono inter_subset_left).trans hs.subset

private theorem trace_inter [CoherentSpace X] (ha : IsCompact A) (sa : IsSaturated A)
    (hb : IsCompact B) (sb : IsSaturated B) (hc : IsClosed K) (hk : IsCompact K) :
    IsCompact (((↑) : X → OnePoint X) ⁻¹' (A ∩ B) ∩ K) := by
  let j : X → OnePoint X := (↑)
  have hm := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation (trace_compact ha hc hk)) (isSaturated_saturation _)
    (IsCompact.saturation (trace_compact hb hc hk)) (isSaturated_saturation _)
  have he : j ⁻¹' (A ∩ B) ∩ K =
      (saturation (j ⁻¹' A ∩ K) ∩ saturation (j ⁻¹' B ∩ K)) ∩ K := by
    ext x
    exact ⟨fun hx ↦ ⟨⟨subset_saturation _ ⟨hx.1.1, hx.2⟩,
        subset_saturation _ ⟨hx.1.2, hx.2⟩⟩, hx.2⟩,
      fun hx ↦ ⟨⟨sat_trace sa hx.1.1, sat_trace sb hx.1.2⟩, hx.2⟩⟩
  rw [he]
  exact hm.inter_right hc

private theorem enclosed (h : ∀ C : Set X, IsCompact C → IsCompact (closure C))
    (ha : IsCompact A) (hi : ∞ ∉ A) :
    ∃ C : Set X, IsClosed C ∧ IsCompact C ∧ A ⊆ ((↑) : X → OnePoint X) '' C := by
  let j : X → OnePoint X := (↑)
  have hs : A ⊆ range j := fun z hz ↦
    by_contra fun hn ↦ hi (OnePoint.notMem_range_coe_iff.mp hn ▸ hz)
  have hk : IsCompact (j ⁻¹' A) := isOpenEmbedding_coe.isEmbedding.isCompact_iff.mpr
    (by rwa [image_preimage_eq_of_subset hs])
  exact ⟨_, isClosed_closure, h _ hk, (image_preimage_eq_of_subset hs).symm.subset.trans
    (image_mono subset_closure)⟩

/-- Coherence passes to the one-point compactification if compact closures are available. -/
theorem coherent_of_closure [CoherentSpace X]
    (h : ∀ C : Set X, IsCompact C → IsCompact (closure C)) : CoherentSpace (OnePoint X) := by
  constructor
  intro A B ha sa hb sb
  have htest {K : Set X} := trace_inter (K := K) ha sa hb sb
  by_cases hi : ∞ ∈ A ∩ B
  · exact (compact_iff hi).mpr fun _ ↦ htest
  obtain ⟨K, hc, hk, hs⟩ : ∃ K : Set X, IsClosed K ∧ IsCompact K ∧
      A ∩ B ⊆ ((↑) : X → OnePoint X) '' K := by
    by_cases hai : ∞ ∈ A
    · obtain ⟨K, hc, hk, hs⟩ := enclosed h hb fun hbi ↦ hi ⟨hai, hbi⟩
      exact ⟨K, hc, hk, inter_subset_right.trans hs⟩
    obtain ⟨K, hc, hk, hs⟩ := enclosed h ha hai
    exact ⟨K, hc, hk, inter_subset_left.trans hs⟩
  have hm := (htest hc hk).image OnePoint.continuous_coe
  rwa [image_preimage_inter, inter_eq_self_of_subset_left hs] at hm

/-- Well-filteredness descends to the open subspace of ordinary points. -/
theorem filtered_of_onePoint [WellFilteredSpace (OnePoint X)] : WellFilteredSpace X :=
  WellFilteredSpace.of_isOpenEmbedding isOpenEmbedding_coe

/-- Well-filteredness passes to the compactification under the same closure condition. -/
theorem filtered_of_closure [WellFilteredSpace X]
    (h : ∀ C : Set X, IsCompact C → IsCompact (closure C)) :
    WellFilteredSpace (OnePoint X) := by
  constructor
  intro 𝒜 hn hd hs U ho hu
  let j : X → OnePoint X := (↑)
  obtain ⟨K, hc, hk, htest⟩ : ∃ K : Set X, IsClosed K ∧ IsCompact K ∧
      ∀ A ∈ 𝒜, A ∩ j '' K ⊆ U → ∃ B ∈ 𝒜, B ⊆ U := by
    by_cases hi : ∞ ∈ U
    · obtain ⟨hc, hk⟩ := (isOpen_iff_of_mem hi).mp ho
      refine ⟨_, hc, hk, fun A ha hA ↦ ⟨A, ha, ?_⟩⟩
      intro z hz
      cases z with
      | infty => exact hi
      | coe x => exact by_contra fun hx ↦ hx (hA ⟨hz, x, hx, rfl⟩)
    have hm : ∞ ∉ ⋂₀ 𝒜 := fun hx ↦ hi (hu hx)
    rw [mem_sInter] at hm
    push Not at hm
    obtain ⟨B, hb, hbi⟩ := hm
    obtain ⟨K, hc, hk, he⟩ := enclosed h (hs B hb).1 hbi
    refine ⟨K, hc, hk, fun A ha hA ↦ ?_⟩
    obtain ⟨C, hC, hca, hcb⟩ := hd A ha B hb
    exact ⟨C, hC, (subset_inter hca (hcb.trans he)).trans hA⟩
  let T (A : Set (OnePoint X)) := saturation (j ⁻¹' A ∩ K)
  have dir : DirectedOn (· ⊇ ·) (T '' 𝒜) := by
    rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
    obtain ⟨C, hC, hca, hcb⟩ := hd A ha B hb
    exact ⟨T C, mem_image_of_mem _ hC,
      sat_mono (inter_subset_inter (preimage_mono hca) Subset.rfl),
      sat_mono (inter_subset_inter (preimage_mono hcb) Subset.rfl)⟩
  have good : ∀ C ∈ T '' 𝒜, IsCompact C ∧ IsSaturated C := by
    rintro _ ⟨A, ha, rfl⟩
    exact ⟨IsCompact.saturation (trace_compact (hs A ha).1 hc hk), isSaturated_saturation _⟩
  have sub : ⋂₀ (T '' 𝒜) ⊆ j ⁻¹' U := by
    intro x hx
    exact hu (mem_sInter.mpr fun A ha ↦ sat_trace (hs A ha).2
      (mem_sInter.mp hx _ (mem_image_of_mem _ ha)))
  obtain ⟨_, ⟨A, ha, rfl⟩, hA⟩ := WellFilteredSpace.exists_subset_of_sInter_subset _
    (hn.image T) dir good _ (ho.preimage OnePoint.continuous_coe) sub
  apply htest A ha
  rintro _ ⟨hz, x, hx, rfl⟩
  exact hA (subset_saturation _ ⟨hz, hx⟩)

end TopologyByExample.OnePointTests
