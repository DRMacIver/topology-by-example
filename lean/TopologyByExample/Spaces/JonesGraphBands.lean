/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphPattern

/-!
# Countably many compact products for testing cycles

Each injective input vector belongs to a product of rational closed
intervals. Choosing the radius sufficiently small leaves room to
perturb one edge at a time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Metric

/-- Rational closed balls of common radius, separated by space for bumps. -/
structure Bands (n : ℕ) where
  /-- Centres of the intervals. -/
  center : Edge n → ℚ
  /-- Common radius. -/
  r : ℚ
  pos : 0 < (r : ℝ)
  apart : ∀ i j, i ≠ j → 3 * (r : ℝ) < dist (center i : ℝ) (center j : ℝ)

namespace Bands

variable {n : ℕ} (k : Bands n)

instance : Countable (Bands n) :=
  Injective.countable (f := fun k : Bands n ↦ (k.center, k.r)) (by
    rintro ⟨s, r, hr, hs⟩ ⟨t, q, hq, ht⟩ h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rfl)

/-- All inputs constrained to their respective intervals. -/
def box : Set (Coords n) := {u | ∀ i, dist (u i) (k.center i : ℝ) ≤ k.r}

theorem compact : IsCompact k.box :=
  isCompact_pi_infinite (fun i ↦ isCompact_closedBall (k.center i : ℝ) k.r)

variable {k} {u v : Coords n}

theorem outside (hu : u ∈ k.box) {i j} (h : i ≠ j) :
    2 * (k.r : ℝ) < dist (u j) (k.center i : ℝ) := by
  have h₁ := dist_triangle (k.center i : ℝ) (u j) (k.center j : ℝ)
  rw [dist_comm (k.center i : ℝ) (u j)] at h₁
  linarith [hu j, k.apart i j h]

theorem same_edge (hu : u ∈ k.box) (hv : v ∈ k.box) {i j} (h : u i = v j) : i = j := by
  by_contra he
  have ht := hu i
  rw [h] at ht
  linarith [outside hv he, k.pos]

theorem injective (hu : u ∈ k.box) : Injective u := fun _ _ ↦ same_edge hu hu

private theorem margin (hu : Injective u) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ i j, i ≠ j → 5 * ε < dist (u i) (u j) := by
  have h : ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ i j, i ≠ j → 5 * ε < dist (u i) (u j) := by
    refine eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ ?_
    by_cases he : i = j
    · exact Eventually.of_forall fun _ hn ↦ (hn he).elim
    have hd := dist_pos.mpr (hu.ne he)
    filter_upwards [mem_nhdsWithin_of_mem_nhds (gt_mem_nhds (show (0 : ℝ) < dist (u i)
      (u j) / 5 by positivity))] with ε hε _
    exact (lt_div_iff₀' (by norm_num : (0 : ℝ) < 5)).mp hε
  have hn : ∀ᶠ ε : ℝ in 𝓝[>] 0, 0 < ε := self_mem_nhdsWithin
  exact (hn.and h).exists

theorem cover (hu : Injective u) : ∃ k : Bands n, u ∈ k.box := by
  obtain ⟨ε, hε, hm⟩ := margin hu
  obtain ⟨r, hr, hr'⟩ := exists_rat_btwn hε
  choose c hc hc' using fun i ↦ exists_rat_btwn (sub_lt_self (u i) hr)
  have hd (i) : dist (u i) (c i : ℝ) ≤ (r : ℝ) := by
    rw [Real.dist_eq, abs_of_pos (sub_pos.mpr (hc' i))]
    linarith [hc i]
  refine ⟨⟨c, r, hr, ?_⟩, hd⟩
  intro i j hij
  have ht := dist_triangle (u i) (c i : ℝ) (u j)
  have hb := dist_triangle (c i : ℝ) (c j : ℝ) (u j)
  rw [dist_comm (c j : ℝ)] at hb
  linarith [hd i, hd j, hm i j hij]

end Bands

end TopologyByExample.JonesGraph
