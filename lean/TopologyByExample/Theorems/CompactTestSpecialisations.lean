/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTestLayers
import Mathlib.Tactic.TypeStar

/-!
# Compact intersections in well-filtered R₀ spaces

On a compact Hausdorff test space, consider the compact saturations obtained
by intersecting the set under test with images of closed neighbourhoods.
Their common point is indistinguishable from the test value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactRadialLayers

variable {X : Type*} [TopologicalSpace X] [CompactlyGeneratedSpace X]
  [WellFilteredSpace X] [R0Space X]

/-- Compact traces suffice to detect closedness of a sequentially closed set. -/
theorem closed_of_wellFiltered_r0 {A : Set X} (ha : IsSeqClosed A)
    (hc : ∀ {C : Set X}, IsCompact C → IsCompact (A ∩ C)) : IsClosed A := by
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
    isClosed_of_closure_subset fun t ht ↦ ?_
  let B (N : Set K) := saturation (A ∩ f '' N)
  have hb : Monotone B := fun _ _ h _ hx U hu ↦
    hx U ⟨hu.1, (inter_subset_inter_right A (image_mono h)).trans hu.2⟩
  let F := {S | ∃ N ∈ 𝓝 t, IsClosed N ∧ B N = S}
  have hne : F.Nonempty := ⟨_, univ, univ_mem, isClosed_univ, rfl⟩
  have hdir : DirectedOn (· ⊇ ·) F := by
    rintro _ ⟨M, hmt, hmc, rfl⟩ _ ⟨N, hnt, hnc, rfl⟩
    exact ⟨_, ⟨M ∩ N, inter_mem hmt hnt, hmc.inter hnc, rfl⟩, hb inter_subset_left,
      hb inter_subset_right⟩
  have hcs : ∀ S ∈ F, IsCompact S ∧ IsSaturated S := by
    rintro _ ⟨N, -, hnc, rfl⟩
    exact ⟨IsCompact.saturation (hc (hnc.isCompact.image hf)), isSaturated_saturation _⟩
  have hmeet : (⋂₀ F).Nonempty := by
    by_contra hn
    obtain ⟨_, ⟨N, hnt, -, rfl⟩, hs⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      F hne hdir hcs ∅ isOpen_empty (fun x hx ↦ (hn ⟨x, hx⟩).elim)
    obtain ⟨x, hx, he⟩ := mem_closure_iff_nhds.mp ht N hnt
    exact hs (subset_saturation _ ⟨he, mem_image_of_mem f hx⟩)
  obtain ⟨z, hz⟩ := hmeet
  obtain ⟨x, hx, hxz⟩ := mem_saturation_iff.mp (hz _ ⟨univ, univ_mem, isClosed_univ, rfl⟩)
  have hzx := (specLE_iff_specializes.mp hxz).symm
  apply ha (x := fun _ ↦ x) (fun _ ↦ hx.1)
  refine tendsto_nhds.mpr fun U hu ht ↦ Eventually.of_forall fun _ ↦ ?_
  obtain ⟨N, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset ((hu.preimage hf).mem_nhds ht)
  exact specializes_iff_forall_open.mp hzx U hu (hz _ ⟨N, hn, hc, rfl⟩ U
    ⟨hu, inter_subset_right.trans (image_subset_iff.mpr hs)⟩)

/-- Hereditarily Lindelöf, compactly generated, well-filtered R₀ spaces are sequential. -/
theorem sequential_of_wellFiltered_r0 [HereditarilyLindelofSpace X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_wellFiltered_r0 ha (compact_inter ha)⟩

/-- A σ-locally finite network suffices in place of hereditary Lindelöfness. -/
theorem sequential_network_of_wellFiltered_r0 [SigmaLocallyFiniteNetwork X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_wellFiltered_r0 ha (stable_network ha).compact⟩

/-- Countable spread gives countable tightness in compactly generated well-filtered R₀ spaces. -/
theorem tight_of_wellFiltered_r0 [CountableSpread X] : CountablyTightSpace X :=
  tight_of_closed fun _ ha ↦ closed_of_wellFiltered_r0 ha.isSeqClosed ha.compact_inter

end TopologyByExample.CompactRadialLayers
