/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMotions.Pull
public import TopologyByExample.Spaces.CarpetMotions.Slide
import Mathlib.Tactic.Linarith

/-!
# Two transverse slides fill a neighbourhood

Near the chart centre, a vertical slide followed by a horizontal slide relates any
pair of points of the domain. On a horizontal boundary segment, the horizontal slide
alone relates all sufficiently close pairs and preserves the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMotions

open Metric CarpetPlane OpenApproximation

namespace Patch

variable {B : Set P} (C : Patch B) {x y : P} {U V : Set P}

private theorem swap_mem {r : ℝ} : exchange x ∈ ball (0 : P) r ↔ x ∈ ball (0 : P) r := by
  change dist (exchange x) (exchange 0) < r ↔ dist x 0 < r
  rw [exchange_isometry.dist_eq]

/-- Interchanging the axes gives a new rectangular chart. -/
def swap : Patch (exchange '' B) where
  r := C.r
  a := C.b
  b := C.a
  positive := C.positive
  local_iff z hz := by
    change exchange (exchange z) ∈ exchange '' B ↔ _
    rw [exchange.injective.mem_set_image, C.local_iff _ (swap_mem.mpr hz)]
    exact and_comm

variable (hb : IsCompact B)

/-- Horizontal motion obtained by interchanging the axes. -/
def horizontal : Motion changes B :=
  pull generated_exchange (C.swap.slide (hb.image exchange.continuous))

theorem horizontal_within : (C.horizontal hb).Within (ball 0 C.r) :=
  within_mono (pull_within generated_exchange (C.swap.within _)) fun _ ↦ swap_mem.mp

theorem horizontal_snd (h : y ∈ (C.horizontal hb).value x) : y.2 = x.2 := h.2.1

theorem inner (hx : x ∈ ball (0 : P) (C.r / 8)) : x ∈ ball (0 : P) C.r :=
  ball_subset_ball (by linarith [C.positive]) hx

private theorem near (hx : x ∈ ball (0 : P) (C.r / 8))
    (hy : y ∈ ball (0 : P) (C.r / 8)) : dist x y ≤ taper 0 C.r x := by
  rw [taper_eq (C.inner hx)]
  linarith [mem_ball.mp hx, mem_ball.mp hy, dist_triangle x 0 y, dist_comm y 0, C.positive]

theorem horizontal_mem (hx : x ∈ ball (0 : P) (C.r / 8))
    (hy : y ∈ ball (0 : P) (C.r / 8)) (hy' : y ∈ B) (he : y.2 = x.2) :
    y ∈ (C.horizontal hb).value x :=
  ⟨mem_image_of_mem exchange hy', he,
    C.swap.near (swap_mem.mpr hx) (swap_mem.mpr hy)⟩

/-- The two slides in sequence. -/
def cross : Motion changes B := (C.slide hb).trans (C.horizontal hb) hb

theorem cross_within : (C.cross hb).Within (ball 0 C.r) :=
  (C.within hb).trans (C.horizontal_within hb) hb

theorem cross_mem (hx : x ∈ ball (0 : P) (C.r / 8)) (hx' : x ∈ B)
    (hy : y ∈ ball (0 : P) (C.r / 8)) (hy' : y ∈ B) :
    y ∈ (C.cross hb).value x := by
  let z : P := (x.1, y.2)
  have hz : z ∈ ball (0 : P) (C.r / 8) := by
    rw [mem_ball, dist_eq_max, max_lt_iff]
    exact ⟨(fst_bound x 0).trans_lt hx, (snd_bound y 0).trans_lt hy⟩
  have hz' : z ∈ B := (C.local_iff _ (C.inner hz)).mpr
    ⟨((C.local_iff _ (C.inner hx)).mp hx').1, ((C.local_iff _ (C.inner hy)).mp hy').2⟩
  exact ⟨z, ⟨hz', rfl, C.near hx hz⟩, C.horizontal_mem hb hz hy hy' rfl⟩

end Patch

end TopologyByExample.CarpetMotions
