/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Gluing consecutive paths

For a sequence of paths on the real line agreeing at successive
endpoints, use the nth path between n and n+1. Continuity on every
bounded initial interval follows by gluing two closed pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped Nat

namespace TopologyByExample.Banach

/-- Concatenating a sequence of compatible paths gives a single continuous
map of the line, with the first path also used at negative parameters. -/
theorem continuous_consecutive {Z : Type*} [TopologicalSpace Z] {f : ℕ → ℝ → Z}
    (hf : ∀ n, Continuous (f n)) (he : ∀ n, f n 1 = f (n + 1) 0) :
    Continuous (fun t : ℝ ↦ f ⌊t⌋₊ (t - ⌊t⌋₊)) := by
  let g (t : ℝ) := f ⌊t⌋₊ (t - ⌊t⌋₊)
  have h (n : ℕ) : ContinuousOn g (Icc (n : ℝ) (n + 1)) := by
    apply ((hf n).comp (continuous_id.sub (continuous_const (y := (n : ℝ))))).continuousOn.congr
    intro t ht
    change f ⌊t⌋₊ (t - ⌊t⌋₊) = f n (t - n)
    rcases ht.2.eq_or_lt with h' | h'
    · have hn : ⌊t⌋₊ = n + 1 := by rw [h', ← Nat.cast_succ, Nat.floor_natCast]
      rw [hn, h', Nat.cast_succ, sub_self, add_sub_cancel_left, he]
    rw [(Nat.floor_eq_iff ((Nat.cast_nonneg _).trans ht.1)).mpr ⟨ht.1, h'⟩]
  have hg (n : ℕ) : ContinuousOn g (Iic (n : ℝ)) := by
    induction n with
    | zero =>
      rw [Nat.cast_zero]
      apply (hf 0).continuousOn.congr
      intro t ht
      have ht' : ⌊t⌋₊ = 0 := Nat.floor_of_nonpos ht
      simp [g, ht']
    | succ n ih =>
      rw [Nat.cast_succ]
      refine (ih.union_of_isClosed (h n) isClosed_Iic isClosed_Icc).mono ?_
      intro t ht
      exact (le_total t (n : ℝ)).imp_right fun h' ↦ ⟨h', ht⟩
  apply continuous_iff_continuousAt.mpr
  intro t
  obtain ⟨n, hn⟩ := exists_nat_gt t
  exact (hg n).continuousAt (Iic_mem_nhds hn)

end TopologyByExample.Banach
