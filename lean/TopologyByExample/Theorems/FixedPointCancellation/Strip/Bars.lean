/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripCoordinates
public import TopologyByExample.Theorems.FixedPointMoveOffFlats
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Separating one chart interval from another

Apply disjunction of low-dimensional flats to two horizontal segments,
each read in its own chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

/-- The horizontal axis of a chart, parameterized by all real numbers. -/
def lower (e : Space n → X) (s : ℝ) : X := e (s, 0, 0)

theorem continuous_lower (he : IsOpenEmbedding e) : Continuous (lower e) :=
  he.continuous.comp (continuous_id.prodMk continuous_const)

private theorem horizontal_flat (n : ℕ) (K : Set ℝ) :
    OnFlats 1 ((fun s : ℝ ↦ s • horizontal n) '' K) := by
  apply OnFlats.of_submodule (M := Submodule.span ℝ {horizontal n}) 0
  · exact (finrank_span_singleton (horizontal_ne_zero n)).le
  rintro _ ⟨s, _, rfl⟩
  rw [sub_zero]
  exact Submodule.smul_mem _ s (Submodule.subset_span rfl)

omit [MetricSpace X] in
private theorem lower_image (e : Space n → X) (K : Set ℝ) :
    (e ∘ splitAxes n) '' ((fun s : ℝ ↦ s • horizontal n) '' K) = lower e '' K := by
  rw [image_image]
  simp only [Function.comp_apply, horizontal_apply]
  rfl

theorem lower_disjunction {d : Space n → X} (hn : 2 ≤ n)
    (he : IsOpenEmbedding e) (hd : IsOpenEmbedding d)
    {K L : Set ℝ} (hk : IsCompact K) (hl : IsCompact L)
    {O : Set X} (ho : IsOpen O) (hs : lower e '' K ∩ lower d '' L ⊆ O)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      Disjoint (H.map 1 '' (lower e '' K)) (lower d '' L) := by
  rw [← lower_image, ← lower_image] at hs ⊢
  have hc := (splitAxes n).toHomeomorph.isOpenEmbedding
  have hp : Continuous fun s : ℝ ↦ s • horizontal n := by fun_prop
  exact move_off_flats (by omega : 4 ≤ 2 + n) (by omega : 1 + 1 < 2 + n)
    (he.comp hc) (hd.comp hc) (hk.image hp) (hl.image hp)
    (horizontal_flat n K) (horizontal_flat n L) ho hs hε

end TopologyByExample.FixedPointIndex.Cancellation
