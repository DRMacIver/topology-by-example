/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitSelection
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.ProperSpace
public import Mathlib.Topology.Connected.Basic
import Mathlib.Topology.Separation.Hausdorff

/-!
# Shadowing through expanding open maps

When a continuous open map sends a sphere far from the image
of its centre, its image of the open ball covers the corresponding
connected target ball. Applying this at every step of a sequence
with small errors gives an exact orbit in a prescribed compact
backward invariant set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set Function

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] [ProperSpace X] {f : X → X} {x : X} {r R : ℝ}

/-- A covering criterion for images of balls. It suffices to check
the sphere, without constructing a local inverse. -/
theorem ball_subset_image_ball_of_sphere (hf : Continuous f) (ho : IsOpenMap f)
    (hr : 0 < r) (hR : 0 < R) (hp : IsPreconnected (ball (f x) R))
    (hs : ∀ y, dist y x = r → R ≤ dist (f y) (f x)) :
    ball (f x) R ⊆ f '' ball x r := by
  refine hp.subset_left_of_subset_union (ho _ isOpen_ball)
    ((isCompact_closedBall x r).image hf).isClosed.isOpen_compl
    (disjoint_compl_right.mono_left (image_mono ball_subset_closedBall)) ?_
    ⟨f x, mem_ball_self hR, mem_image_of_mem _ (mem_ball_self hr)⟩
  intro z hz
  apply or_iff_not_imp_right.mpr
  intro hn
  obtain ⟨y, hy, rfl⟩ := not_not.mp hn
  exact ⟨y, mem_ball.mpr ((mem_closedBall.mp hy).lt_of_ne
    (fun he ↦ (hs y he).not_gt (mem_ball.mp hz))), rfl⟩

/-- A sequence of approximate orbit points close to a compact
backward invariant set can be shadowed inside that set. Expansion
is required only on spheres about the approximate orbit. -/
theorem exists_shadowing_orbit {K : Set X} {s : ℕ → X}
    (hf : Continuous f) (ho : IsOpenMap f) (hk : IsCompact K) (hi : f ⁻¹' K ⊆ K)
    (hr : 0 < r) (hR : r < R) (hp : ∀ x : X, IsPreconnected (ball x R))
    (hne : ∀ n, ∃ y ∈ K, dist y (s n) ≤ r)
    (he : ∀ n, dist (s (n + 1)) (f (s n)) < R - r)
    (hs : ∀ n y, dist y (s n) = r → R ≤ dist (f y) (f (s n))) :
    ∃ x ∈ K, ∀ n, dist (f^[n] x) (s n) ≤ r := by
  let T (n : ℕ) := K ∩ closedBall (s n) r
  have hcov (n : ℕ) : T (n + 1) ⊆ f '' T n := by
    intro y hy
    have hb : y ∈ ball (f (s n)) R := by
      rw [mem_ball]
      have h := add_lt_add_of_le_of_lt (mem_closedBall.mp hy.2) (he n)
      exact (dist_triangle y (s (n + 1)) _).trans_lt (by rwa [add_sub_cancel] at h)
    obtain ⟨z, hz, rfl⟩ :=
      ball_subset_image_ball_of_sphere hf ho hr (hr.trans hR) (hp _) (hs n) hb
    exact ⟨z, ⟨hi hy.1, ball_subset_closedBall hz⟩, rfl⟩
  have hn (n) : (T n).Nonempty := by
    obtain ⟨w, hw, hw'⟩ := hne n
    exact ⟨w, hw, mem_closedBall.mpr hw'⟩
  obtain ⟨x, hx⟩ := exists_orbit_mem_of_cover hf hcov hn
    (fun _ ↦ hk.isClosed.inter isClosed_closedBall) (hk.inter_right isClosed_closedBall)
  exact ⟨x, (hx 0).1, fun n ↦ mem_closedBall.mp (hx n).2⟩

end TopologyByExample
