/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Peaks
import Mathlib.Order.ConditionallyCompleteLattice.Basic
import Mathlib.Data.Finset.Max

/-!
# Depth on both sides within an excursion

At a point below the current running maximum, measure the depth
reached on both sides before the next visit to that maximum. When
this depth changes between neighbors, the larger depth is reached at
the corresponding neighbor itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

variable {p : ℕ → ℤ} {l r i j : ℕ} {d : ℤ}

/-- One may go down to `-d` on both sides of `i` without reaching the
current peak. Zero is always allowed. -/
def spans (p : ℕ → ℤ) (i : ℕ) (d : ℤ) : Prop :=
  d = 0 ∨ ∃ a b, a ≤ i ∧ i ≤ b ∧ p a ≤ -d ∧ p b ≤ -d ∧
    ∀ k, a ≤ k → k ≤ b → p k < peak p i

/-- Maximum depth spanned within this excursion. -/
def spanDepth (p : ℕ → ℤ) (i : ℕ) := sSup {d | spans p i d}

theorem Band.span_le (h : Band p l r) (hs : spans p i d) : d ≤ depth p (peak p i) := by
  rcases hs with rfl | ⟨a, _, ha, _, he, _⟩
  · exact h.depth_nonneg (h.peak_nonneg i)
  have := h.le_depth (h.peak_mono ha)
  omega

theorem Band.span_bdd (h : Band p l r) (i : ℕ) : BddAbove {d | spans p i d} :=
  ⟨_, fun _ hd ↦ h.span_le hd⟩

theorem Band.span_spec (h : Band p l r) (i : ℕ) : spans p i (spanDepth p i) :=
  Int.csSup_mem (s := {d | spans p i d}) ⟨0, Or.inl rfl⟩ (h.span_bdd i)

theorem Band.span_max (h : Band p l r) (hs : spans p i d) : d ≤ spanDepth p i :=
  le_csSup (h.span_bdd i) hs

theorem Band.span_nonneg (h : Band p l r) (i : ℕ) : 0 ≤ spanDepth p i :=
  h.span_max (Or.inl rfl)

theorem Band.span_bounds (h : Band p l r) (i : ℕ) :
    -p i ≤ spanDepth p i ∧ spanDepth p i ≤ depth p (peak p i) := by
  refine ⟨?_, h.span_le (h.span_spec i)⟩
  rcases le_or_gt 0 (p i) with hp | hp
  · have := h.span_nonneg i; omega
  have := h.peak_nonneg i
  exact h.span_max (Or.inr ⟨i, i, le_rfl, le_rfl, by omega, by omega,
    fun k hk hk' ↦ by rw [show k = i by omega]; omega⟩)

theorem Band.span_at_peak (h : Band p l r) (he : p i = peak p i) : spanDepth p i = 0 := by
  rcases h.span_spec i with hs | ⟨a, b, ha, hb, _, _, hh⟩
  · exact hs
  exact False.elim ((hh i ha hb).ne he)

theorem Band.span_step (h : Band p l r) (hij : i ≤ j + 1) (hji : j ≤ i + 1)
    (he : peak p i = peak p j) (hs : spanDepth p i < spanDepth p j) :
    p j = -spanDepth p j ∧ spanDepth p j ≤ spanDepth p i + 1 := by
  have hi := h.span_nonneg i
  obtain ⟨a, b, ha, hb, h₁, h₂, hh⟩ := (h.span_spec j).resolve_left (by omega)
  have hn : ¬(a ≤ i ∧ i ≤ b) := by
    intro hk
    apply hs.not_ge
    exact h.span_max (Or.inr ⟨a, b, hk.1, hk.2, h₁, h₂, by rwa [he]⟩)
  have hv := (h.span_bounds j).1
  have hu := (h.span_bounds i).1
  have := h.close hij hji
  rcases show a = j ∨ b = j by omega with rfl | rfl <;> omega

private theorem last_above (h : Leg p) (hi : p i ≤ -d) (hd : 0 ≤ d) :
    ∃ j ≤ i, p j = -d ∧ ∀ k, j < k → k ≤ i → p k < -d := by
  let s := (Finset.range (i + 1)).filter (fun k ↦ -d ≤ p k)
  have hs : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨by simp, by rw [h.zero]; omega⟩⟩
  let j := s.max' hs
  obtain ⟨hj, hv⟩ := Finset.mem_filter.mp (show j ∈ s from s.max'_mem hs)
  have hj' := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
  have hu (k) (hk : j < k) (hk' : k ≤ i) : p k < -d := by
    by_contra! hn
    exact hk.not_ge (Finset.le_max' s k (Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (by omega), hn⟩))
  refine ⟨j, hj', ?_, hu⟩
  rcases hj'.eq_or_lt with hij | hj'
  · exact le_antisymm (by rwa [hij]) hv
  have hu' : p (j + 1) < -d := hu _ j.lt_succ_self hj'
  have := h.step j
  omega

theorem Band.span_visit (h : Band p l r) (hi : p i ≤ -d) (hd : 0 ≤ d) :
    ∃ j ≤ i, peak p j = peak p i ∧ p j = -d ∧ d ≤ spanDepth p j := by
  obtain ⟨j, hj, he, hh⟩ := last_above h.toLeg hi hd
  have hn := h.peak_nonneg j
  refine ⟨j, hj, le_antisymm (h.peak_mono hj) (h.peak_le ?_), he, ?_⟩
  · intro k hk
    rcases le_or_gt k j with hkj | hkj
    · exact h.le_peak hkj
    have := hh _ hkj hk
    omega
  rcases hd.eq_or_lt with rfl | hd
  · exact h.span_nonneg j
  refine h.span_max (Or.inr ⟨j, i, le_rfl, hj, he.le, hi, fun k hk hk' ↦ ?_⟩)
  rcases hk.eq_or_lt with rfl | hk
  · omega
  have := hh _ hk hk'
  omega

end TopologyByExample.Accessible
