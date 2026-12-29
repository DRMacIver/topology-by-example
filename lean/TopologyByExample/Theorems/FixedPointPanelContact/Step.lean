/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Motion

/-!
# Realising an individual step of an arc motion

The stationary remainder for this step includes the parts of
the active subarc outside its moving parameter interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open ArcAvoidance Crossing Panel

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {a b : ℝ}
  {l r : ℝ → ℝ} {C O B : Set X} {f : X ≃ₜ X} {β γ : ℝ → X}

theorem subinterval (D : Diagram O β γ e a b l r) :
    Icc a b ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc D.left.le D.right.le

theorem Ready.panel (H : Ready f O C B β) (D : Diagram O β γ e a b l r)
    (hg : Disjoint (γ '' Icc 0 1) C) :
    Clear f O C (B ∪ β '' (Icc 0 1 \ Ioo a b)) e a b l r := by
  have hc : IsCompact (Icc (0 : ℝ) 1 \ Ioo a b) := isCompact_Icc.diff isOpen_Ioo
  have hb := H.obstacle.union (hc.image_of_continuousOn (H.cont.mono sdiff_subset))
  refine ⟨⟨D.heights, D.chart, H.patch, H.free, H.source, hb, ?_, D.inside, ?_⟩,
    .of_axis H.source H.axis, ?_, ?_⟩
  · rw [H.image]
    apply Subset.antisymm
    · rintro _ (⟨s, hs, rfl⟩ | h)
      · by_cases hi : s ∈ Icc a b
        · exact Or.inl ⟨s, hi, (D.start s hi).symm⟩
        exact Or.inr (Or.inr ⟨s, ⟨hs, fun h ↦ hi (Ioo_subset_Icc_self h)⟩, rfl⟩)
      exact Or.inr (Or.inl h)
    rintro _ (⟨s, hs, rfl⟩ | h | ⟨s, hs, rfl⟩)
    · exact Or.inl ⟨s, subinterval D hs, D.start s hs⟩
    · exact Or.inr h
    exact Or.inl ⟨s, hs.1, rfl⟩
  · intro s hs hlt z hz
    rintro (h | ⟨u, hu, he⟩)
    · exact disjoint_left.mp H.clear (D.inside ⟨s, hs, z, hz, rfl⟩) h
    have hi : s ∈ Ioo a b := by
      rcases hs.1.eq_or_lt with rfl | h₁
      · exact (hlt.ne D.heights.left).elim
      rcases hs.2.eq_or_lt with rfl | h₂
      · exact (hlt.ne D.heights.right).elim
      exact ⟨h₁, h₂⟩
    exact D.clear s hi z hz u hu.1 hu.2 he.symm
  · intro s hs
    rw [← D.start s hs]
    exact disjoint_left.mp H.start (mem_image_of_mem _ (subinterval D hs))
  intro s hs
  rw [← D.finish s hs]
  exact disjoint_left.mp hg (mem_image_of_mem _ (subinterval D hs))

theorem Ready.step [CompactSpace X] (H : Ready f O C B β) (D : Diagram O β γ e a b l r)
    (hg : Disjoint (γ '' Icc 0 1) C) : Motion f O C B β γ := by
  obtain ⟨P, Q, hP, hQ, hf, hc, hb, he⟩ := (H.panel D hg).realize
  refine ⟨P, Q, hP, hQ, hf, hc, fun _ hx ↦ hb (Or.inl hx), fun s hs ↦ ?_⟩
  by_cases hi : s ∈ Ioo a b
  · have ht := Ioo_subset_Icc_self hi
    rw [D.start s ht, D.finish s ht, he s ht]
  exact (hb (Or.inr ⟨s, ⟨hs, hi⟩, rfl⟩)).trans (D.outside s hs hi)

end TopologyByExample.FixedPointIndex.PanelContact
