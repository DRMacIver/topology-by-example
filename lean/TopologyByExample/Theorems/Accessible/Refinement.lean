/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Boxes
public import TopologyByExample.Theorems.Accessible.Tracking
import Mathlib.Tactic.Linarith

/-!
# Refining a planar chain

First choose the speed so that the new axis tracks the prescribed labels
in the old chart. Then thicken a finite part of the axis by a common
positive amount. The resulting links have small diameter in the plane.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

/-- A chain of links obtained from a chart at positive thickness. -/
structure Layout where
  /-- Ambient chart. -/
  chart : Chart
  /-- Vertical half-width. -/
  width : ℝ
  /-- The rectangles have interior. -/
  pos : 0 < width

/-- The link of the chain at an integer label. -/
def Layout.link (E : Layout) (i : ℤ) : Set Plane := strip E.chart E.width i

/-- Nesting and mesh bounds on the used range of the new chain. -/
def Refines (E F : Layout) (u : ℤ → ℤ) (m : ℕ) (ε : ℝ) : Prop :=
  ∀ i : ℤ, i.natAbs ≤ m → F.link i ⊆ E.link (u i) ∧
    ∀ z ∈ F.link i, ∀ w ∈ F.link i, dist z w < ε

private theorem thicken {η : ℝ} (hη : 0 < η) (F : Chart) (m : ℕ) :
    ∃ ρ > 0, ∀ i : ℤ, i.natAbs ≤ m → ∀ z ∈ box ρ i,
      dist (F.fn z) (F.fn (z.1, 0)) < η := by
  obtain ⟨δ, hδ, hd⟩ := F.control 1 m hη
  let ρ := min 1 (δ / 2)
  have hρ : 0 < ρ := lt_min zero_lt_one (half_pos hδ)
  have hρ' : ρ < δ := (min_le_right _ _).trans_lt (half_lt_self hδ)
  refine ⟨ρ, hρ, fun i hi z hz ↦ ?_⟩
  obtain ⟨hx, hy⟩ := mem_box.mp hz
  apply hd i hi _ (mem_box.mpr ⟨hx, hy.trans (min_le_left _ _)⟩) (z.1, 0)
    (mem_box.mpr ⟨hx, by norm_num⟩)
  simpa [Prod.dist_eq, Real.dist_eq, hδ] using hy.trans_lt hρ'

private theorem near_box {j : ℤ} {a ρ η : ℝ} {z : Plane}
    (ha : |a - (j : ℝ)| ≤ 2) (h₁ : η ≤ 1) (h₂ : 2 * η ≤ ρ)
    (hz : dist z (a, 0) < 2 * η) : z ∈ box ρ j := by
  simp only [Prod.dist_eq, Real.dist_eq, sub_zero, max_lt_iff] at hz
  refine mem_box.mpr ⟨?_, hz.2.le.trans h₂⟩
  exact (abs_sub_le z.1 a (j : ℝ)).trans (by linarith [hz.1])

/-- The required speed depends only on the old drawing, the bound on
old labels and the desired new mesh. -/
theorem Layout.refine (E : Layout) (B : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ u : ℤ → ℤ, Slow u N 4 → Oriented u → (∀ i, (u i).natAbs ≤ B) →
      ∀ m : ℕ, ∃ F : Layout, Refines E F u m ε := by
  obtain ⟨δ, hδ, hd⟩ := E.chart.control E.width B hε
  let η := min 1 (min (E.width / 2) (δ / 4))
  have hη : 0 < η := lt_min zero_lt_one (lt_min (half_pos E.pos) (by positivity))
  have h₁ : η ≤ 1 := min_le_left _ _
  have h₂ : 2 * η ≤ E.width := by
    have : η ≤ E.width / 2 := (min_le_right _ _).trans (min_le_left _ _)
    linarith
  have h₃ : 4 * η ≤ δ := by
    have : η ≤ δ / 4 := (min_le_right _ _).trans (min_le_right _ _)
    linarith
  obtain ⟨N, hn⟩ := tracking hη
  refine ⟨N, fun u hu ho hb m ↦ ?_⟩
  obtain ⟨F, hf⟩ := hn u hu ho m
  obtain ⟨ρ, hρ, ht⟩ := thicken hη F m
  refine ⟨⟨E.chart.comp F, ρ, hρ⟩, fun i hi ↦ ?_⟩
  obtain ⟨a, ha, hclose⟩ := hf i hi
  have h (z : Plane) (hz : z ∈ box ρ i) : dist (F.fn z) (a, 0) < 2 * η := by
    calc
      _ ≤ _ := dist_triangle _ (F.fn (z.1, 0)) _
      _ < _ := by linarith [ht i hi z hz, hclose _ (mem_box.mp hz).1]
  have hm (z : Plane) (hz : z ∈ box ρ i) : F.fn z ∈ box E.width (u i) :=
    near_box ha h₁ h₂ (h z hz)
  constructor
  · rintro _ ⟨z, hz, rfl⟩
    exact ⟨F.fn z, hm _ hz, rfl⟩
  rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩
  apply hd _ (hb i) _ (hm _ hz) _ (hm _ hw)
  calc
    _ ≤ _ := dist_triangle_right _ _ ((a,0) : Plane)
    _ < _ := by linarith [h z hz, h w hw]

end TopologyByExample.Accessible
