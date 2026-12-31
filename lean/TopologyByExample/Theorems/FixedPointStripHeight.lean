/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripCoordinates
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# A strip with prescribed contact set

Use distance to the fixed parameters, extended by zero off the interval,
as the height of a strip in the coordinate plane. The graph is straight
in another chart, obtained by adding this function to the second
coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] {e : Space n → X} {h : X → X} {d : ℝ → ℝ}

/-- A nonnegative height supported in the unit interval. -/
structure Height (d : ℝ → ℝ) : Prop where
  lipschitz : LipschitzWith 1 d
  nonneg : ∀ s, 0 ≤ d s
  outside : ∀ s, s ∉ Ioo 0 1 → d s = 0

theorem Height.continuous (hd : Height d) : Continuous d := hd.lipschitz.continuous

theorem Height.dist (hd : Height d) (s t : ℝ) : |d s - d t| ≤ |s - t| := by
  simpa [Real.dist_eq] using hd.lipschitz.dist_le_mul s t

theorem Height.le_left (hd : Height d) {s : ℝ} (hs : 0 ≤ s) : d s ≤ s := by
  simpa [hd.outside 0 (by simp), abs_of_nonneg hs, abs_of_nonneg (hd.nonneg s)]
    using hd.dist s 0

theorem Height.le_one (hd : Height d) (s : ℝ) : d s ≤ 1 := by
  by_cases hs : s ∈ Ioo (0 : ℝ) 1
  · exact (hd.le_left hs.1.le).trans hs.2.le
  rw [hd.outside _ hs]
  exact zero_le_one

/-- The upper edge of the strip. -/
@[expose] def upper (e : Space n → X) (d : ℝ → ℝ) (s : I) : X := e (s, d s, 0)

theorem upper_lines (he : IsOpenEmbedding e) (hd : Continuous d) :
    OnChartLines (2 + n) (upper e d) := by
  let f : Space n ≃ₜ Space n :=
    { toFun := fun x ↦ (x.1, x.2.1 + d x.1, x.2.2)
      invFun := fun x ↦ (x.1, x.2.1 - d x.1, x.2.2)
      left_inv := fun x ↦ by simp
      right_inv := fun x ↦ by simp
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have heq : upper e d = bottom (e ∘ f) := by
    ext s
    simp [upper, bottom, f]
  rw [heq]
  exact bottom_lines (he.comp f.isOpenEmbedding)

theorem upper_contacts (he : IsOpenEmbedding e) {s : I}
    (h : upper e d s ∈ range (bottom e)) : d s = 0 := by
  obtain ⟨t, ht⟩ := h
  exact congrArg (fun x : Space n ↦ x.2.1) (he.injective ht.symm)

/-- All fixed points of h lie on the lower horizontal edge. Its image
is the graph of the height function, with the same horizontal parameter. -/
structure Straight (h : X → X) (e : Space n → X) (d : ℝ → ℝ) : Prop where
  chart : IsOpenEmbedding e
  height : Height d
  fixed : ∀ x, h x = x → x ∈ range (bottom e)
  graph : ∀ s, h (bottom e s) = upper e d s

theorem Straight.fixed_iff (ha : Straight h e d) (s : I) :
    h (bottom e s) = bottom e s ↔ d s = 0 := by
  rw [ha.graph]
  refine ⟨fun h ↦ upper_contacts ha.chart ⟨s, h.symm⟩, fun h ↦ ?_⟩
  simp [upper, bottom, h]

end TopologyByExample.FixedPointIndex.ChartStrip
