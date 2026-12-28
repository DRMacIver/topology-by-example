/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitelySuslinian
public import TopologyByExample.Theorems.PlaneTopology.UnlinkedSets
import TopologyByExample.Theorems.ShortImages
import Mathlib.Tactic.Linarith

/-!
# A finiteness criterion for continuous images of a circle

For a continuous map from a Jordan curve, suppose the inverse images
of disjoint subcontinua of the image are unlinked. The image is then
finitely Suslinian. The proof uses only small connected pieces of the
curve and the order of a punctured circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti

namespace TopologyByExample

/-- If disjoint subcontinua have unlinked preimages on a Jordan curve,
its continuous image is finitely Suslinian. -/
theorem isFinitelySuslinian_image_of_unlinked {X Y : Type*} [TopologicalSpace X]
    [MetricSpace Y] {S : Set X} {F : X → Y} (hs : IsJordanCurve S) (hf : ContinuousOn F S)
    (h : ∀ A ⊆ F '' S, IsCompact A → IsConnected A →
      ∀ B ⊆ F '' S, IsCompact B → IsConnected B → Disjoint A B →
        UnlinkedOn S (F ⁻¹' A) (F ⁻¹' B)) : IsFinitelySuslinian (F '' S) := by
  let : LocallyConnectedSpace S := hs.locallyConnectedSpace
  refine isFinitelySuslinian_of_intersections (F := F) fun ε hε ↦ ?_
  have hδ : 0 < ε / 7 := by linarith
  obtain ⟨𝒰, h𝒰, hcov, hu⟩ :=
    exists_finite_preconnected_cover_of_continuousOn hs.isCompact hf hδ
  refine ⟨𝒰, h𝒰, fun A ha hk hc hd B hb hk' hc' hdis ↦ ?_⟩
  obtain ⟨U, hu', V, hv', W, hw', huv, huw, hvw, hua, hva, hwa, hn⟩ :=
    exists_three_disjoint_of_large_image hcov (fun _ hi ↦ (hu _ hi).2.2) ha
      hc.isPreconnected hδ (by linarith)
  by_contra! he
  exact hn <| (h A ha hk hc B hb hk' hc' hdis).subset_union_of_three hs
    (hu _ hu').1 (hu _ hv').1 (hu _ hw').1
    (hu _ hu').2.1 (hu _ hv').2.1 (hu _ hw').2.1
    huv huw hvw hua hva hwa (he U hu' hua) (he V hv' hva) (he W hw' hwa)

end TopologyByExample
