/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceTopology
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Freely chosen values at level zero

Level zero carries arbitrary row-constant functions. The remaining
points have an open neighbourhood on which the extension vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space Function

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

/-- Prescribe the value in each level-zero cell, using zero elsewhere. -/
def initial (f : X → ℝ) : M.Space → ℝ
  | tip _ | limit _ => 0
  | site u _ => if u.2 = 0 then f u.1 else 0

theorem initial_continuous (f : X → ℝ) : Continuous (M.initial f) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_iff.mpr
    ⟨fun u ↦ ?_, fun x hx ↦ ⟨1, ?_⟩, fun d hd ↦ ⟨1, ?_⟩⟩
  · exact (continuous_const (y := if u.2 = 0 then f u.1 else 0)).isOpen_preimage U ho
  · rintro (y | e | ⟨u, a⟩) hp
    · exact hx
    · exact (limit_row hp).elim
    change (if u.2 = 0 then f u.1 else 0) ∈ U
    rw [ite_eq_right (Nat.ne_of_gt hp.2)]
    exact hx
  rintro (y | e | ⟨u, a⟩) hp
  · exact (tip_ray hp).elim
  · exact hd
  change (if u.2 = 0 then f u.1 else 0) ∈ U
  rw [ite_eq_right (Nat.ne_of_gt hp.2.1)]
  exact hd

theorem not_pseudocompact [Infinite X] : ¬ PseudocompactSpace M.Space := by
  intro hp
  let x := Infinite.natEmbedding X
  let f (y : X) : ℝ := (invFun x y : ℕ)
  obtain ⟨b, hb⟩ := PseudocompactSpace.bddAbove_range ⟨M.initial f, M.initial_continuous f⟩
  obtain ⟨n, hn⟩ := exists_nat_gt b
  obtain ⟨a, _⟩ := M.inhabited default 0
  refine hn.not_ge (hb ?_)
  refine ⟨site (x n, 0) a, ?_⟩
  change (invFun x (x n) : ℕ) = (n : ℝ)
  rw [leftInverse_invFun x.injective n]

end TopologyByExample.SplitSequences.Data
