/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Oscillation
import Mathlib.Tactic.Linarith

/-!
# A tree of disjoint closed gaps

In every surviving interval remove a central closed gap.
Make the retained intervals short and put them away from the
small oscillations of the opposite endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

namespace Gaps

/-- The endpoints are sites with large mutual oscillation. -/
structure Span (E : Set ℝ) where
  /-- The left end point. -/
  l : ℝ
  /-- The right end point. -/
  r : ℝ
  left : l ∈ E
  right : r ∈ E
  lt : l < r
  high : High l r

variable {E : Set ℝ} (h : Throughout E)

/-- A root interval exists strictly between the two endpoints of the axis. -/
theorem root (hu : Throughout E) : Nonempty (Span E) := by
  obtain ⟨a, ha⟩ := Set.ne_empty_iff_nonempty.mp (show E ≠ ∅ from fun he ↦
    uncountable hu (by rw [he]; exact countable_empty))
  obtain ⟨b, hb, hab, _, hw⟩ := pick hu (Ioo_subset_Icc_self (hu.sub ha))
    (show (1 : ℝ) ∈ interval by norm_num [interval]) (hu.sub ha).2.ne zero_lt_one
  rw [uIoo_of_lt (hu.sub ha).2] at hab
  exact ⟨a, b, ha, hb, hab.1, hw⟩

/-- An adjacent pair of sites bounding the closed gap. -/
structure Split (s : Span E) where
  /-- The left end of the gap. -/
  c : ℝ
  /-- The right end of the gap. -/
  d : ℝ
  hc : c ∈ E
  hd : d ∈ E
  lc : s.l < c
  cd : c < d
  dr : d < s.r
  cl : High s.l c
  rd : High d s.r
  widthL : 2 * (c - s.l) < s.r - s.l
  widthR : 2 * (s.r - d) < s.r - s.l
  largeL : ∀ y ∈ Icc d s.r, High s.l y
  largeR : ∀ y ∈ Icc s.l c, High s.r y

theorem exists_split (hu : Throughout E) (s : Span E) : Nonempty (Split s) := by
  obtain ⟨c, hc, hc', hl, hw, hs⟩ := shorten hu s.left s.right s.lt.ne s.high
  obtain ⟨d, hd, hd', hr, hw', hs'⟩ := shorten hu s.right s.left s.lt.ne' s.high.swap
  rw [uIoo_of_lt s.lt] at hc'
  rw [uIoo_of_gt s.lt] at hd'
  rw [abs_of_pos (sub_pos.mpr hc'.1), abs_of_pos (sub_pos.mpr s.lt)] at hw
  rw [abs_of_neg (sub_neg.mpr hd'.2), abs_of_neg (sub_neg.mpr s.lt)] at hw'
  rw [uIcc_of_le hc'.1.le] at hs
  rw [uIcc_of_ge hd'.2.le] at hs'
  exact ⟨c, d, hc, hd, hc'.1, by linarith, hd'.2, hl, hr.swap, hw, by linarith, hs', hs⟩

/-- A chosen gap in the given span. -/
noncomputable def cutAt (s : Span E) : Split s := Classical.choice (exists_split h s)

/-- The retained interval to the left of the gap. -/
noncomputable def left (s : Span E) : Span E :=
  ⟨s.l, (cutAt h s).c, s.left, (cutAt h s).hc, (cutAt h s).lc, (cutAt h s).cl⟩

/-- The retained interval to the right of the gap. -/
noncomputable def right (s : Span E) : Span E :=
  ⟨(cutAt h s).d, s.r, (cutAt h s).hd, s.right, (cutAt h s).dr, (cutAt h s).rd⟩

/-- The closed gap removed from the given span. -/
noncomputable def gap (s : Span E) := Icc (cutAt h s).c (cutAt h s).d

/-- Follow the indicated path through the binary tree. -/
noncomputable def follow (s : Span E) : List Bool → Span E
  | [] => s
  | false :: w => follow (left h s) w
  | true :: w => follow (right h s) w

/-- All gaps cut out inside the given interval. -/
noncomputable def holes (s : Span E) := ⋃ w, gap h (follow h s w)

theorem below (s : Span E) (w : List Bool) :
    gap h (follow h s w) ⊆ Ioo s.l s.r := by
  induction w generalizing s with
  | nil =>
    exact fun _ hy ↦ ⟨(cutAt h s).lc.trans_le hy.1, hy.2.trans_lt (cutAt h s).dr⟩
  | cons b w ih =>
    cases b
    · exact (ih (left h s)).trans (Ioo_subset_Ioo le_rfl
        ((cutAt h s).cd.trans (cutAt h s).dr).le)
    exact (ih (right h s)).trans (Ioo_subset_Ioo
      ((cutAt h s).lc.trans (cutAt h s).cd).le le_rfl)

theorem disjoint (s : Span E) (w v : List Bool) (hne : w ≠ v) :
    Disjoint (gap h (follow h s w)) (gap h (follow h s v)) := by
  induction w generalizing s v with
  | nil =>
    cases v with
    | nil => exact (hne rfl).elim
    | cons b v =>
      refine disjoint_left.mpr fun _ hx hy ↦ ?_
      cases b
      · exact (below h (left h s) v hy).2.not_ge hx.1
      exact (below h (right h s) v hy).1.not_ge hx.2
  | cons b w ih =>
    cases v with
    | nil =>
      refine disjoint_left.mpr fun _ hx hy ↦ ?_
      cases b
      · exact (below h (left h s) w hx).2.not_ge hy.1
      exact (below h (right h s) w hx).1.not_ge hy.2
    | cons c v =>
      cases b <;> cases c
      · exact ih (left h s) v fun he ↦ hne (he ▸ rfl)
      · refine disjoint_left.mpr fun _ hx hy ↦ ?_
        exact (below h (left h s) w hx).2.not_ge
          ((cutAt h s).cd.le.trans (below h (right h s) v hy).1.le)
      · refine disjoint_left.mpr fun _ hx hy ↦ ?_
        exact (below h (left h s) v hy).2.not_ge
          ((cutAt h s).cd.le.trans (below h (right h s) w hx).1.le)
      exact ih (right h s) v fun he ↦ hne (he ▸ rfl)

end Gaps

end Axis

end TopologyByExample.LuzinResolution
