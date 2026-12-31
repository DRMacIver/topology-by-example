/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Prefixes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Passing to finer and longer finite traces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

/-- For each fixed position, the traces eventually run far enough to reach
it. Their radii vanish and the inflation factor approaches one. -/
structure Samples (K : Set ℂ) (f : ℂ → ℂ) (a : ℝ) where
  /-- Limiting initial point. -/
  x : ℂ
  /-- The limiting point belongs to the continuum. -/
  mem : x ∈ K
  /-- The multiplicative factors, indexed by the sample number. -/
  α : ℕ → ℝ
  /-- Each factor exceeds one. -/
  factor : ∀ j, 1 < α j
  /-- The factors approach one. -/
  inflation : Tendsto α atTop (𝓝 1)
  /-- Centres, indexed by sample and position. -/
  X : ℕ → ℕ → ℂ
  /-- Partners, indexed by sample and position. -/
  Y : ℕ → ℕ → ℂ
  /-- Radii, indexed by sample and position. -/
  T : ℕ → ℕ → ℝ
  /-- Convergence at the first position. -/
  initial : Tendsto (fun j ↦ X j 0) atTop (𝓝 x)
  /-- Vanishing radii at each position. -/
  vanishing : ∀ i, Tendsto (fun j ↦ T j i) atTop (𝓝 0)
  /-- Each position eventually occurs. -/
  steps : ∀ i, ∀ᶠ j in atTop, Position K f a (α j) (X j) (Y j) (T j) i

variable {K : Set ℂ} {f : ℂ → ℂ} {a : ℝ}

/-- Choose finite traces of increasing length at decreasing radii, then
pass to a converging subsequence of their initial points. -/
theorem Displacement.samples (D : Displacement K f) : Nonempty (Samples K f D.a) := by
  let R (j : ℕ) : ℝ := 1 / (j + 1 : ℝ)
  let α (j : ℕ) := 1 + R j
  have hr (j) : 0 < R j := by
    unfold R
    positivity
  have hα (j) : 1 < α j := lt_add_of_pos_right _ (hr j)
  have hα' (j) : α j ≤ 2 := by
    have h : R j ≤ 1 := div_le_self zero_le_one (le_add_of_nonneg_left (Nat.cast_nonneg _))
    unfold α
    linarith
  choose X Y T hm h using fun j ↦ D.prefix (hα j) (hα' j) (hr j) j
  obtain ⟨x, hx, u, hu, hl⟩ := D.compact.tendsto_subseq (x := fun j ↦ X j 0) hm
  have ht : Tendsto (R ∘ u) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp hu.tendsto_atTop
  have hb (i) := hu.tendsto_atTop.eventually (eventually_ge_atTop i)
  refine ⟨⟨x, hx, α ∘ u, fun j ↦ hα (u j), ?_, X ∘ u, Y ∘ u, T ∘ u, hl, ?_, ?_⟩⟩
  · simpa only [add_zero, α, Function.comp_def] using
      (tendsto_const_nhds (x := (1 : ℝ))).add ht
  · intro i
    refine squeeze_zero' ((hb i).mono fun j hj ↦ ?_) ((hb i).mono fun j hj ↦ ?_) ht
    · exact ((h (u j) i hj).1.pos.le.trans (h (u j) i hj).1.lower)
    exact (h (u j) i hj).2
  exact fun i ↦ (hb i).mono fun j hj ↦ (h (u j) i hj).1

end TopologyByExample.PlanarLipschitz
