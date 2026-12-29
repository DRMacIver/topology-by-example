/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Terminal.Ahead
import TopologyByExample.Theorems.ArcAvoidance.Pieces

/-!
# The two sides of a graph over a middle interval

A graph and the segment beneath it lie on two chart lines. The
union can therefore be separated from any ambient image of itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open ArcAvoidance Crossing PanelContact

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {a b : ℝ} {l : ℝ → ℝ}

/-- The entire source interval. -/
def source (e : Space → X) : Set X :=
  (fun s ↦ e (s, 0)) '' Icc (0 : ℝ) 1

/-- The two arcs between the points of departure and return. -/
def loop (e : Space → X) (a b : ℝ) (l : ℝ → ℝ) : Set X :=
  edge e a b 0 ∪ edge e a b l

theorem compact_source (he : IsOpenEmbedding e) : IsCompact (source e) :=
  isCompact_Icc.image (by fun_prop)

theorem compact_loop (he : IsOpenEmbedding e) (hl : Continuous l) :
    IsCompact (loop e a b l) :=
  (compact_edge he.continuous continuousOn_const).union
    (compact_edge he.continuous hl.continuousOn)

theorem separable_loop (he : IsOpenEmbedding e) (hl : Continuous l) (h : a ≤ b) :
    SeparablePair (loop e a b l) (loop e a b l) := by
  have hv (r : ℝ → ℝ) (hr : Continuous r) : OnAxis (edge e a b r) :=
      edge_axis he (l := r) ⟨h, hr.continuousOn, hr.continuousOn,
        fun _ _ ↦ le_rfl, rfl, rfl⟩
  have ha : IsCompact (edge e a b 0) := compact_edge he.continuous continuousOn_const
  have hb := compact_edge (a := a) (b := b) he.continuous hl.continuousOn
  have hv' (A : Set X) (hc : IsCompact A) (hA : OnAxis A) :
      SeparablePair (loop e a b l) A :=
    ((hv 0 continuous_const).separablePair ha hc hA).union
      ((hv l hl).separablePair hb hc hA) ha hc
  exact (hv' _ ha (hv 0 continuous_const)).symm.union
    (hv' _ hb (hv l hl)).symm ha (ha.union hb)

theorem loop_parameter (he : IsOpenEmbedding e) {p : Space}
    (hp : e p ∈ loop e a b l) : p.1 ∈ Icc a b := by
  rcases hp with ⟨s, hs, h⟩ | ⟨s, hs, h⟩ <;> rw [← he.injective h] <;> exact hs

theorem loop_offEnds (T : Tent f e O a b l) (he : IsOpenEmbedding e)
    (hC : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O) :
    loop e a b l ⊆ offEnds e O := by
  have hi : Icc a b ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc T.left.le T.right.le
  intro x hx
  constructor
  · rcases hx with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩
    · exact hC s (hi hs)
    exact T.inside s (hi hs)
  rintro (rfl | h)
  · exact T.left.not_ge (loop_parameter he hx).1
  rw [mem_singleton_iff] at h
  subst x
  exact T.right.not_ge (loop_parameter he hx).2

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
