/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Scale

/-!
# Neighbouring choices of sample

All possible roundings at a parameter in the middle collar form
a clique, and adjacent labels are one mesh step apart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Rim

open Metric Set Filter
open scoped Topology

variable {n : ℤ} {h t : ℝ} {u v : Site} {a b : Pt}

namespace Scale

variable (s : Scale n h)

include s

theorem nearby (ha : a ∈ middle) : ∃ i : Sample n, dist (place h i) a < h := by
  obtain ⟨v, hv⟩ := s.common_slab ha
  have hi : dist (locate h (indices h a)) a < h :=
    (dist_pi_lt_iff s.pos).mpr fun i ↦ index_close s.pos _
  exact ⟨⟨_, v, hv _ hi⟩, hi⟩

theorem index_bound (hu : dist (locate h u) a < h)
    (hv : dist (locate h v) a < h) (i : Axis) : u i ≤ v i + 1 := by
  have he : dist (locate h u) (locate h v) < 2 * h := by
    linarith [dist_triangle_right (locate h u) (locate h v) a]
  have h' := (dist_pi_lt_iff (mul_pos two_pos s.pos)).mp he i
  rw [Real.dist_eq, abs_lt, locate, locate] at h'
  have he' : (u i : ℝ) < v i + 2 :=
    (mul_lt_mul_iff_left₀ s.pos).mp (by linarith)
  have hh : u i < v i + 2 := by exact_mod_cast he'
  omega

theorem edge (ha : a ∈ middle) {i j : Sample n}
    (hi : dist (place h i) a < h) (hj : dist (place h j) a < h) :
    (grid n (5 * n)).edge i j := by
  obtain ⟨v, hv⟩ := s.common_slab ha
  exact ⟨fun _ ↦ ⟨s.index_bound hi hj _, s.index_bound hj hi _⟩, v, hv _ hi, hv _ hj⟩

theorem dist {i j : Sample n} (he : (grid n (5 * n)).edge i j) :
    dist (place h i) (place h j) ≤ h := he.1.locate_dist s.pos

end Scale

end TopologyByExample.FixedPointIndex.Cubical.Rim
