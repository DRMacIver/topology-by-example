/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Terminal.Drive
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Freeing the loop between the graph and the axis

Accelerate along the original interval, then separate the loop
from its image without changing the new forward values on the
axis. This step leaves all fixed points and their germs intact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open Crossing

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X} {Q : Isotopy X}
  {O : Set X} {a b c v : ℝ} {l : ℝ → ℝ}

theorem post (T : Tent f e O a b l) (hq : ∀ x ∈ source e, Q.map 1 (f x) = f x) :
    Tent (f.trans (Q.map 1)) e O a b l := by
  refine ⟨T.left, T.lt, T.right, T.cont, T.zero, T.pos, T.inside,
    fun s hs ↦ ?_, T.span⟩
  rw [Homeomorph.trans_apply, hq _ ⟨s, hs, rfl⟩]
  exact T.image s hs

theorem Fast.post (h : Fast f e c b) (hc : 0 ≤ c)
    (hq : ∀ x ∈ source e, Q.map 1 (f x) = f x) :
    Fast (f.trans (Q.map 1)) e c b := by
  intro s hs
  rw [Homeomorph.trans_apply, hq _ ⟨s, ⟨hc.trans hs.1, hs.2⟩, rfl⟩]
  exact h s hs

/-- Precompose by a forward change of parameter and postcompose away
from the new image. The arc still follows the graph and the loop
between the two positions has a neighbourhood disjoint from its
image. -/
theorem free_loop [LocallyCompactSpace X] (T : Tent f e O a b l) (he : IsOpenEmbedding e)
    (ho : IsOpen O) (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O)
    (hf : ∀ x ∈ O, f x = x → x = e 0 ∨ x = e (1, 0))
    (h₁ : f (e (1, 0)) = e (1, 0)) (hc : 0 < c) (hca : c ≤ a) (hb : b < v) (hv : v < 1) :
    ∃ P Q : Isotopy X, Speedup f e O c v P ∧ Supported Q (offEnds e O) ∧
      (∀ x, Q.map 1 (f (P.map 1 x)) = x ↔ f x = x) ∧
      let g := ((P.map 1).trans f).trans (Q.map 1)
      Tent g e O a b l ∧ Fast g e c b ∧
        ∃ U, IsOpen U ∧ loop e a b l ⊆ U ∧ U ⊆ offEnds e O ∧ Disjoint (g '' U) U := by
  obtain ⟨P, hP⟩ := T.speedup he ho ha hc (hca.trans_lt (T.lt.trans hb)) hv
  let g := (P.map 1).trans f
  have hfree (x : X) (hx : x ∈ offEnds e O) (h : g x = x) : False :=
    hx.2 (hf x hx.1 ((hP.fixed x).mp h))
  have hfast := hP.fast T h₁ hc hb
  obtain ⟨Q, hQ, hq, hfix, hU⟩ := free_guide (open_offEnds e ho) hfree
    (compact_source he) (compact_loop he T.cont) (T.loop_offEnds he ha)
    (separable_loop he T.cont T.lt.le) (hfast.no_return he hca)
  exact ⟨P, Q, hP, hQ, fun x ↦ (hfix x).trans (hP.fixed x),
    (hP.image T h₁).post hq, hfast.post hc.le hq, hU⟩

assert_standard_axioms free_loop

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
