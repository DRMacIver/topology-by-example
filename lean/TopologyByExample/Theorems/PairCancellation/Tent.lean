/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Transport
public import TopologyByExample.Theorems.FixedPointPanelContact.Arc

/-!
# A sideways graph over the distinguished axis

An image arc agrees with the original axis near both ends. In
between them it follows a graph with strictly positive height.
This keeps track of its parametrisation as well as its image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {X : Type} [MetricSpace X]

/-- A graph in the chart over a closed middle interval, with both
exterior parts left on the axis. -/
structure Tent (f : X ≃ₜ X) (e : Space → X) (O : Set X)
    (a b : ℝ) (l : ℝ → ℝ) : Prop where
  /-- The moving part starts after zero. -/
  left : 0 < a
  /-- Its base interval is nondegenerate. -/
  lt : a < b
  /-- It finishes before one. -/
  right : b < 1
  /-- Continuity of the height. -/
  cont : Continuous l
  /-- The speed change does not leave any lateral offset on the tails. -/
  zero : ∀ t ∉ Ioo a b, l t = 0
  /-- The whole open middle interval is offset. -/
  pos : ∀ t ∈ Ioo a b, 0 < l t
  /-- The graph lies inside the allowed region. -/
  inside : ∀ t ∈ Icc (0 : ℝ) 1, e (t, 0, l t) ∈ O
  /-- The new parameter is strictly ahead throughout the interior. -/
  image : ∀ s ∈ Icc (0 : ℝ) 1, ∃ t ∈ Icc (0 : ℝ) 1,
    f (e (s, 0)) = e (t, 0, l t) ∧ (s ∈ Ioo (0 : ℝ) 1 → s < t)
  /-- The region between the graph and the axis lies in the same patch. -/
  span : ∀ t ∈ Icc (0 : ℝ) 1, ∀ z ∈ Icc (0 : ℝ) (l t), e (t, 0, z) ∈ O

/-- Isotope an image arc to such a graph, preserving the fixed set
and allowing precomposition that fixes the source pointwise. -/
def Prepare (X : Type) [MetricSpace X] : Prop :=
  ∀ {e : Space → X} {O W : Set X} {f : X ≃ₜ X} {G : Isotopy X}, IsOpenEmbedding e →
    IsOpen W → e 0 ∈ W → e (1, 0) ∈ W → (∀ t x, x ∈ W → G.map t x = x) →
    IsOpen O → (∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O) →
    (∀ x ∈ O, f x = x → x = e 0 ∨ x = e (1, 0)) →
    (∀ t s, s ∈ Ioo (0 : ℝ) 1 → G.map t (f (e (s, 0))) ∈ O) →
    Radial f e → Advances (G.map 1 ∘ f) e →
    ∃ (P Q : Isotopy X) (a b : ℝ) (l : ℝ → ℝ),
      Crossing.Supported P (O \ {e 0, e (1, 0)}) ∧
      Crossing.Supported Q (O \ {e 0, e (1, 0)}) ∧
      (∀ x, Q.map 1 (f (P.map 1 x)) = x ↔ f x = x) ∧
      (∀ t ∈ Icc (0 : ℝ) 1, P.map 1 (e (t, 0)) = e (t, 0)) ∧
      Tent (((P.map 1).trans f).trans (Q.map 1)) e O a b l

end TopologyByExample.FixedPointIndex.Cancellation.Three
