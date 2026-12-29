/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Mask

/-!
# Preferred signs and the two sides

Occupancy is monotone towards the preferred signs, so the largest
and smallest completions of a direction test the two closed sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

/-- The predicate changes on some edge in this direction. -/
def uses (f : Mask) (i : Axis) : Prop := ∃ (b : Bits) (t : Bool), f b ∧ ¬f (update b i t)

/-- Replacing one sign with its preferred value preserves membership. -/
def Inc (f : Mask) (p : Bits) : Prop := ∀ ⦃b⦄, f b → ∀ i, f (update b i (p i))

/-- Complementary octants. -/
def opp (f : Mask) : Mask := fun b ↦ ¬f b

/-- At least one incident octant belongs to the mask. -/
def meets (f : Mask) (d : Dir) : Prop := ∃ b, Part d (full b) ∧ f b

/-- Boundary directions. -/
def wall (f : Mask) (d : Dir) : Prop := f.meets d ∧ f.opp.meets d

/-- A wall on a specified closed side of a second wall. -/
def piece (f g : Mask) (d : Dir) : Prop := f.wall d ∧ g.meets d

/-- The two predicates do not depend on any common coordinate. -/
def apart (f g : Mask) : Prop := ∀ ⦃i⦄, f.uses i → ¬g.uses i

theorem apart.symm (h : f.apart g) : g.apart f := fun _ hg hf ↦ h hf hg

theorem ignore (h : ¬f.uses i) (b : Bits) (t : Bool) : f (update b i t) ↔ f b := by
  refine ⟨fun ht ↦ by_contra fun hb ↦ h ⟨_, b i, ht, ?_⟩, fun hb ↦ ?_⟩
  · rwa [update_idem, update_eq_self]
  exact by_contra fun ht ↦ h ⟨_, t, hb, ht⟩

@[simp] theorem opp_opp (f : Mask) : f.opp.opp = f := by
  ext b
  exact not_not

@[simp] theorem opp_uses : f.opp.uses i ↔ f.uses i := by
  have aux (g : Mask) (hg : g.opp.uses i) : g.uses i := by
    obtain ⟨b, t, h, h'⟩ := hg
    refine ⟨_, b i, not_not.mp h', ?_⟩
    rwa [update_idem, update_eq_self]
  exact ⟨aux f, fun h ↦ aux _ (by rwa [opp_opp])⟩

theorem Inc.opp (h : f.Inc p) : f.opp.Inc (neg p) := by
  intro b hb i h'
  rcases either_sign (b i) (p i) with hi | hi
  · have ht := h h' i
    rw [update_idem, ← hi, update_eq_self] at ht
    exact hb ht
  rw [neg_apply, ← hi, update_eq_self] at h'
  exact hb h'

theorem Inc.change (h : f.Inc p) {q : Bits} (he : ∀ i, f.uses i → q i = p i) :
    f.Inc q := by
  intro b hb i
  by_cases hi : f.uses i
  · rw [he _ hi]
    exact h hb _
  exact (ignore hi ..).mpr hb

theorem Inc.all (h : f.Inc p) (hb : f b) (he : ∀ i, c i = b i ∨ c i = p i) :
    f c := by
  have step (x : Bits) (hx : f x) (i : Axis) (hi : x i = b i) : f (update x i (c i)) := by
    rcases he i with h' | h'
    · rwa [h', ← hi, update_eq_self]
    rw [h']
    exact h hx _
  have hc : update (update (update b 0 (c 0)) 1 (c 1)) 2 (c 2) = c := by
    ext i
    fin_cases i <;> simp
  rw [← hc]
  exact step _ (step _ (step _ hb 0 rfl) 1 (by simp)) 2 (by simp)

theorem Inc.test (h : f.Inc p) : f.meets d ↔ f (fill d p) := by
  refine ⟨?_, fun hb ↦ ⟨_, part_fill _ _, hb⟩⟩
  rintro ⟨b, hd, hb⟩
  apply h.all hb
  intro i
  cases hi : d i with
  | none => exact .inr (fill_none _ hi)
  | some t => exact .inl ((fill_some _ hi).trans (hd.at_full hi).symm)

theorem Inc.boundary (h : f.Inc p) : f.wall d ↔ f (fill d p) ∧ ¬f (fill d (neg p)) :=
  and_congr h.test h.opp.test

theorem meets.part (h : f.meets e) (hd : Part d e) : f.meets d := by
  obtain ⟨b, hb, ht⟩ := h
  exact ⟨b, hd.trans hb, ht⟩

theorem wall.part (h : f.wall e) (hd : Part d e) : f.wall d :=
  ⟨h.1.part hd, h.2.part hd⟩

theorem piece.part (h : f.piece g e) (hd : Part d e) : f.piece g d :=
  ⟨h.1.part hd, h.2.part hd⟩

@[simp] theorem opp_wall : f.opp.wall d ↔ f.wall d := by
  simp only [wall, opp_opp, and_comm]

@[simp] theorem meets_full : f.meets (full b) ↔ f b := by
  refine ⟨?_, fun hb ↦ ⟨_, .refl _, hb⟩⟩
  rintro ⟨c, hc, h⟩
  exact (show c = b from funext fun i ↦ hc.at_full (i := i) (t := b i) rfl) ▸ h

@[simp] theorem no_wall_full : ¬f.wall (full b) := by
  simp [wall, opp]

end TopologyByExample.FixedPointIndex.Cubical.Mask
