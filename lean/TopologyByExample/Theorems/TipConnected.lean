/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
import TopologyByExample.Theorems.CountableDeletionTransfer

/-!
# Connected neighbourhoods at an added point with countable complements

Every nonempty open set of a nontrivial connected metrizable space is uncountable.
Thus an open neighbourhood of an added point with countable complement meets every
nonempty open set. This rules out any separation of that neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [MetrizableSpace X]
  [ConnectedSpace X] [Nontrivial X] {i : X → Y} (hi : IsOpenEmbedding i) (p : Y)
  (hp : (range i)ᶜ = {p}) (hc : ∀ U : Set Y, IsOpen U → p ∈ U → (i ⁻¹' U)ᶜ.Countable)

include hi hp hc

/-- Open neighbourhoods of the additional point are connected. -/
theorem isConnected_of_countable_remainder {U : Set Y} (hU : IsOpen U) (h : p ∈ U) :
    IsConnected U := by
  have meet {A B : Set Y} (hA : IsOpen A) (hB : IsOpen B) (ha : p ∈ A) (hb : B.Nonempty) :
      (A ∩ B).Nonempty := by
    by_cases hb' : p ∈ B
    · exact ⟨p, ha, hb'⟩
    obtain ⟨y, hy⟩ := hb
    have hyr : y ∈ range i := by
      by_contra hno
      have he : y ∈ ({p} : Set Y) := by rw [← hp]; exact hno
      exact hb' (mem_singleton_iff.mp he ▸ hy)
    obtain ⟨x, rfl⟩ := hyr
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    by_contra hn
    apply CountableDeletionTransfer.notCountableOfPreconnected hab
      (hB.preimage hi.continuous) ⟨x, hy⟩
    apply (hc A hA ha).mono
    intro z hz hza
    exact hn ⟨i z, hza, hz⟩
  refine ⟨⟨p, h⟩, fun A B hA hB hAB ha hb ↦ ?_⟩
  rcases hAB h with hpa | hpb
  · obtain ⟨z, ⟨hz, hza⟩, hzb⟩ := meet (hU.inter hA) hB ⟨h, hpa⟩ (hb.mono inter_subset_right)
    exact ⟨z, hz, hza, hzb⟩
  obtain ⟨z, ⟨hz, hzb⟩, hza⟩ := meet (hU.inter hB) hA ⟨h, hpb⟩ (ha.mono inter_subset_right)
  exact ⟨z, hz, hza, hzb⟩

/-- The extension remains connected. -/
theorem connected_of_countable_remainder : PreconnectedSpace Y :=
  ⟨(isConnected_of_countable_remainder hi p hp hc isOpen_univ (mem_univ p)).isPreconnected⟩

/-- Connected open neighbourhoods at the additional point complement the local
connectedness of the original open copy. -/
theorem locallyConnected_of_countable_remainder [LocallyConnectedSpace X] :
    LocallyConnectedSpace Y := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun y U hy ↦ ?_
  obtain ⟨V, hVU, hV, hyV⟩ := mem_nhds_iff.mp hy
  by_cases hyr : y ∈ range i
  · obtain ⟨x, rfl⟩ := hyr
    obtain ⟨W, hW, ho, hx, hw⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x _
        ((hV.preimage hi.continuous).mem_nhds hyV)
    exact ⟨i '' W, (image_subset_iff.mpr hW).trans hVU, hi.isOpenMap _ ho,
      mem_image_of_mem _ hx, hw.image _ hi.continuous.continuousOn⟩
  have he : y ∈ ({p} : Set Y) := by rw [← hp]; exact hyr
  obtain rfl := mem_singleton_iff.mp he
  exact ⟨V, hVU, hV, hyV, isConnected_of_countable_remainder hi _ hp hc hV hyV⟩

end TopologyByExample
