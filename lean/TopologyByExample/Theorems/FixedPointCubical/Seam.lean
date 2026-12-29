/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Corner
public import TopologyByExample.Theorems.FixedPointCubical.Halves

/-!
# A seam with a prescribed side

Near the seam, membership in the side is constant locally at every
point of the wall off the seam. Alignment extends this test to the
entire open rounding ball around a vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {C V : Set X} {h : ℝ}

/-- The local alignment conditions for cutting the wall S along C. -/
structure Seam (π : X → Pt) (S C V : Set X) (h : ℝ) : Prop where
  closed : IsClosed C
  subset : C ⊆ S
  locus : ∀ x ∈ C, AlignedAt π C h x
  side : ∀ x ∈ C, AlignedAt π V h x
  stable : ∀ x ∈ C, ∀ y ∈ ball x (4 * h), y ∈ S → y ∉ C →
    Model π V y (fun _ ↦ y ∈ V)

theorem near_fine (P : X → Prop) (hc : IsCompact C) (ht : ∀ x ∈ C, ∀ᶠ y in 𝓝 x, P y) :
    ∀ᶠ h in fine, ∀ x ∈ C, ∀ y ∈ ball x (4 * h), P y := by
  have hs : C ⊆ interior {y | P y} := fun _ hx ↦ mem_interior_iff_mem_nhds.mpr (ht _ hx)
  exact padded_fine hc hs

theorem seam_fine (hp : Sheet π) (hc : Orthogonal π C) (hs : C ⊆ S)
    (hv : ∀ x ∈ C, ∃ u, Model π V x u ∧ ∀ i, Active u i → Level (π x i))
    (hm : ∀ x ∈ C, ∀ᶠ y in 𝓝 x, y ∈ S → y ∉ C → Model π V y (fun _ ↦ y ∈ V)) :
    ∀ᶠ h in fine, Seam π S C V h := by
  filter_upwards [hc.aligned hp hc.compact, aligned_on hp hc.compact hv,
    near_fine _ hc.compact hm] with h h₁ h₂ h₃
  exact ⟨hc.compact.isClosed, hs, h₁, h₂, h₃⟩

namespace Seam

variable {v w : Vertices π T h}

theorem rounded (e : Seam π S C V h) (g : Grid π T h) (hx : x ∈ C) (hv : dist v.val x < h) :
    v.val ∈ C := g.round_closed (e.locus _ hx) e.closed hx hv

theorem constant (e : Seam π S C V h) (g : Grid π T h) (hx : x ∈ C)
    (hv : v.val ∈ S) (hn : v.val ∉ C) (hd : dist v.val x < 4 * h) (hy : dist v.val y < h) :
    y ∈ V ↔ v.val ∈ V := by
  obtain ⟨a, u, ha, hu⟩ := e.side _ hx
  have hv' : v.val ∈ ball x (8 * h) := mem_ball.mpr (by linarith [g.pos])
  have hy' : y ∈ ball x (8 * h) := mem_ball.mpr (by
    linarith [dist_triangle y v.val x, dist_comm y v.val, g.pos])
  rw [← hu.eval g.sheet ha hv' hy' v.property.2 g.pos (g.projected hy),
    (e.stable _ hx _ hd hv hn).test g.sheet]

end Seam

end TopologyByExample.FixedPointIndex.Cubical
