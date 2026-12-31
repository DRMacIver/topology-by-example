/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Covers
import Mathlib.Analysis.Normed.Module.Ball.Pointwise
import Mathlib.Tactic.Linarith

/-!
# Expanding a pair across variable distance thresholds

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {r : ℂ → ℝ} {a : ℝ} {x y : ℂ}

/-- The endpoints lie on different components of the part of the
continuum within distance a of the first endpoint. -/
def Apart (K : Set ℂ) (a : ℝ) (x y : ℂ) : Prop :=
  ¬∃ S ⊆ K ∩ ball x a, IsPreconnected S ∧ x ∈ S ∧ y ∈ S

/-- For every assignment of sufficiently small positive radii, some
overlapping balls have images whose assigned balls are disjoint.
The radii need neither vary continuously nor be bounded away from zero. -/
theorem variable_expansion (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ a > 0, ∃ R > 0, ∀ r : ℂ → ℝ, (∀ x ∈ K, 0 < r x ∧ r x ≤ R) →
      ∃ x ∈ K, ∃ y ∈ K, dist x y < r x + r y ∧
        r (f x) + r (f y) ≤ dist (f x) (f y) ∧
        Apart K a (f x) (f y) ∧ Apart K a (f y) (f x) := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  refine ⟨D.a / 2, half_pos D.pos, D.R, D.radius_pos, ?_⟩
  intro r hr
  let U := ⋃ x ∈ K, ball x (r x)
  have hu : IsOpen U := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_ball
  have hs (x : ℂ) (hx : x ∈ K) : ball x (r x) ⊆ U :=
    fun _ h ↦ mem_iUnion₂.mpr ⟨x, hx, h⟩
  have hi : K ⊆ U := fun x hx ↦ hs x hx (mem_ball_self (hr _ hx).1)
  obtain ⟨x, hx, y, hy, hxy, hx', hy'⟩ := D.cover_obstruction hu hi
    (V := fun x ↦ ball x (r x)) (fun _ _ ↦ isOpen_ball)
    (fun _ h ↦ ball_subset_ball (hr _ h).2) (by
      intro z hz
      obtain ⟨x, hx, hz'⟩ := mem_iUnion₂.mp hz
      exact ⟨x, hx, hz'⟩)
  have h (p q : ℂ) (hj : ¬JoinedIn (U ∩ ball p (D.a / 2)) p q) :
      Apart K (D.a / 2) p q := by
    rintro ⟨S, hS, hc', hp, hq⟩
    exact hj (joined_open (hu.inter isOpen_ball)
      (fun _ hz ↦ ⟨hi (hS hz).1, (hS hz).2⟩) hc' hp hq)
  refine ⟨x, hx, y, hy, dist_lt_add_of_nonempty_ball_inter_ball hxy, ?_,
    h _ _ hx', h _ _ hy'⟩
  have hp := hr _ (hm hx)
  have hq := hr _ (hm hy)
  apply (disjoint_ball_ball_iff hp.1 hq.1).mp
  refine disjoint_left.mpr fun z hz hz' ↦ hx' ?_
  have hs' := isPreconnected_ball.union z hz hz' isPreconnected_ball
  refine joined_open (hu.inter isOpen_ball) ?_ hs'
    (Or.inl (mem_ball_self hp.1)) (Or.inr (mem_ball_self hq.1))
  rintro w (hw | hw)
  · exact ⟨hs _ (hm hx) hw, mem_ball.mpr (by
      linarith [mem_ball.mp hw, D.radius_small, D.pos, hp.2])⟩
  refine ⟨hs _ (hm hy) hw, mem_ball.mpr ?_⟩
  linarith [mem_ball.mp hw, mem_ball.mp hz, mem_ball.mp hz', D.radius_small, D.pos,
    hp.2, hq.2, dist_triangle4 w (f y) z (f x), dist_comm z (f y)]

/-- A fixed point follows if one can assign arbitrarily small positive
radii so that the map preserves overlaps of the corresponding discs. -/
theorem fixed_of_overlaps (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (h : ∀ R > 0, ∃ r : ℂ → ℝ, (∀ x ∈ K, 0 < r x ∧ r x ≤ R) ∧
      ∀ x ∈ K, ∀ y ∈ K, dist x y < r x + r y →
        dist (f x) (f y) < r (f x) + r (f y)) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨_, _, R, hr, h'⟩ := variable_expansion hk hc ho hf hm hn
  obtain ⟨r, hs, hpres⟩ := h R hr
  obtain ⟨x, hx, y, hy, hd, hd', _⟩ := h' r hs
  exact hd'.not_gt (hpres _ hx _ hy hd)

end TopologyByExample.PlanarLipschitz
