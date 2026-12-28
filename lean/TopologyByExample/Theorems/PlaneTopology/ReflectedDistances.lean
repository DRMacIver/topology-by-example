/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedTurning
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith

/-!
# Bounded turning at the end of a real trace

A continuum joining two conjugate points has to meet the
real axis. If the real trace has a right endpoint, this gives a
slope bound for conjugate pairs to its right.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Complex
open scoped ComplexConjugate

namespace TopologyByExample

variable {S : Set ℂ} {b : ℝ}

/-- If the real trace stops at or before $b$, any connected subset
joining a conjugate pair has diameter at least the horizontal
distance of the pair to the line through $b$. -/
theorem IsBoundedTurning.exists_conj_bound (h : IsBoundedTurning S)
    (hr : ∀ x : ℝ, (x : ℂ) ∈ S → x ≤ b) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ z ∈ S, conj z ∈ S → z.re - b ≤ D * |z.im| := by
  obtain ⟨C, hc, h⟩ := h
  refine ⟨C * 2, by linarith, ?_⟩
  intro z hz hz'
  obtain ⟨T, ht, hp, hu, hv, hd⟩ := h z hz _ hz'
  have he : ∃ w ∈ T, w.im = 0 := by
    rcases le_total 0 z.im with hi | hi
    · exact hp.isPreconnected.intermediate_value hv hu continuous_im.continuousOn
        ⟨by rw [conj_im]; exact neg_nonpos.mpr hi, hi⟩
    · exact hp.isPreconnected.intermediate_value hu hv continuous_im.continuousOn
        ⟨hi, by rw [conj_im]; exact neg_nonneg.mpr hi⟩
  obtain ⟨w, hw, he⟩ := he
  have he' : (w.re : ℂ) = w := Complex.ext rfl he.symm
  have hm := hr w.re (he'.symm ▸ ht hw)
  have hzw := hd z hu w hw
  rw [dist_conj_self, dist_eq_norm] at hzw
  have hle := (re_le_norm (z - w)).trans hzw
  rw [sub_re] at hle
  linarith

/-- An outward cusp of conjugate pairs obstructs bounded turning,
even if there are other points of the set on both sides of the cusp. -/
theorem not_isBoundedTurning_of_conj_pairs (hr : ∀ x : ℝ, (x : ℂ) ∈ S → x ≤ b)
    (h : ∀ D : ℝ, 1 ≤ D → ∃ z ∈ S, conj z ∈ S ∧ D * |z.im| < z.re - b) :
    ¬IsBoundedTurning S := by
  intro ht
  obtain ⟨D, hd, hb⟩ := ht.exists_conj_bound hr
  obtain ⟨z, hz, hz', hl⟩ := h D hd
  exact hl.not_ge (hb _ hz hz')

end TopologyByExample
