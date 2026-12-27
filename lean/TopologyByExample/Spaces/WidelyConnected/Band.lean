/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WidelyConnected.Graphs

/-!
# A jump cannot separate a vertical band

Suppose two closed sets cover a product neighbourhood and all their common points there
belong to one pair of endpoint graphs. At a jump, both the lower and upper portions can
be bridged from neighbouring fibres. The midpoint lies in neither endpoint graph and
lets us join the two arguments. Density of the jumps completes the local proof.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.PolishBiconnectedVL

namespace TopologyByExample.LiphamSuspension

/-- A region where the common part of a closed cover lies in one deleted graph. -/
structure Band (A B : Set K) (U : Set Cantor) (V : Set ℝ) (j : ℕ) : Prop where
  left : IsClosed A
  right : IsClosed B
  cover : ∀ p, p ∈ A ∨ p ∈ B
  base : IsOpen U
  interval : OrdConnected V
  ends : ∀ x ∈ U, ∀ t ∈ V, atHeight x t ∈ A → atHeight x t ∈ B →
    t = jumpL j x ∨ t = jumpU j x

namespace Band

variable {A B : Set K} {U : Set Cantor} {V : Set ℝ} {j : ℕ} {x : Cantor} {r s : ℝ}

theorem symm (h : Band A B U V j) : Band B A U V j where
  left := h.right
  right := h.left
  cover p := (h.cover p).symm
  base := h.base
  interval := h.interval
  ends z hz t ht hb ha := h.ends z hz t ht ha hb

/-- With distinct colours at two heights, the intervening interval must meet the graph. -/
theorem crossing (h : Band A B U V j) (hx : x ∈ U) (hr : r ∈ V) (hs : s ∈ V)
    (hrs : r ≤ s) (ha : atHeight x r ∉ A) (hb : atHeight x s ∉ B) :
    ∃ t ∈ Icc r s, t = jumpL j x ∨ t = jumpU j x := by
  have hc := continuous_atHeight_right x
  obtain ⟨t, ht, htA, htB⟩ := isPreconnected_closed_iff.mp (isPreconnected_Icc (a := r) (b := s))
    (atHeight x ⁻¹' A) (atHeight x ⁻¹' B) (h.left.preimage hc) (h.right.preimage hc)
    (fun y _ ↦ h.cover _) ⟨s, right_mem_Icc.mpr hrs, (h.cover _).resolve_right hb⟩
    ⟨r, left_mem_Icc.mpr hrs, (h.cover _).resolve_left ha⟩
  exact ⟨t, ht, h.ends _ hx t (h.interval.out hr hs ht) htA htB⟩

/-- Both strict exclusions persist on an open set of nearby fibres. -/
theorem neighbours (h : Band A B U V j) (hx : x ∈ U)
    (ha : atHeight x r ∉ A) (hb : atHeight x s ∉ B) :
    ∃ W : Set Cantor, IsOpen W ∧ x ∈ W ∧
      ∀ y ∈ W, y ∈ U ∧ atHeight y r ∉ A ∧ atHeight y s ∉ B := by
  exact ⟨U ∩ ((fun y ↦ atHeight y r) ⁻¹' Aᶜ ∩ (fun y ↦ atHeight y s) ⁻¹' Bᶜ),
    h.base.inter ((h.left.isOpen_compl.preimage (continuous_atHeight_left r)).inter
      (h.right.isOpen_compl.preimage (continuous_atHeight_left s))),
    ⟨hx, ha, hb⟩, fun _ hy ↦ hy⟩

/-- The interval would have to include the entire jump, by considering fibres on its
left and on its right. -/
theorem straddle (h : Band A B U V j) {k : ℕ} (hx : bPt j k ∈ U)
    (hr : r ∈ V) (hs : s ∈ V) (hrs : r ≤ s)
    (ha : atHeight (bPt j k) r ∉ A) (hb : atHeight (bPt j k) s ∉ B) :
    r ≤ jumpL j (bPt j k) ∧ jumpU j (bPt j k) ≤ s := by
  obtain ⟨W, ho, hw, hW⟩ := h.neighbours hx ha hb
  constructor
  · obtain ⟨l, hl, hl'⟩ := exists_bPt_lt_in_open j (twoSided_bPt j k).1 ho hw
    obtain ⟨hu, h1, h2⟩ := hW _ hl
    obtain ⟨t, ht, ht'⟩ := h.crossing hu hr hs hrs h1 h2
    have hj := jumpU_le_jumpL_of_lt j hl'
    rcases ht' with he | he <;> linarith [ht.1, jumpL_le_jumpU j (bPt j l)]
  · obtain ⟨l, hl, hl'⟩ := exists_bPt_gt_in_open j (twoSided_bPt j k).2 ho hw
    obtain ⟨hu, h1, h2⟩ := hW _ hl
    obtain ⟨t, ht, ht'⟩ := h.crossing hu hr hs hrs h1 h2
    have hj := jumpU_le_jumpL_of_lt j hl'
    rcases ht' with he | he <;> linarith [ht.2, jumpL_le_jumpU j (bPt j l)]

/-- The midpoint of the jump rules out opposite colours. -/
theorem at_jump (h : Band A B U V j) {k : ℕ} (hx : bPt j k ∈ U)
    (hr : r ∈ V) (hs : s ∈ V) (hrs : r ≤ s)
    (ha : atHeight (bPt j k) r ∉ A) (hb : atHeight (bPt j k) s ∉ B) : False := by
  have h₁ := jumpL_lt_jumpMid j k
  have h₂ := jumpMid_lt_jumpU j k
  obtain ⟨hl, hu⟩ := h.straddle hx hr hs hrs ha hb
  have hm₁ := hl.trans h₁.le
  have hm₂ := h₂.le.trans hu
  have hm := h.interval.out hr hs (show jumpMid j k ∈ Icc r s from ⟨hm₁, hm₂⟩)
  have ha' : atHeight (bPt j k) (jumpMid j k) ∈ A := by
    by_contra hn
    exact h₁.not_ge (h.straddle hx hm hs hm₂ hn hb).1
  have hb' : atHeight (bPt j k) (jumpMid j k) ∈ B := by
    by_contra hn
    exact h₂.not_ge (h.straddle hx hr hm hm₁ ha hn).2
  exact (h.ends _ hx _ hm ha' hb').elim h₁.ne' h₂.ne

/-- All the points on a single vertical line outside the common part have the same
colour. -/
theorem vertical (h : Band A B U V j) (hx : x ∈ U) (hr : r ∈ V) (hs : s ∈ V)
    (ha : atHeight x r ∉ A) (hb : atHeight x s ∉ B) : False := by
  obtain ⟨W, ho, hw, hW⟩ := h.neighbours hx ha hb
  obtain ⟨_, hw', k, rfl⟩ := (dense_BSet j).inter_open_nonempty W ho ⟨x, hw⟩
  obtain ⟨hu, h1, h2⟩ := hW _ hw'
  rcases le_total r s with h' | h'
  · exact h.at_jump hu hr hs h' h1 h2
  · exact h.symm.at_jump hu hs hr h' h2 h1

end Band

end TopologyByExample.LiphamSuspension
