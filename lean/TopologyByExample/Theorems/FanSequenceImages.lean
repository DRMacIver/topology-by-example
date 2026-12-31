/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniqueSequentialPaths
public import TopologyByExample.Theorems.CompactIntersections
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.DispersionFanImage
import all TopologyByExample.Theorems.RadialMore
import Mathlib.Tactic.TypeStar

/-!
# Countable fans in images of first countable compacta

A point in the closure of the image sees every member of some nested local
base in the source. Select a finite block in each image. The union, with the
limit, is countable and compact, so pseudoradiality and uniqueness of
sequential limits force it to be closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FanSequenceImages

open Set Filter Topology TopologicalSpace Function

universe u

variable {X : Type u} [TopologicalSpace X] [RadialMore.Pseudo X]
  [UniqueSequentialLimitsSpace X]

/-- Countable countably compact subspaces are closed. -/
theorem closed_countable {C : Set X} (hc : C.Countable) (hk : IsCountablyCompact C) :
    IsClosed C := by
  apply RadialMore.Pseudo.out
  apply RadialMore.countable_closed hc
  intro s y hs hy
  obtain ⟨z, hz, φ, hφ, ht⟩ := CompactGDelta.seqCompact_of_pseudoradial hk hs
  exact UniqueSequentialLimitsSpace.eq_of_tendsto ht (hy.comp hφ.tendsto_atTop) ▸ hz

variable [h : FanTightness .fin X]

/-- Images of compact subsets under continuous maps from first countable spaces are closed. -/
theorem closed_image {A : Type*} [TopologicalSpace A] [FirstCountableTopology A]
    {C : Set A} (hc : IsCompact C) {f : A → X} (hf : Continuous f) : IsClosed (f '' C) := by
  refine isClosed_of_closure_subset fun z hz ↦ ?_
  let l := comap f (𝓝 z) ⊓ 𝓟 C
  have hl : l.NeBot := by
    rw [show l = _ from rfl, neBot_inf_comap_iff_map', map_principal]
    exact mem_closure_iff_clusterPt.mp hz
  obtain ⟨a, ha, ht⟩ := hc (f := l) inf_le_right
  obtain ⟨B, hb, hm⟩ := (𝓝 a).exists_antitone_basis
  have hcl (n : ℕ) : z ∈ closure (f '' (B n ∩ C)) := by
    rw [mem_closure_iff]
    intro V hv hzv
    have hV : f ⁻¹' V ∩ C ∈ l :=
      inter_mem_inf (preimage_mem_comap (hv.mem_nhds hzv)) (mem_principal_self _)
    obtain ⟨x, hx, hvx, hcx⟩ := ((ht.frequently (p := fun t ↦ t ∈ B n)
      (hb.mem_of_mem trivial)).and_eventually (eventually_mem_set.mpr hV)).exists
    exact ⟨f x, hvx, x, ⟨hx, hcx⟩, rfl⟩
  obtain ⟨F, hs, hfin, hF⟩ := h.out z _ hcl
  have hfinite : ∀ n, (F n).Finite := hfin
  have hk : IsCompact (insert (f a) (⋃ n, F n)) := by
    apply DispersionFan.compact_blocks F hfinite
    intro U hu
    obtain ⟨k, -, hk⟩ := hb.mem_iff.mp (hf.continuousAt.preimage_mem_nhds hu)
    refine ⟨k, fun n hn _ hx ↦ ?_⟩
    obtain ⟨x, hx', rfl⟩ := hs n hx
    exact hk (hm hn hx'.1)
  have hclosed := closed_countable ((countable_iUnion fun n ↦ (hfinite n).countable).insert _)
    hk.isCountablyCompact
  rcases hclosed.closure_subset_iff.mpr (subset_insert _ _) hF with rfl | hz'
  · exact mem_image_of_mem _ ha
  obtain ⟨n, hn⟩ := mem_iUnion.mp hz'
  exact image_mono inter_subset_right (hs n hn)

/-- Paths can be shortened to arcs. -/
theorem arc [PathPreconnectedSpace X] : ArcConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ :=
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace.exists_injective_path x y hxy
  exact ⟨p, (IsClosedEmbedding.of_continuous_injective_isClosedMap p.continuous hp
    fun _ hc ↦ closed_image hc.isCompact p.continuous).isEmbedding⟩

/-- Local path connectedness gives local arc connectedness. -/
theorem locally_arc [LocallyPathConnectedSpace X] : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs, hc⟩ :=
    locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace.exists_open x U hU hx
  refine ⟨V, hv, hxv, hs, ⟨fun a b hab ↦ ?_⟩⟩
  obtain ⟨p, hp⟩ := hc.exists_injective_path a b hab
  refine ⟨p, (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp ?_⟩
  have hf := continuous_subtypeVal.comp p.continuous
  exact (IsClosedEmbedding.of_continuous_injective_isClosedMap hf (Subtype.val_injective.comp hp)
    fun _ hC ↦ closed_image hC.isCompact hf).isEmbedding

end TopologyByExample.FanSequenceImages
