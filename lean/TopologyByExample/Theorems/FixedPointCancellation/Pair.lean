/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-!
# An opposite pair with clear open segment

In a finite nonempty collection of charges of magnitude one
with sum zero, take a pair of opposite signs at minimum distance.
A further charge on the open segment would yield a closer pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {x y z : E} {S : Set E} {q : E → ℚ}

theorem segment_shorter (h : z ∈ openSegment ℝ x y) (hne : x ≠ y) :
    dist x z < dist x y ∧ dist z y < dist x y := by
  obtain ⟨a, b, ha, hb, hab, rfl⟩ := h
  have h₁ : x - (a • x + b • y) = b • (x - y) := by
    rw [show a = 1 - b by linarith]
    module
  have h₂ : a • x + b • y - y = a • (x - y) := by
    rw [show b = 1 - a by linarith]
    module
  simp only [dist_eq_norm, h₁, h₂, norm_smul, Real.norm_of_nonneg ha.le,
    Real.norm_of_nonneg hb.le]
  have hd : 0 < ‖x - y‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hne)
  exact ⟨mul_lt_of_lt_one_left hd (by linarith), mul_lt_of_lt_one_left hd (by linarith)⟩

theorem signed_pair (hf : S.Finite) (hs : S.Nonempty)
    (hq : ∀ z ∈ S, q z = -1 ∨ q z = 1) (hz : ∑ z ∈ hf.toFinset, q z = 0) :
    ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ Disjoint (openSegment ℝ x y) S ∧ q x = -1 ∧ q y = 1 := by
  have hn : hf.toFinset.Nonempty := by
    obtain ⟨u, hu⟩ := hs
    exact ⟨u, hf.mem_toFinset.mpr hu⟩
  have neg : ∃ x ∈ S, q x = -1 := by
    by_contra! h
    have he : ∀ x ∈ hf.toFinset, q x = 1 := fun x hx ↦
      (hq x (hf.mem_toFinset.mp hx)).resolve_left (h x (hf.mem_toFinset.mp hx))
    rw [Finset.sum_congr rfl he, Finset.sum_const, nsmul_eq_mul, mul_one] at hz
    exact (Nat.cast_ne_zero.mpr (Finset.card_pos.mpr hn).ne') hz
  have pos : ∃ x ∈ S, q x = 1 := by
    by_contra! h
    have he : ∀ x ∈ hf.toFinset, q x = -1 := fun x hx ↦
      (hq x (hf.mem_toFinset.mp hx)).resolve_right (h x (hf.mem_toFinset.mp hx))
    rw [Finset.sum_congr rfl he, Finset.sum_const, nsmul_eq_mul, mul_neg_one, neg_eq_zero] at hz
    exact (Nat.cast_ne_zero.mpr (Finset.card_pos.mpr hn).ne') hz
  let W := {p ∈ S ×ˢ S | q p.1 = -1 ∧ q p.2 = 1}
  have hw : W.Finite := (hf.prod hf).sep _
  have hw' : W.Nonempty := by
    obtain ⟨x, hx, e⟩ := neg
    obtain ⟨y, hy, e'⟩ := pos
    exact ⟨(x, y), ⟨hx, hy⟩, e, e'⟩
  obtain ⟨⟨x, y⟩, ⟨⟨hx, hy⟩, he, he'⟩, hm⟩ := exists_min_image W
    (fun p ↦ dist p.1 p.2) hw hw'
  have hne : x ≠ y := by
    change q x = -1 at he
    change q y = 1 at he'
    rintro rfl
    linarith
  refine ⟨x, hx, y, hy, hne, disjoint_left.mpr fun z hu hv ↦ ?_, he, he'⟩
  obtain ⟨h₁, h₂⟩ := segment_shorter hu hne
  rcases hq z hv with h | h
  · exact h₂.not_ge (hm (z, y) ⟨⟨hv, hy⟩, h, he'⟩)
  · exact h₁.not_ge (hm (x, z) ⟨⟨hx, hv⟩, he, h⟩)

end TopologyByExample.FixedPointIndex.Cancellation
