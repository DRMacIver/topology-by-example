/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowStep
import Mathlib.Tactic

/-!
# The recursive construction

The stages of the construction are chosen by recursion, so that the conditions hold at every
stage.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Function Order

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

/-- Recursion along the countable ordinals, for conditions which depend on the earlier stages. -/
theorem exists_rec {Y : Type*} [Inhabited Y] (P : S → (S → Y) → Prop)
    (hloc : ∀ s d d', (∀ t ≤ s, d t = d' t) → P s d → P s d')
    (hstep : ∀ s d, (∀ t < s, P t d) → ∃ y, P s (update d s y)) : ∃ d, ∀ s, P s d := by
  classical
  have h (s : S) (d : S → Y) : ∃ y, (∀ t < s, P t d) → P s (update d s y) := by
    by_cases h : ∀ t < s, P t d
    · exact (hstep s d h).imp fun y hy _ ↦ hy
    · exact ⟨default, fun h' ↦ absurd h' h⟩
  choose next hnext using h
  let cut (s : S) (prev : ∀ t, t < s → Y) (t : S) : Y := if h : t < s then prev t h else default
  let d : S → Y := wellFounded_lt.fix fun s prev ↦ next s (cut s prev)
  have hd (s : S) : d s = next s (cut s fun t _ ↦ d t) := wellFounded_lt.fix_eq _ s
  refine ⟨d, fun s ↦ ?_⟩
  induction s using WellFoundedLT.induction with
  | ind s ih =>
    refine hloc s (update (cut s fun t _ ↦ d t) s (d s)) d (fun t ht ↦ ?_) ?_
    · rcases ht.lt_or_eq with ht | rfl
      · rw [update_of_ne ht.ne]; simp [cut, ht]
      · rw [update_self]
    · rw [hd s]
      refine hnext s _ fun t ht ↦ hloc t d _ (fun r hr ↦ ?_) (ih t ht)
      simp [cut, hr.trans_lt ht]

/-- The data of one stage. -/
structure Loc where
  /-- The first function at the earlier points. -/
  g : S → ℝ
  /-- The second function at the earlier points. -/
  c : S → ℝ
  /-- The new point. -/
  w : Ix → ℝ
  /-- The set of possible later points. -/
  F : Set Q

instance : Inhabited Loc := ⟨⟨0, 0, 0, ∅⟩⟩

/-- The value of the coordinate `i` at the point `b`. -/
def val (d : S → Loc) : Ix → S → ℝ
  | none, b => (d b).w none
  | some (t, e), b =>
    if b < t then (if e then (d t).c b else (d t).g b) else (d b).w (some (t, e))

/-- The points. -/
def pv (d : S → Loc) (b : S) : Q := fun i ↦ (val d i b : EReal)

theorem val_congr {d d' : S → Loc} {s b : S} (h : ∀ t < s, d t = d' t) (hb : b < s) {i : Ix}
    (hi : i ∈ Lam s) : val d i b = val d' i b := by
  rcases i with _ | ⟨t, e⟩
  · simp only [val, h b hb]
  · simp only [val, h b hb, h t (some_mem_Lam.1 hi)]

/-- The construction exists. -/
theorem exists_run (B : Book) : ∃ d : S → Loc,
    ∀ s, Stage B (TT fun t ↦ (d t).F) (pv d) s (d s).F := by
  refine exists_rec (fun s d ↦ Stage B (TT fun t ↦ (d t).F) (pv d) s (d s).F)
    (fun s d d' h hs ↦ ?_) fun s d h ↦ ?_
  · rw [← h s le_rfl]
    refine hs.congr (fun t ht ↦ TT_congr fun r hr ↦ by rw [h r (hr.le.trans ht)])
      fun b hb ↦ tr_congr fun i hi ↦ ?_
    simp only [pv, val_congr (fun t ht ↦ h t (le_of_lt_succ ht)) (lt_succ_of_le hb) hi]
  · obtain ⟨g, c, w, F, hF⟩ := exists_stage B fun t (ht : t ≤ s) ↦
      full_of_stage fun r hr ↦ h r (hr.trans_le ht)
    refine ⟨⟨g, c, w, F⟩, ?_⟩
    have hne {t : S} (ht : t < s) : update d s ⟨g, c, w, F⟩ t = d t := update_of_ne ht.ne _ _
    rw [update_self]
    refine (hF (pv (update d s ⟨g, c, w, F⟩)) (fun b hb ↦ ⟨fun i hi ↦ ?_, ?_, ?_⟩)
      fun i hi ↦ ?_).congr (fun t ht ↦ TT_congr fun r hr ↦ ?_) fun _ _ ↦ rfl
    · simp only [pv, val_congr (fun t ht ↦ hne ht) hb hi]
    · simp [pv, val, hb]
    · simp [pv, val, hb]
    · rcases i with _ | ⟨t, e⟩
      · simp [pv, val]
      · simp [pv, val, (le_of_lt_succ (some_mem_Lam.1 hi)).not_gt]
    · rw [hne (hr.trans_le ht)]

end TopologyByExample.OpenProblems.Resolved.CpGrow
