/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Cuts
import Mathlib.Tactic.Linarith

/-!
# The two sides of a junction

Use one open strip in the second circle for each ordered pair of leaves. Its
left and right halves have disjoint images in the first circle. The midpoint
itself stays in the second circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Circles

variable {D : Type} [Countable D]

/-- The label of the half block approached on this side of a junction. -/
def side (q : D × D) (b : Bool) : D × Bool :=
  if b then (q.2, false) else (q.1, true)

/-- The other end of the junction identifies the cut to use. -/
def other (q : D × D) (b : Bool) : D :=
  if b then q.1 else q.2

/-- On the second side, reverse the strip parameter. -/
def orient (b : Bool) : ℝ ≃ₜ ℝ := if b then Homeomorph.neg ℝ else Homeomorph.refl ℝ

@[simp] theorem orient_zero (b : Bool) : orient b 0 = 0 := by cases b <;> simp [orient]

theorem orient_small (b : Bool) {s : ℝ} (hs : s ∈ Ioo (-1 : ℝ) 0) :
    orient b s ∈ Ioo (-2 : ℝ) 5 := by
  cases b
  · change s ∈ Ioo (-2 : ℝ) 5
    constructor <;> linarith [hs.1, hs.2]
  change -s ∈ Ioo (-2 : ℝ) 5
  constructor <;> linarith [hs.1, hs.2]

theorem orient_ne (b : Bool) {s : ℝ} (hs : s ∈ Ioo (-1 : ℝ) 0) : orient b s ≠ 0 :=
  fun he ↦ hs.2.ne ((orient b).injective (he.trans (orient_zero b).symm))

theorem orient_eq {b c : Bool} {s t : ℝ} (hs : s ∈ Ioo (-1 : ℝ) 0) (ht : t ∈ Ioo (-1 : ℝ) 0)
    (he : orient b s = orient c t) : b = c ∧ s = t := by
  suffices h : b = c by cases h; exact ⟨rfl, (orient b).injective he⟩
  cases b <;> cases c <;> try rfl
  · simp [orient] at he
    linarith [hs.2, ht.2]
  simp [orient] at he
  linarith [hs.2, ht.2]

omit [Countable D] in
theorem side_eq {b c : Bool} {q r : D × D} (he : side q b = side r c)
    (ho : other q b = other r c) : q = r ∧ b = c := by
  rcases q with ⟨i, j⟩
  rcases r with ⟨k, l⟩
  cases b <;> cases c <;> simp_all [side, other]

/-- Labels of all points in the open strips to be identified. -/
abbrev Glue (D : Type) := (D × D) × Bool × Ioo (-1 : ℝ) 0

/-- Coordinates in the second circle. -/
def entry (g : Glue D) : Loop := block g.1 (orient g.2.1 g.2.2.val)

/-- Coordinates in the first circle. -/
def landing (g : Glue D) : Loop :=
  block (side g.1 g.2.1) (switch (other g.1 g.2.1) g.2.2.val)

theorem entry_injective : Injective (entry (D := D)) := by
  rintro ⟨q, b, s⟩ ⟨r, c, t⟩ he
  obtain ⟨rfl, h⟩ := block_eq (i := q) (j := r) (orient_small b s.property)
    (orient_small c t.property) he
  obtain ⟨rfl, h'⟩ := orient_eq s.property t.property h
  cases Subtype.ext h'
  rfl

theorem landing_injective : Injective (landing (D := D)) := by
  rintro ⟨q, b, s⟩ ⟨r, c, t⟩ he
  obtain ⟨h, h'⟩ := block_eq (i := side q b) (j := side r c)
    (switch_small (other q b) s.property) (switch_small (other r c) t.property) he
  obtain ⟨ho, hu⟩ := switch_eq s.property t.property h'
  obtain ⟨rfl, rfl⟩ := side_eq h ho
  cases Subtype.ext hu
  rfl

theorem zero_not_entry (q : D × D) : block q 0 ∉ range (entry (D := D)) := by
  rintro ⟨⟨r, b, t⟩, h⟩
  exact orient_ne b t.property (block_eq (i := r) (j := q) (orient_small b t.property)
    (show (0 : ℝ) ∈ Ioo (-2 : ℝ) 5 by norm_num) h).2

end Circles

end TopologyByExample.HalfLineBridges
