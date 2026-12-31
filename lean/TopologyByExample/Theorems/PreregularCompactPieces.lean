/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoProperties
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Compact neighbourhoods in spaces covered by preregular charts

A finite chart cover of a compact set allows us to avoid the frontiers of the charts.
At the remaining points each chart either contains the point or misses a neighbourhood
of it. This gives a compact preregular neighbourhood at some point of every nonempty
compact interior, which rules out meagreness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactCharts

variable {X : Type*} [TopologicalSpace X]

private theorem disjoint_in_chart {H A : Set X} (ho : IsOpen H) [R1Space H]
    (ha : IsOpen A) {x y : X} (hx : x ∈ H) (hy : y ∈ H) (hxa : x ∈ A) (hya : y ∉ A) :
    Disjoint (𝓝 y) (𝓝 x) := by
  have hne : ¬Inseparable (⟨x, hx⟩ : H) ⟨y, hy⟩ :=
    fun h ↦ hya ((h.mem_open_iff (ha.preimage continuous_subtypeVal)).mp hxa)
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := r1_separation hne
  exact Filter.disjoint_iff.mpr ⟨_, (ho.isOpenMap_subtypeVal _ hv).mem_nhds
    (mem_image_of_mem _ hyv), _, (ho.isOpenMap_subtypeVal _ hu).mem_nhds
      (mem_image_of_mem _ hxu), disjoint_image_of_injective Subtype.val_injective hd.symm⟩

/-- A compact set with interior contains a compact preregular set with interior if
every point has a preregular neighbourhood. -/
theorem exists_compact_piece (h : ∀ x : X, ∃ A ∈ 𝓝 x, R1Space A)
    {K : Set X} (hk : IsCompact K) (hn : (interior K).Nonempty) :
    ∃ C ⊆ K, IsCompact C ∧ (interior C).Nonempty ∧ R1Space C := by
  classical
  have chart (x : X) : ∃ H : Set X, IsOpen H ∧ x ∈ H ∧ R1Space H := by
    obtain ⟨A, ha, hr⟩ := h x
    exact ⟨interior A, isOpen_interior, mem_interior_iff_mem_nhds.mpr ha,
      (IsEmbedding.inclusion interior_subset).isInducing.r1Space⟩
  choose H ho hh hr using chart
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover H ho fun x _ ↦ mem_iUnion.mpr ⟨x, hh x⟩
  let B := ⋃ i ∈ F, frontier (H i)
  have hb : IsNowhereDense B := by
    refine IsNowhereDense.biUnion fun i _ ↦ isClosed_frontier.isNowhereDense_iff.mpr ?_
    rw [← frontier_compl]
    exact interior_frontier (ho i).isClosed_compl
  obtain ⟨x, hx, hxb⟩ : (interior K \ closure B).Nonempty := by
    by_contra hn'
    have hs := sdiff_eq_empty.mp (not_nonempty_iff_eq_empty.mp hn')
    exact hn.ne_empty (eq_empty_of_subset_empty (show interior K ⊆ ∅ from by
      rw [← show interior (closure B) = ∅ from hb]
      exact interior_maximal hs isOpen_interior))
  have hsep : Disjoint (𝓝ˢ (K \ H x)) (𝓝 x) := by
    rw [(hk.diff (ho x)).disjoint_nhdsSet_left]
    rintro y ⟨hy, hyx⟩
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hF hy)
    by_cases hxi : x ∈ closure (H i)
    · have hmem : x ∈ H i := by
        by_contra hn'
        exact hxb (subset_closure (mem_iUnion₂.mpr ⟨i, hi,
          (ho i).frontier_eq.symm ▸ ⟨hxi, hn'⟩⟩))
      have := hr i
      exact disjoint_in_chart (ho i) (ho x) hmem hyi (hh x) hyx
    exact Filter.disjoint_iff.mpr ⟨_, (ho i).mem_nhds hyi, _,
      isClosed_closure.isOpen_compl.mem_nhds hxi, disjoint_compl_right.mono_left subset_closure⟩
  obtain ⟨V, ⟨hv, hs⟩, hxv⟩ := (hasBasis_nhdsSet _).disjoint_iff_left.mp hsep
  have hsub : K \ V ⊆ H x :=
    fun _ hz ↦ Classical.byContradiction fun hno ↦ hz.2 (hs ⟨hz.1, hno⟩)
  have := hr x
  exact ⟨K \ V, sdiff_subset, hk.diff hv, ⟨x, mem_interior_iff_mem_nhds.mpr
    (inter_mem (mem_interior_iff_mem_nhds.mp hx) hxv)⟩,
      (IsEmbedding.inclusion hsub).isInducing.r1Space⟩

/-- Local preregularity suffices to make every compact subset of a meagre space
have empty interior. -/
theorem nowhere_of_meagre (h : ∀ x : X, ∃ A ∈ 𝓝 x, R1Space A)
    (hm : IsMeagre (univ : Set X)) : NowhereLocallyCompactSpace X := by
  constructor
  intro K hk
  by_contra hn
  obtain ⟨C, -, hc, hne, hr⟩ := exists_compact_piece h hk (ne_empty_iff_nonempty.mp hn)
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have : BaireSpace (interior C) :=
    (IsOpenEmbedding.inclusion interior_subset (isOpen_interior.preimage
      continuous_subtypeVal)).baireSpace
  have : Nonempty (interior C) := hne.to_subtype
  have hmi : IsMeagre (univ : Set (interior C)) :=
    hm.preimage_of_isOpenMap continuous_subtypeVal
      isOpen_interior.isOpenEmbedding_subtypeVal.isOpenMap
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hmi

/-- The locally Hausdorff case. -/
theorem nowhere_of_locallyHausdorff [LocallyHausdorffSpace X]
    (hm : IsMeagre (univ : Set X)) : NowhereLocallyCompactSpace X := by
  refine nowhere_of_meagre (fun x ↦ ?_) hm
  obtain ⟨H, hh, ht⟩ := LocallyHausdorffSpace.out x
  exact ⟨H, hh, inferInstance⟩

/-- The locally pseudometrizable case, with no point-separation assumption. -/
theorem nowhere_of_locallyPseudoMetrizable [LocallyPseudoMetrizableSpace X]
    (hm : IsMeagre (univ : Set X)) : NowhereLocallyCompactSpace X := by
  refine nowhere_of_meagre (fun x ↦ ?_) hm
  obtain ⟨H, hh, ht⟩ := LocallyPseudoMetrizableSpace.out x
  exact ⟨H, hh, inferInstance⟩

end TopologyByExample.CompactCharts
