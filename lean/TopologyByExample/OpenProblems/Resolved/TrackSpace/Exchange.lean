/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Tracks
import Mathlib.Tactic

/-!
# Exchanging initial segments

The first path in a pair receives the increments of the second until
a prescribed time, then resumes its own increments. The reciprocal
exchange gives a continuous family of involutions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TrackSpace

variable {F : Type} [MetricSpace F] [Zero F]

/-- Take the increments of q up to u, then the increments of p. -/
def splice (p q : Track F) (u : I) : Track F := by
  let a (f : F) (t : I) := p.val f t - p.val f (min t u) + q.val f (min t u)
  have low (f : F) {t : I} (ht : t ≤ u) : a f t = q.val f t := by
    unfold a
    rw [min_eq_left ht, sub_self, zero_add]
  have high (f : F) {t : I} (ht : u ≤ t) :
      a f t = p.val f t - p.val f u + q.val f u := by
    unfold a
    rw [min_eq_right ht]
  refine ⟨a, fun f ↦ (low f bot_le).trans (q.property.1 f), ?_, ?_⟩
  · intro t
    unfold a
    simp only [p.property.2.1, q.property.2.1, sub_zero, add_zero]
  intro f g s t hst
  rcases le_total t u with h | h
  · simp only [low _ h, low _ (hst.trans h)]
    exact q.property.2.2 f g s t hst
  rw [high f h, high g h]
  rcases le_total u s with hs | hs
  · rw [high f hs, high g hs]
    convert p.property.2.2 f g s t hst using 2; ring
  rw [low f hs, low g hs]
  have he : ((t : ℝ) - s) * dist f g =
      (t - (u : ℝ)) * dist f g + (u - (s : ℝ)) * dist f g := by ring
  rw [he]
  apply le_trans _ (add_le_add (p.property.2.2 f g u t h) (q.property.2.2 f g s u hs))
  convert abs_add_le
    (p.val f t - p.val f u - (p.val g t - p.val g u))
    (q.val f u - q.val f s - (q.val g u - q.val g s)) using 2; ring

theorem splice_val (p q : Track F) (u t : I) (f : F) :
    (splice p q u).val f t = p.val f t - p.val f (min t u) + q.val f (min t u) := rfl

theorem splice_low (p q : Track F) {u t : I} (ht : t ≤ u) (f : F) :
    (splice p q u).val f t = q.val f t := by
  simp [splice_val, min_eq_left ht]

theorem splice_one (p q : Track F) : splice p q 1 = q := by
  exact Subtype.ext (funext fun f ↦ funext fun t ↦ splice_low p q le_top f)

theorem splice_twice (p q : Track F) (u : I) :
    splice (splice p q u) (splice q p u) u = p := by
  apply Subtype.ext
  funext f t
  rw [splice_val, splice_low _ _ (min_le_right t u), splice_low _ _ (min_le_right t u), splice_val]
  ring

theorem continuous_splice {Z : Type} [TopologicalSpace Z] {p q : Z → Track F} {u : Z → I}
    (hp : Continuous p) (hq : Continuous q) (hu : Continuous u) :
    Continuous fun z ↦ splice (p z) (q z) (u z) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun f ↦ continuous_pi fun t ↦ ?_
  exact (((continuous_entry f t).comp hp).sub
    (eval hp continuous_const (continuous_const.min hu))).add
    (eval hq continuous_const (continuous_const.min hu))

end TopologyByExample.OpenProblems.Resolved.TrackSpace
