/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import Mathlib.Analysis.Normed.Group.InfiniteSum
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import TopologyByExample.Forcing.Capture.Signs.Small.Sums

/-!
# Arithmetic tests for series

Boundedness of all finite sums of absolute values characterizes
summability. The comparison with the sum itself is then given by an
eventual comparison, with a margin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

open Filter Topology

/-- Arithmetic closure with real-valued functions. -/
syntax "sform" (" [" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| sform) => `(tactic| sform [])
| `(tactic| sform [$hs,*]) => do
  let alts ← hs.getElems.mapM fun p ↦ `(tactic| first
    | with_reducible refine Scalar.comp $p ?_
    | with_reducible refine Scalar.comp₂ $p ?_ ?_)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| (
    aform [$hs,*, Arith.subset, Arith.fraction_lt, Scalar.cut, Scalar.upper, Scalar.lt,
      Scalar.le, Scalar.eq, Scalar.of_fraction, Scalar.zero, Scalar.of_nat,
      Scalar.abs, Scalar.neg, Scalar.add, Scalar.sub, Fn.difference, Fn.erase, Fn.inter]
    all_goals try (first | ($user:tactic)); aform [$hs,*]))

theorem summable_iff {ι : Type*} {g : ι → ℝ} :
    Summable g ↔ ∃ n : ℕ, ∀ s : Finset ι, ∑ i ∈ s, |g i| ≤ (n : ℝ) := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := exists_nat_gt (∑' i, |g i|)
    exact ⟨n, fun s ↦ (h.abs.sum_le_tsum s (fun _ _ ↦ abs_nonneg _)).trans hn.le⟩
  rintro ⟨n, hn⟩
  exact (summable_of_sum_le (fun _ ↦ abs_nonneg _) hn).of_abs

theorem fraction_tsum {ι : Type*} {g : ι → ℝ} {q : Fraction} :
    fraction q < ∑' i, g i ↔
      (Summable g ∧ ∃ r, fraction q < fraction r ∧ ∃ s : Finset ι, ∀ u : Finset ι, s ⊆ u →
        fraction r < ∑ i ∈ u, g i) ∨ (¬ Summable g ∧ fraction q < 0) := by
  classical
  by_cases h : Summable g
  · simp only [h, not_true_eq_false, true_and, false_and, or_false]
    have ht : Tendsto (fun s : Finset ι ↦ ∑ i ∈ s, g i) atTop (𝓝 (∑' i, g i)) := h.hasSum
    constructor
    · intro he
      obtain ⟨r, hr, hr'⟩ := between.mp he
      exact ⟨_, hr, eventually_atTop.mp (ht.eventually (lt_mem_nhds hr'))⟩
    rintro ⟨r, hr, s, hs⟩
    exact hr.trans_le (ge_of_tendsto ht (eventually_atTop.mpr ⟨s, fun _ h ↦ (hs _ h).le⟩))
  simp [h, tsum_eq_zero_of_not_summable h]

variable [Numerical m] {g : ZFSet.{u} → Oracle.{u} → α → β → ℝ}

theorem Scalar.summable
    (hg : m.Scalar fun t f (p : α × β) ↦ g t f p.1 p.2) :
    m.Arith fun t f a ↦ Summable (g t f a) := by
  simp_rw [summable_iff]
  apply Arith.ex
  apply Arith.all
  apply Scalar.le
  · apply Scalar.sum
    · aform
    apply Scalar.abs
    exact Scalar.comp₂ hg Simple.id.fst.fst.fst.fn Simple.id.snd.fn
  exact Scalar.of_nat Simple.id.fst.snd.fn

theorem Scalar.tsum
    (hg : m.Scalar fun t f (p : α × β) ↦ g t f p.1 p.2) :
    m.Scalar fun t f a ↦ ∑' i, g t f a i := by
  have hs := hg.summable
  unfold Scalar
  simp_rw [fraction_tsum]
  have h : m.Scalar fun t f (p : α × Finset β) ↦ ∑ i ∈ p.2, g t f p.1 i := by
    apply Scalar.sum Simple.id.snd.fn
    exact Scalar.comp₂ hg Simple.id.fst.fst.fn Simple.id.snd.fn
  sform [hs]
  exact h.comp (Simple.id.fst.fst.fst.fst.fn.pair Simple.id.snd.fn)

end Language

end TopologyByExample.Forcing.CaptureSmall
