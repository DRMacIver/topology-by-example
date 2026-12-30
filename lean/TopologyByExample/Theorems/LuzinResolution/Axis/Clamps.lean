/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Basics
import Mathlib.Tactic.Linarith

/-!
# Clamping to a subinterval

Every midpoint axis admits these self-maps by pasting on
the three closed pieces. We give a two-point criterion forcing
a map to have this form.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

variable {E : Set ℝ}

/-- Retain positions between a and b, collapse the tails to a and b. -/
noncomputable def clip (a b p : Points E) : Points E :=
  if pos p ≤ pos a then a else if pos b ≤ pos p then b else p

/-- The two break points can even be exceptional sites. -/
theorem continuous_clip (a b : Points E) (hab : pos a ≤ pos b) :
    Continuous (clip a b) := by
  refine Continuous.if_le continuous_const (Continuous.if_le continuous_const continuous_id
    continuous_const (continuous_pos _) (fun _ he ↦ injective_pos E he))
    (continuous_pos _) continuous_const ?_
  intro p he
  change pos p = pos a at he
  split_ifs with h
  · exact injective_pos E (le_antisymm hab (h.trans_eq he))
  exact injective_pos E he.symm

/-- Clamping is a retraction. -/
theorem clip_idempotent (a b : Points E) (hab : pos a ≤ pos b) (p : Points E) :
    clip a b (clip a b p) = clip a b p := by
  have ha : clip a b a = a := ite_eq_left le_rfl
  have hb : clip a b b = b := by
    by_cases he : pos b ≤ pos a
    · rw [show b = a from injective_pos E (le_antisymm he hab)]
      exact ite_eq_left le_rfl
    simp [clip, he]
  by_cases hp : pos p ≤ pos a
  · rw [show clip a b p = a from ite_eq_left hp, ha]
  by_cases hp' : pos b ≤ pos p
  · rw [show clip a b p = b by simp [clip, hp, hp'], hb]
  have h : clip a b p = p := by simp [clip, hp, hp']
  rw [h, h]

/-- If every pair with distinct images spans both images, the
map clamps to the interval between the images of the endpoints. -/
theorem clip_of_between (f : Points E → Points E)
    (h : ∀ p q, f p ≠ f q → uIcc (pos (f p)) (pos (f q)) ⊆ uIcc (pos p) (pos q)) :
    ∃ a b : Points E, pos a ≤ pos b ∧ f = clip a b := by
  let l := atPos E (-1) (by simp)
  let r := atPos E 1 (by simp)
  let a := f l
  let b := f r
  have left (p) : pos (f p) = pos a ∨ pos a ≤ pos p ∧ pos (f p) ≤ pos p := by
    by_cases he : f p = a
    · exact .inl (congrArg pos he)
    have hs := h l p (Ne.symm he)
    rw [uIcc_of_le (show pos l ≤ pos p from (position p.property).1)] at hs
    exact .inr ⟨(hs left_mem_uIcc).2, (hs right_mem_uIcc).2⟩
  have right (p) : pos (f p) = pos b ∨ pos p ≤ pos b ∧ pos p ≤ pos (f p) := by
    by_cases he : f p = b
    · exact .inl (congrArg pos he)
    have hs := h p r he
    rw [uIcc_of_le (show pos p ≤ pos r from (position p.property).2)] at hs
    exact .inr ⟨(hs right_mem_uIcc).1, (hs left_mem_uIcc).1⟩
  have hab : pos a ≤ pos b := by
    by_contra! hlt
    obtain ⟨x, hx, hx'⟩ := exists_between hlt
    let p := atPos E x (abs_le.mpr ⟨(position b.property).1.trans hx.le,
      hx'.le.trans (position a.property).2⟩)
    have hl := (left p).resolve_right fun hl ↦ hx'.not_ge hl.1
    have hr := (right p).resolve_right fun hr ↦ hx.not_ge hr.1
    exact hlt.ne (hr.symm.trans hl)
  refine ⟨a, b, hab, funext fun p ↦ injective_pos E ?_⟩
  unfold clip
  split_ifs <;> rcases left p with h₁ | h₁ <;> rcases right p with h₂ | h₂ <;> linarith

end Axis

end TopologyByExample.LuzinResolution
