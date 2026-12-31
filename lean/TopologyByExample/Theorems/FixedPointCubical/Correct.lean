/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Route
public import TopologyByExample.Theorems.FixedPointCubical.SlantDetour
public import TopologyByExample.Theorems.FixedPointCubical.SlantSize
import Mathlib.Tactic.Linarith

/-!
# A small correction when the terminal coordinate needs protection

Choose a short subinterval in the given slab. The affine block is
contained in a single ball whose diameter controls displacement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

open Sweep

variable {l : ℝ}

variable {γ η : ℝ → Shift} {f g : Pt ≃ₜ Pt}

/-- Room around the compact set for all corrections and the two transverse shears. -/
def Buffer (K O : Set Pt) (β : ℝ) : Prop := thickening (6 * β) K ⊆ O

theorem Buffer.ball_subset (h : Buffer K O β) (hβ : 0 < β) (hx : x ∈ K) :
    ball x (4 * β) ⊆ O := by
  intro y hy
  exact h (mem_thickening_iff.mpr ⟨x, hx, (mem_ball.mp hy).trans (by linarith)⟩)

theorem correct (hd : Sparse D) (ho : IsOpen O) (hs : Buffer K O β) (hβ : 0 < β)
    (hv : axis v ∈ K) (hp : Bounded β p) (hq : Bounded β q) (hn : p ≠ q)
    (hu : u < l) (hl : l < r) (hr : r < v) (hw : v - l < β)
    (ha : atShift l p ∉ J '' D) (hb : atShift r q ∉ J '' D) :
    ∃ g : Pt ≃ₜ Pt, Adjustment (slab O u v) g ∧ (∀ x, dist (g x) x < 10 * β) ∧
      (∀ t, t ≤ l ∨ r ≤ t → g (atShift t (join l r p q t)) = atShift t (join l r p q t)) ∧
      (∀ t ∈ Icc l r, g (atShift t (join l r p q t)) ∉ J '' D) := by
  let W := slab O u v ∩ ball (axis v) (4 * β)
  have hW : IsOpen W := (slab_open ho u v).inter isOpen_ball
  have hm : MapsTo (slant hl hn) block.region W := by
    intro x hx
    obtain ⟨⟨h₀, h₁⟩, h₂⟩ := slant_near hp hq hl hn hr hw hx
    exact ⟨⟨hs.ball_subset hβ hv (mem_ball.mpr h₂), hu.trans_le h₀, h₁.trans_lt hr⟩,
      mem_ball.mpr h₂⟩
  obtain ⟨g, hg, hfix, hclear⟩ := slant_detour hd hl hn hW hm ha hb
  refine ⟨g, hg.mono inter_subset_left, fun x ↦ ?_, hfix, hclear⟩
  by_cases hx : x ∈ W
  · have h₁ := mem_ball.mp (hg.support.maps hx).2
    have h₂ := mem_ball.mp hx.2
    exact (dist_triangle_right (g x) x (axis v)).trans_lt (by linarith)
  rw [hg.support.fix hx, dist_self]
  positivity

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
