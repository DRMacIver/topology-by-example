/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Data
public import TopologyByExample.Theorems.FixedPointCrossing.Pass

/-!
# Changing the interior of a panel

The two parametrised edges determine the desired motion.
Changing the chart in between is permissible provided that the
new strip stays in the open patch and keeps clear of the obstacle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

local notation "V" => ℝ × ℝ × ℝ

open Crossing

variable {X : Type} [MetricSpace X] {e g : V → X} {a b : ℝ}
  {l r : ℝ → ℝ} {C O B : Set X} {f : X ≃ₜ X}

/-- Agreement of the two parametrised edges. -/
def SameEdges (e g : V → X) (a b : ℝ) (l r : ℝ → ℝ) : Prop :=
  ∀ s ∈ Icc a b, g (s, 0, l s) = e (s, 0, l s) ∧ g (s, 0, r s) = e (s, 0, r s)

theorem SameEdges.transfer (h : SameEdges e g a b l r) (hh : Realized f O C B g a b l r) :
    Realized f O C B e a b l r := by
  obtain ⟨P, Q, hP, hQ, hf, hp, hq, hs⟩ := hh
  refine ⟨P, Q, hP, hQ, hf, hp, hq, fun s ht ↦ ?_⟩
  rw [← (h s ht).1, ← (h s ht).2]
  exact hs s ht

theorem Clear.change (H : Clear f O C B e a b l r) (hg : IsOpenEmbedding g)
    (h : SameEdges e g a b l r) (hi : strip g a b l r ⊆ O)
    (hb : ∀ s ∈ Icc a b, l s < r s → ∀ z ∈ Icc (l s) (r s), g (s, 0, z) ∉ B) :
    Clear f O C B g a b l r := by
  have heq : edge g a b l = edge e a b l :=
    Set.image_congr (fun s hs ↦ (h s hs).1)
  exact ⟨⟨H.heights, hg, H.patch, H.free, H.source, H.obstacle,
    by rw [heq, ← H.image], hi, hb⟩, H.axis,
    fun s hs ↦ by rw [(h s hs).1]; exact H.lower s hs,
    fun s hs ↦ by rw [(h s hs).2]; exact H.upper s hs⟩

/-- The open patch where the interior may be changed. -/
def patch (O B : Set X) (e : V → X) (a b : ℝ) (l r : ℝ → ℝ) : Set X :=
  O \ (B ∪ edge e a b l ∪ edge e a b r)

namespace Clear

variable (H : Clear f O C B e a b l r)

include H

theorem open_patch : IsOpen (patch O B e a b l r) :=
  H.patch.sdiff (((H.obstacle.union (compact_edge H.chart.continuous H.heights.lower)).union
    (compact_edge H.chart.continuous H.heights.upper)).isClosed)

theorem sub_patch : strip e a b l r ∩ C ⊆ patch O B e a b l r := by
  rintro _ ⟨⟨s, hs, z, hz, rfl⟩, hc⟩
  refine ⟨H.inside ⟨s, hs, z, hz, rfl⟩, ?_⟩
  have ht := H.strict hs hz hc
  rintro ((hw | ⟨u, hu, heq⟩) | ⟨u, hu, heq⟩)
  · exact H.clear s hs (ht.1.trans ht.2) z hz hw
  · exact H.lower u hu (mem_of_eq_of_mem heq hc)
  exact H.upper u hu (mem_of_eq_of_mem heq hc)

theorem moved {J : Isotopy X} (hJ : J ∈ Isotopy.supportedIn (patch O B e a b l r)) :
    SameEdges e (J.map 1 ∘ e) a b l r ∧ Clear f O C B (J.map 1 ∘ e) a b l r := by
  have heq : SameEdges e (J.map 1 ∘ e) a b l r :=
    fun s hs ↦ ⟨hJ 1 _ fun hx ↦ hx.2 (Or.inl (Or.inr ⟨s, hs, rfl⟩)),
      hJ 1 _ fun hx ↦ hx.2 (Or.inr ⟨s, hs, rfl⟩)⟩
  have ho : J ∈ Isotopy.supportedIn O := fun t x hx ↦ hJ t x fun h ↦ hx h.1
  refine ⟨heq, H.change ((J.map 1).isOpenEmbedding.comp H.chart) heq ?_ ?_⟩
  · rintro _ ⟨s, hs, z, hz, rfl⟩
    exact Isotopy.mapsTo_supportedIn ho 1 (H.inside ⟨s, hs, z, hz, rfl⟩)
  · intro s hs hlt z hz hy
    have hf' := hJ 1 _ (fun hx ↦ hx.2 (Or.inl (Or.inl hy)))
    exact H.clear s hs hlt z hz (((J.map 1).injective hf').symm ▸ hy)

end Clear

end TopologyByExample.FixedPointIndex.PanelContact
