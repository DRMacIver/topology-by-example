/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Refining
public import TopologyByExample.Theorems.PlanarLipschitz.Growth
import Mathlib.Tactic.Linarith

/-!
# Long finite traces with small inflation and small radii

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {a α R t : ℝ} {r : ℕ → ℝ} {x : ℂ} {n : ℕ}

/-- The scales controlling image distances also bound how fast a trace
can escape. -/
theorem Trace.le_scale (h : Trace K f a (r 0) α R n x t) (s : Scales K f r)
    (hm : MapsTo f K K) (hα : α ≤ 2) : t ≤ r n := by
  induction h with
  | start => exact le_rfl
  | @next n x y z t u h _ hy hd _ _ hu _ ih =>
    have h₁ := s.control _ x (h.mem hm) y hy (by linarith [s.pos n])
    have h₂ := mul_le_mul_of_nonneg_right hα (dist_nonneg (x := f x) (y := f y))
    linarith

/-- The data at a single position of a finite trace. -/
structure Position (K : Set ℂ) (f : ℂ → ℂ) (a α : ℝ)
    (X Y : ℕ → ℂ) (T : ℕ → ℝ) (i : ℕ) : Prop where
  /-- The first radius is positive. -/
  pos : 0 < T 0
  /-- No radius falls below the initial one. -/
  lower : T 0 ≤ T i
  /-- The centre belongs to the continuum. -/
  centre : X i ∈ K
  /-- The other endpoint belongs to the continuum. -/
  partner : Y i ∈ K
  /-- The endpoints are close. -/
  close : dist (X i) (Y i) < 2 * T i
  /-- Their images require a detour. -/
  blocked : Blocked K a (T 0) (f (X i)) (f (Y i))
  /-- The next centre is one of the images. -/
  next : X (i + 1) = f (X i) ∨ X (i + 1) = f (Y i)
  /-- The radius is determined by the distance between the images. -/
  radius : T (i + 1) = α * dist (f (X i)) (f (Y i)) / 2

/-- Even for a merely continuous map, arbitrary finite lengths of traces
can be achieved with every radius less than a prescribed bound. -/
theorem Displacement.prefix (D : Displacement K f)
    (hα : 1 < α) (hα' : α ≤ 2) (hR : 0 < R) (m : ℕ) :
    ∃ X Y : ℕ → ℂ, ∃ T : ℕ → ℝ, X 0 ∈ K ∧
      ∀ i ≤ m, Position K f D.a α X Y T i ∧ T i ≤ R := by
  obtain ⟨_, r, s, rfl, hb⟩ := many_scales D.compact D.cont D.maps
    (lt_min hR D.radius_pos) m
  obtain ⟨n, x, t, h, he⟩ := D.growth hα s.start (min_le_right R D.R)
  have hm : m < n := lt_of_not_ge fun hn ↦
    he.not_ge ((h.le_scale s D.maps hα').trans (hb n (Nat.lt_succ_of_le hn)))
  obtain ⟨X, Y, T, h₀, _, _, ha, ht⟩ := h.sequences D.maps
  refine ⟨X, Y, T, (ha _ (Nat.zero_le _)).1, fun i hi ↦ ?_⟩
  obtain ⟨hu, hy, hd, hh, hz, hv⟩ := ht i (hi.trans_lt hm)
  obtain ⟨hx, hlow⟩ := ha i (hi.trans hm.le)
  rw [← h₀] at hh hlow
  exact ⟨⟨h₀.symm ▸ s.start, hlow, hx, hy, hd, hh, hz, hv⟩, hu.trans (min_le_left _ _)⟩

end TopologyByExample.PlanarLipschitz
