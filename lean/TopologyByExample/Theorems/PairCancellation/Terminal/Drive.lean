/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Terminal.Loop

/-!
# Sending the middle interval beyond its right endpoint

Precomposition carries the whole segment beneath the graph to
points on the stationary right-hand tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open Crossing

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X} {P Q : Isotopy X}
  {O : Set X} {a b c v : ℝ} {l : ℝ → ℝ}

/-- The part of the source starting at c goes strictly beyond b. -/
def Fast (f : X ≃ₜ X) (e : Space → X) (c b : ℝ) : Prop :=
  ∀ s ∈ Icc c 1, ∃ t > b, f (e (s, 0)) = e (t, 0)

theorem Speedup.image (h : Speedup f e O c v P) (T : Tent f e O a b l)
    (h₁ : f (e (1, 0)) = e (1, 0)) :
    Tent ((P.map 1).trans f) e O a b l := by
  refine ⟨T.left, T.lt, T.right, T.cont, T.zero, T.pos, T.inside,
    fun s hs ↦ ?_, T.span⟩
  obtain ⟨t, ht, hst, hle, _⟩ := h.axis s hs
  rw [Homeomorph.trans_apply, hst]
  rcases ht.2.eq_or_lt with h' | h'
  · subst t
    refine ⟨1, right_mem_Icc.mpr zero_le_one, ?_, fun h ↦ h.2⟩
    rw [h₁, T.zero _ fun ht ↦ T.right.not_ge ht.2.le]
    rfl
  obtain ⟨u, hu, he, hs'⟩ := T.image t ht
  exact ⟨u, hu, he, fun h ↦ hle.trans_lt (hs' ⟨h.1.trans_le hle, h'⟩)⟩

theorem Speedup.fast (h : Speedup f e O c v P) (T : Tent f e O a b l)
    (h₁ : f (e (1, 0)) = e (1, 0)) (hc : 0 < c) (hv : b < v) :
    Fast ((P.map 1).trans f) e c b := by
  intro s hs
  obtain ⟨t, ht, hst, hle, hm⟩ := h.axis s ⟨hc.le.trans hs.1, hs.2⟩
  rw [Homeomorph.trans_apply, hst]
  rcases ht.2.eq_or_lt with h' | h'
  · subst t
    exact ⟨1, T.right, h₁⟩
  obtain ⟨u, _, he, hu⟩ := T.image t ht
  have hbu := hv.trans_le ((hm hs.1).trans (hu ⟨(hc.trans_le hs.1).trans_le hle, h'⟩).le)
  rw [T.zero u (fun h ↦ hbu.not_ge h.2.le)] at he
  exact ⟨u, hbu, he⟩

theorem Fast.no_return (h : Fast f e c b) (he : IsOpenEmbedding e) (hc : c ≤ a)
    (x : X) (hx : x ∈ source e ∩ loop e a b l) : f x ∉ loop e a b l := by
  obtain ⟨⟨s, hs, rfl⟩, hl⟩ := hx
  obtain ⟨t, ht, heq⟩ := h s ⟨hc.trans (loop_parameter he hl).1, hs.2⟩
  rw [heq]
  exact fun h' ↦ ht.not_ge (loop_parameter he h').2

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
