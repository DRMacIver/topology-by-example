/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Parameters
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Passing from approximate to exact compatibility

A finite string of interval coordinates, compatible up to level `N`, yields a
point of the star limit by prescribing its `N`th coordinate. The accumulated
error at each earlier level is bounded by a geometric tail independent of
`N`. Compactness gives simultaneous bounds at every level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open SequentialInverseLimit unitInterval

/-- The sum of the errors from level `n` onwards. -/
def allowance (n : ℕ) : ℝ := 2 * (1 / 2 : ℝ) ^ n

theorem allowance_pos (n : ℕ) : 0 < allowance n := by unfold allowance; positivity

theorem allowance_succ (n : ℕ) : allowance (n + 1) + 2 * tolerance n = allowance n := by
  unfold allowance tolerance blocks
  rw [pow_succ, div_pow, one_pow]
  push_cast
  ring

namespace Approximation

variable (P : Approximation)

/-- Simultaneous estimates through a finite stage. -/
def through (N : ℕ) (y : ℕ → I) (x : Space) : Prop :=
  ∀ n ≤ N, ∀ k ≤ n, dist (stage k x) (down k n (P.path n (y n))) ≤ allowance n

/-- Estimates on every finite segment. -/
def Related (y : ℕ → I) (x : Space) : Prop := ∀ N, P.through N y x

theorem finite_estimate {N : ℕ} {y : ℕ → I} {x : Space}
    (h : y ∈ compatibleThrough (X := fun _ ↦ I) P.bond N)
    (he : stage N x = P.path N (y N)) : P.through N y x := by
  intro n hn
  induction hn using Nat.decreasingInduction with
  | self =>
    intro k hk
    rw [← he, down_stage hk, dist_self]
    exact (allowance_pos _).le
  | of_succ j hj ih =>
    intro k hk
    rw [← allowance_succ]
    refine (dist_triangle _ (down k (j + 1) (P.path (j + 1) (y (j + 1)))) _).trans
      (add_le_add (ih k (by omega)) ?_)
    have h' := P.error j k hk (y (j + 1))
    rwa [h j hj] at h'

theorem closed_through (N : ℕ) :
    IsClosed {z : (ℕ → I) × Space | P.through N z.1 z.2} := by
  simp only [through, ofPred_forall]
  refine isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ ?_
  exact isClosed_le (((stage k).continuous.comp continuous_snd).dist
    ((continuous_down k n).comp ((P.path n).continuous.comp
      ((continuous_apply n).comp continuous_fst)))) continuous_const

/-- If compatible finite pairs are possible with an extra closed constraint,
that constraint is attained by a pair of full threads satisfying all estimates. -/
theorem compact_extension {S : Set ((ℕ → I) × Space)} (hS : IsClosed S)
    (h : ∀ N, ∃ y x, (y, x) ∈ S ∧ y ∈ compatibleThrough (X := fun _ ↦ I) P.bond N ∧
      stage N x = P.path N (y N)) :
    ∃ y x, (y, x) ∈ S ∧ y ∈ carrier (X := fun _ ↦ I) P.bond ∧ P.Related y x := by
  let A (N : ℕ) := S ∩ (Prod.fst ⁻¹' compatibleThrough (X := fun _ ↦ I) P.bond N) ∩
    {z | P.through N z.1 z.2}
  have hc (N : ℕ) : IsClosed (A N) :=
    (hS.inter ((isClosed_prefix (X := fun _ ↦ I) P.bond N).preimage continuous_fst)).inter
      (P.closed_through N)
  have hm : Antitone A := by
    intro n m hnm z hz
    exact ⟨⟨hz.1.1, antitone_prefix (X := fun _ ↦ I) P.bond hnm hz.1.2⟩,
      fun i hi ↦ hz.2 _ (hi.trans hnm)⟩
  have hn (N : ℕ) : (A N).Nonempty := by
    obtain ⟨y, x, hy, hc', he⟩ := h N
    exact ⟨(y, x), ⟨hy, hc'⟩, P.finite_estimate hc' he⟩
  obtain ⟨⟨y, x⟩, he⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    A hm.directed_ge hn (fun n ↦ (hc n).isCompact) hc
  exact ⟨y, x, (mem_iInter.mp he 0).1.1,
    fun n ↦ (mem_iInter.mp he (n + 1)).1.2 n (Nat.lt_succ_self n),
    fun n ↦ (mem_iInter.mp he n).2⟩

theorem unique {y : ℕ → I} {x z : Space} (hx : P.Related y x) (hz : P.Related y z) : x = z := by
  apply Subtype.ext
  funext k
  change stage k x = stage k z
  by_contra h
  have hd := dist_pos.mpr h
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < dist (stage k x) (stage k z) / 4 by
    positivity) (show (1 / 2 : ℝ) < 1 by norm_num)
  let m := max n k
  have hm : k ≤ m := le_max_right _ _
  have hle : (1 / 2 : ℝ) ^ m ≤ (1 / 2 : ℝ) ^ n :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (le_max_left _ _)
  have he := (dist_triangle_right (stage k x) (stage k z) (down k m (P.path m (y m)))).trans
    (add_le_add (hx m m le_rfl k hm) (hz m m le_rfl k hm))
  unfold allowance at he
  linarith

end Approximation

end TopologyByExample.Hoehn
