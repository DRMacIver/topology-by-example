/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Arms
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Lifting a pair of adjacent levels

The first coordinate denotes time in the next blue word. The second denotes
radius on the current blue arm. We lift each part of the route using a
simultaneous radial traversal, joining at an outer mark or at the hub.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace

/-- The near-coincidence relation for successive levels, in route time and radius. -/
def bridge (n : ℕ) : Set (ℝ × ℝ) :=
  {z | z.1 ∈ Icc 0 (total (n + 1) blue) ∧ z.2 ∈ Icc 0 2 ∧
    Near (tolerance n) (fold n (track (n + 1) blue z.1)) (fold n (leg blue z.2))}

/-- Time and radius at an outer letter of the next word. -/
def atLetter (n j : ℕ) : ℝ × ℝ := (2 * (j : ℝ), 1 + (word (n + 1) blue j).t)

variable {n j : ℕ}

private theorem bridge_bound (hj : j < last (n + 1) blue) :
    2 * (j : ℝ) + 2 ≤ total (n + 1) blue := by
  have h := letter_bound _ _ (show j + 1 ≤ last (n + 1) blue from hj)
  push_cast at h
  linarith

private theorem left (hj : j < last (n + 1) blue) :
    JoinedIn (bridge n) (atLetter n j) (2 * (j : ℝ) + 1, 0) := by
  let a := word (n + 1) blue j
  let f (z : ℝ × ℝ) := (2 * (j : ℝ) + 1 - a.clock z.1, z.2)
  have hc : Continuous f := by unfold f; fun_prop
  have h := (arm_match n (n + 1) blue j).map hc.continuousOn
  have h₀ : f (1 + a.t, 1 + a.t) = atLetter n j := by simp [f, atLetter, a]
  have h₁ : f (0, 0) = (2 * (j : ℝ) + 1, 0) := by simp [f]
  rw [h₀, h₁] at h
  apply h.mono
  rintro _ ⟨z, ⟨hx, hy, hz⟩, rfl⟩
  have hm := a.clock_mem hx
  refine ⟨?_, hy, ?_⟩
  · dsimp only [f]
    exact ⟨by linarith [hm.2, Nat.cast_nonneg (α := ℝ) j], by linarith [hm.1, bridge_bound hj]⟩
  · dsimp only [f]
    rwa [track_left hj hm, show (word (n + 1) blue j).radius (a.clock z.1) = z.1
      from a.radius_clock _]

private theorem right (hj : j < last (n + 1) blue) :
    JoinedIn (bridge n) (atLetter n (j + 1)) (2 * (j : ℝ) + 1, 0) := by
  let a := word (n + 1) blue (j + 1)
  let f (z : ℝ × ℝ) := (2 * (j : ℝ) + 1 + a.clock z.1, z.2)
  have hc : Continuous f := by unfold f; fun_prop
  have h := (arm_match n (n + 1) blue (j + 1)).map hc.continuousOn
  have h₀ : f (1 + a.t, 1 + a.t) = atLetter n (j + 1) := by
    simp [f, atLetter, a]
    ring
  have h₁ : f (0, 0) = (2 * (j : ℝ) + 1, 0) := by simp [f]
  rw [h₀, h₁] at h
  apply h.mono
  rintro _ ⟨z, ⟨hx, hy, hz⟩, rfl⟩
  have hm := a.clock_mem hx
  refine ⟨?_, hy, ?_⟩
  · dsimp only [f]
    exact ⟨by linarith [hm.1, Nat.cast_nonneg (α := ℝ) j], by linarith [hm.2, bridge_bound hj]⟩
  · dsimp only [f]
    rwa [track_right hj hm, show (word (n + 1) blue (j + 1)).radius (a.clock z.1) = z.1
      from a.radius_clock _]

private theorem join_letters (hj : j ≤ last (n + 1) blue) :
    JoinedIn (bridge n) (atLetter n 0) (atLetter n j) := by
  induction j with
  | zero =>
    have h : 0 < last (n + 1) blue := by have := last_large (n + 1) blue; omega
    exact JoinedIn.refl (left h).source_mem
  | succ j ih => exact (ih (by omega)).trans ((left hj).trans (right hj).symm)

/-- The whole next route can be followed while staying close on level `n`. -/
theorem bridge_path (n : ℕ) :
    JoinedIn (bridge n) (0, 2) (total (n + 1) blue, 2) := by
  have h := join_letters (n := n) le_rfl
  norm_num [atLetter, tip] at h
  exact h

end TopologyByExample.Hoehn
