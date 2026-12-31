/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Trace
public import TopologyByExample.Theorems.PlanarLipschitz.Neighbourhoods
import Mathlib.Tactic.Linarith

/-!
# Joining the images of overlapping balls

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {a r α β R t : ℝ} {x y : ℂ}

namespace Trace

/-- If a pair is blocked, both images receive a ball of the required
radius, either from the initial family or by one more step. -/
theorem propagate (hf : MapsTo f K K) (h : occurs K f a r α R x t)
    (ht : t ≤ R) (hy : y ∈ K) (hd : dist x y < 2 * t)
    (hb : Blocked K a r (f x) (f y)) {z : ℂ} (hz : z = f x ∨ z = f y) :
    occurs K f a r α R z (max r (α * dist (f x) (f y) / 2)) := by
  obtain ⟨n, hn⟩ := h
  rcases le_or_gt (α * dist (f x) (f y) / 2) r with hu | hu
  · rw [max_eq_left hu]
    exact initial (hz.elim (fun e ↦ e.symm ▸ hf (hn.mem hf)) (fun e ↦ e.symm ▸ hf hy))
  · rw [max_eq_right hu.le]
    exact ⟨n + 1, hn.next ht hy hd hb hz rfl hu⟩

private theorem diameter (hr : 0 < r) (hα : 1 < α) (hβα : 1 < β * α) (d : ℝ) :
    d < 2 * (β * max r (α * d / 2)) := by
  let s := max r (α * d / 2)
  have hp : 0 < s := lt_of_lt_of_le hr (le_max_left _ _)
  have hu : α * d / 2 ≤ s := le_max_right _ _
  apply (mul_lt_mul_iff_right₀ (show 0 < α by linarith)).mp
  change α * d < α * (2 * (β * s))
  linarith [mul_lt_mul_of_pos_left hβα hp]

/-- A possible next pair admits a short detour about one image in the
union of the shrunken balls. -/
theorem joined (hf : MapsTo f K K) (hr : 0 < r) (ha : 0 < a)
    (hα : 1 < α) (hβ : 1 / 2 < β) (hβα : 1 < β * α)
    (h : occurs K f a r α R x t) (ht : t ≤ R) (hy : y ∈ K)
    (hd : dist x y < 2 * t) (hclose : dist (f x) (f y) < a) :
    let W := shrunken K (occurs K f a r α R) β
    JoinedIn (W ∩ ball (f x) a) (f x) (f y) ∨ JoinedIn (W ∩ ball (f y) a) (f y) (f x) := by
  let W := shrunken K (occurs K f a r α R) β
  have hs : thickening (r / 2) K ⊆ W :=
    initial_shrunken hβ hr fun _ hx ↦ initial hx
  by_cases hb : Blocked K a r (f x) (f y)
  · have hx := h.choose_spec.mem hf
    have he := propagate hf h ht hy hd hb (Or.inl rfl)
    have he' := propagate hf h ht hy hd hb (Or.inr rfl)
    exact Or.inl (join_balls (mem_ball_self ha) (mem_ball.mpr (by rwa [dist_comm]))
      (inside_shrunken (hf hx) he) (inside_shrunken (hf hy) he') (diameter hr hα hβα _))
  · unfold Blocked at hb
    rw [not_and_or, not_not, not_not] at hb
    exact hb.imp (fun hj ↦ hj.mono fun _ hw ↦ ⟨hs hw.1, hw.2⟩)
      (fun hj ↦ hj.symm.mono fun _ hw ↦ ⟨hs hw.1, hw.2⟩)

end Trace

end TopologyByExample.PlanarLipschitz
