/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Cutoff
import Mathlib.Tactic

/-!
# Homeomorphisms that exchange sufficiently close tracks

Exchanging initial segments does not change the stopping time, so even
the exchange with a variable cutoff is an involution. The first output
stays uniformly close to the first input on the prescribed tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TrackSpace

namespace Test

variable {F : Type} [MetricSpace F] [Zero F] (a : Test F)

/-- Exchange the initial segments up to the stopping time. -/
def flip (p : Track F × Track F) : Track F × Track F :=
  (splice p.1 p.2 (a.cutoff p), splice p.2 p.1 (a.cutoff p))

theorem cutoff_flip (p : Track F × Track F) : a.cutoff (a.flip p) = a.cutoff p := by
  apply a.cutoff_eq
  have he (f : F) (t : I) : gap (a.flip p) (a.cutoff p) f t = gap p (a.cutoff p) f t := by
    simp only [gap, flip, splice_low _ _ (min_le_left (a.cutoff p) t), abs_sub_comm]
  simpa only [Stops, Good, Strict, he] using a.cutoff_stops p

theorem continuous_flip : Continuous a.flip :=
  (continuous_splice continuous_fst continuous_snd a.continuous_cutoff).prodMk
    (continuous_splice continuous_snd continuous_fst a.continuous_cutoff)

theorem flip_twice (p : Track F × Track F) : a.flip (a.flip p) = p := by
  rw [flip, cutoff_flip]
  exact Prod.ext (splice_twice p.1 p.2 _) (splice_twice p.2 p.1 _)

theorem flip_bound (p : Track F × Track F) {f : F} (hf : f ∈ a.sample) (t : I) :
    dist ((a.flip p).1.val f t) (p.1.val f t) ≤ 2 * a.tol := by
  have he := (a.cutoff_stops p).1 f hf t
  rw [gap, min_comm] at he
  refine le_trans ?_ (he.trans (mul_le_mul_of_nonneg_right
    (sub_le_self _ (a.cutoff p).property.1) a.pos.le))
  rw [Real.dist_eq, flip]
  dsimp only
  rw [splice_val, abs_sub_comm]
  exact le_of_eq (congrArg abs (by ring))

theorem flip_full (p : Track F × Track F)
    (h : ∀ f ∈ a.sample, ∀ t, |p.1.val f t - p.2.val f t| ≤ a.tol) :
    a.flip p = (p.2, p.1) := by
  have he : a.cutoff p = 1 := by
    refine a.cutoff_eq ⟨fun f hf t ↦ ?_, Or.inl rfl⟩
    simpa [gap, show (2 : ℝ) - 1 = 1 by norm_num] using h f hf (min 1 t)
  exact Prod.ext (by simp [flip, he, splice_one]) (by simp [flip, he, splice_one])

end Test

end TopologyByExample.OpenProblems.Resolved.TrackSpace
