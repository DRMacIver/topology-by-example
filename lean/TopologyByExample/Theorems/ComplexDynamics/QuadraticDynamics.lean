/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import MLC.Mandelbrot
public import TopologyByExample.Theorems.BoundedOrbits

/-!
# Quadratic dynamics in the dynamical plane and the parameter plane

In the dynamical plane we fix the parameter and vary the starting point. In the parameter
plane we fix the critical point and vary the parameter. Both loci can be tested using
closed discs. The radius in the dynamical plane may depend on the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Metric Function

namespace TopologyByExample

/-- The centred monic quadratic with critical value `c`. -/
abbrev quadraticMap (c : ℂ) : ℂ → ℂ := MLC.f c

/-- The filled Julia set of the quadratic, consisting of the points that do not escape. -/
def filledJuliaSet (c : ℂ) : Set ℂ := boundedOrbitSet (quadraticMap c)

/-- The Julia set of a quadratic is the frontier of its filled Julia set. -/
def juliaSet (c : ℂ) : Set ℂ := frontier (filledJuliaSet c)

/-- The Mandelbrot set in the parameter plane. -/
def mandelbrotSet : Set ℂ := {c | 0 ∈ filledJuliaSet c}

variable {c z : ℂ}

/-- The critical orbit characterisation, with no escape radius built into the definition. -/
theorem mem_mandelbrotSet_iff_isBounded :
    c ∈ mandelbrotSet ↔ Bornology.IsBounded (range fun n : ℕ ↦ (quadraticMap c)^[n] 0) := Iff.rfl

/-- The parameter locus agrees definitionally with the one in the local connectivity proof. -/
theorem mandelbrotSet_eq : mandelbrotSet = MLC.M := rfl

/-- A filled Julia set is completely invariant. -/
theorem quadraticMap_mem_filledJuliaSet_iff :
    quadraticMap c z ∈ filledJuliaSet c ↔ z ∈ filledJuliaSet c :=
  map_mem_boundedOrbitSet_iff

/-- Every point beyond both the critical value and the escape radius escapes. -/
theorem filledJuliaSet_subset (c : ℂ) : filledJuliaSet c ⊆ closedBall 0 (max 2 ‖c‖) := by
  intro z hz
  rw [mem_closedBall, dist_zero_right]
  by_contra! hout
  obtain ⟨h₂, hc⟩ := max_lt_iff.mp hout
  obtain ⟨B, hB⟩ := isBounded_iff_forall_norm_le.mp
    (show Bornology.IsBounded (range fun n : ℕ ↦ (quadraticMap c)^[n] z) from hz)
  have hr : 1 < ‖z‖ - 1 := by linarith
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt B hr
  have h := MLC.escape hr.le hc.le (by linarith) n
  have hle := h.trans (hB _ ⟨n, rfl⟩)
  exact hn.not_ge ((le_mul_of_one_le_right (by positivity) (by linarith : 1 ≤ ‖z‖)).trans hle)

/-- The escape test in the dynamical plane. -/
theorem mem_filledJuliaSet_iff :
    z ∈ filledJuliaSet c ↔ ∀ n : ℕ, ‖(quadraticMap c)^[n] z‖ ≤ max 2 ‖c‖ := by
  simpa only [filledJuliaSet, mem_closedBall, dist_zero_right] using
    (mem_boundedOrbitSet_iff_forall (x := z) isBounded_closedBall (filledJuliaSet_subset c))

/-- Compactness of every quadratic filled Julia set, including the disconnected ones. -/
theorem isCompact_filledJuliaSet (c : ℂ) : IsCompact (filledJuliaSet c) :=
  isCompact_boundedOrbitSet (f := quadraticMap c)
    ((continuous_id.pow 2).add continuous_const) (isCompact_closedBall _ _)
    isBounded_closedBall (filledJuliaSet_subset c)

/-- The Julia set is compact. -/
theorem isCompact_juliaSet (c : ℂ) : IsCompact (juliaSet c) :=
  (isCompact_filledJuliaSet c).of_isClosed_subset isClosed_frontier
    (isCompact_filledJuliaSet c).isClosed.frontier_subset

/-- In the parameter plane the single radius two suffices. -/
theorem mem_mandelbrotSet_iff :
    c ∈ mandelbrotSet ↔ ∀ n : ℕ, ‖(quadraticMap c)^[n] 0‖ ≤ 2 :=
  MLC.mem_M_iff

/-- The first iterate is the parameter itself. -/
theorem mandelbrotSet_subset : mandelbrotSet ⊆ closedBall 0 2 := MLC.M_subset

/-- The Mandelbrot set is compact. -/
theorem isCompact_mandelbrotSet : IsCompact mandelbrotSet := MLC.isCompact_M

/-- The first iterate of the critical point gives a second membership test. -/
theorem mem_mandelbrotSet_iff_self :
    c ∈ mandelbrotSet ↔ c ∈ filledJuliaSet c := by
  change (0 : ℂ) ∈ filledJuliaSet c ↔ _
  simpa only [quadraticMap, MLC.f, zero_pow (by decide : 2 ≠ 0), zero_add] using
    (quadraticMap_mem_filledJuliaSet_iff (c := c) (z := 0)).symm

/-- A round trap for the dynamical plane. It need not exhaust the filled Julia set. -/
theorem closedBall_subset_filledJuliaSet {r : ℝ} (h : r ^ 2 + ‖c‖ ≤ r) :
    closedBall 0 r ⊆ filledJuliaSet c := by
  apply subset_boundedOrbitSet isBounded_closedBall
  intro z hz
  rw [mem_closedBall, dist_zero_right] at hz ⊢
  apply (norm_add_le (z ^ 2) c).trans
  rw [norm_pow]
  exact (add_le_add_left (pow_le_pow_left₀ (norm_nonneg z) hz 2) _).trans h

/-- The closed disc of radius one quarter lies in the parameter locus. -/
theorem closedBall_quarter_subset_mandelbrotSet : closedBall 0 (1 / 4) ⊆ mandelbrotSet := by
  intro c hc
  rw [mem_closedBall, dist_zero_right] at hc
  have h : (1 / 2 : ℝ) ^ 2 + ‖c‖ ≤ 1 / 2 := by linarith
  exact closedBall_subset_filledJuliaSet h (mem_closedBall_self (by norm_num))

/-- The origin lies in the interior of the Mandelbrot set. -/
theorem zero_mem_interior_mandelbrotSet : (0 : ℂ) ∈ interior mandelbrotSet :=
  mem_interior_iff_mem_nhds.mpr
    (Filter.mem_of_superset (closedBall_mem_nhds _ (by norm_num : (0 : ℝ) < 1 / 4))
      closedBall_quarter_subset_mandelbrotSet)

end TopologyByExample
