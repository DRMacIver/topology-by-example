/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Index
import TopologyByExample.Theorems.FixedPointPanelContact.Middle
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving a panel through an entire arc

A small correction frees all contact fibres at once. Advance the
lower graph to the upper one there by postcomposition in the free
region. The remaining motion can be made by conjugation away from
the source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {a b : ℝ}
  {l m r : ℝ → ℝ} {C O B : Set X} {f : X ≃ₜ X}

private theorem post (H : Setup f O C B e a b l r) (h₁ : Heights a b l m)
    (h₂ : Heights a b m r) {J : Isotopy X} (hJ : Supported J O)
    (hf : ∀ x, J.map 1 (f x) = x ↔ f x = x) (hb : EqOn (J.map 1) id B)
    (he : ∀ s ∈ Icc a b, J.map 1 (e (s, 0, l s)) = e (s, 0, m s))
    (ha : Disjoint (strip e a b m r) C) : Realized f O C B e a b l r := by
  have him : (f.trans (J.map 1)) '' C = edge e a b m ∪ B := by
    change (J.map 1 ∘ f) '' C = _
    rw [image_comp, H.image, image_union]
    congr 1
    · unfold edge
      rw [image_image]
      exact image_congr he
    exact (image_congr hb).trans (image_id _)
  have hg : Setup (f.trans (J.map 1)) O C B e a b m r := by
    refine ⟨h₂, H.chart, H.patch, fun x hx heq ↦ H.free x hx ((hf x).mp heq),
      H.source, H.obstacle, him, ?_, ?_⟩
    · rintro _ ⟨s, hs, z, hz, rfl⟩
      exact H.inside ⟨s, hs, z, ⟨(h₁.order _ hs).trans hz.1, hz.2⟩, rfl⟩
    exact fun s hs hlt z hz ↦ H.clear s hs ((h₁.order _ hs).trans_lt hlt) z
      ⟨(h₁.order _ hs).trans hz.1, hz.2⟩
  exact (hg.avoid ha).after hJ hf hb he

private theorem run [LocallyCompactSpace X] (H : Clear f O C B e a b l r)
    (hn : interior (hits e a b l r C) = ∅)
    (hd : Disjoint (hits e a b l r C) (returns f e a b l r)) :
    Realized f O C B e a b l r := by
  obtain ⟨J, hJ, hjc, hjf, U, hu, hU, _, hdis⟩ := H.free_guides hn hd
  obtain ⟨m, h₁, h₂, hsub, ha⟩ := H.middle hu hU
  have hs : strip e a b l m ⊆ strip e a b l r := by
    rintro _ ⟨s, ht, z, hz, rfl⟩
    exact ⟨s, ht, z, ⟨hz.1, hz.2.trans (h₂.order _ ht)⟩, rfl⟩
  have hv (s) (ht : s ∈ Icc a b) (hlt : l s < m s) (z) (hz : z ∈ Icc (l s) (m s)) :
      e (s, 0, z) ∈ U \ B :=
    ⟨hsub s ht hlt ⟨z, hz, rfl⟩, H.clear s ht (hlt.trans_le (h₂.order s ht))
      z ⟨hz.1, hz.2.trans (h₂.order s ht)⟩⟩
  obtain ⟨K, hK, hk, he⟩ := h₁.motion H.chart H.patch (hs.trans H.inside)
    (hu.sdiff H.obstacle.isClosed) hv
  have hk' : K ∈ Isotopy.supportedIn U := fun t x hx ↦ hk t x fun h ↦ hx h.1
  have hj (y) (hy : y ∈ edge e a b l ∪ B) : J.map 1 y = y := by
    rw [← H.image] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact hjc _ hx
  refine post H.toSetup h₁ h₂ (hJ.trans hK)
    (fun x ↦ (preserves hk' hdis x).trans (hjf x)) (fun x hx ↦ ?_) (fun s ht ↦ ?_) ha
  · exact (congrArg (K.map 1) (hj x (Or.inr hx))).trans (hk 1 x fun h ↦ h.2 hx)
  exact (congrArg (K.map 1) (hj _ (Or.inl ⟨s, ht, rfl⟩))).trans (he s ht)


/-- Move through a source on finitely many chart lines while preserving the fixed set. -/
theorem Clear.realize [CompactSpace X] (H : Clear f O C B e a b l r) :
    Realized f O C B e a b l r := by
  obtain ⟨g, h, Hg, hn, hd⟩ := H.separate
  exact h.transfer (run Hg hn hd)

assert_standard_axioms Clear.realize

end TopologyByExample.FixedPointIndex.PanelContact
