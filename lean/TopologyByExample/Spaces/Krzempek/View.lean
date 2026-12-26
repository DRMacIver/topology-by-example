/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Row

/-!
# The near-pairing on the row

Every display fibre except those of the two ends consists of two points.
The last noncentral coordinate determines the block where the pair differs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

/-- Countably many displays of absolute values. -/
abbrev Screen := ℕ → ℕ → ℝ

/-- Take the absolute value in each coordinate of each block. -/
def display (x : Row) (i : ℕ) := view (x.val i)

@[fun_prop] theorem continuous_display : Continuous display :=
  continuous_pi fun i ↦ continuous_view.comp ((continuous_apply i).comp continuous_subtypeVal)

theorem display_left {x : Row} : display x = display left ↔ x = left := by
  refine ⟨fun h ↦ Subtype.ext (funext fun i ↦ view_zero.mp (congrFun h i)), ?_⟩
  rintro rfl
  rfl

theorem display_right {x : Row} : display x = display right ↔ x = right := by
  refine ⟨fun h ↦ Subtype.ext (funext fun i ↦ ?_), congrArg _⟩
  apply (x.property i (i + 1) (Nat.lt_succ_self i)).resolve_right
  intro he
  have h' : view (x.val (i + 1)) = view one := congrFun h _
  rw [he] at h'
  exact zero_ne_one_block (view_zero.mp h'.symm).symm

theorem display_ne : display left ≠ display right := mt display_right.mp left_ne_right

theorem display_twin (i : ℕ) (t : Block) :
    display (slot i (twin t)) = display (slot i t) := by
  funext j
  simp only [display, slot]
  split_ifs <;> simp

theorem display_slot {i : ℕ} {t : Block} (h : t ≠ zero) {x : Row} :
    display x = display (slot i t) ↔ x = slot i t ∨ x = slot i (twin t) := by
  constructor
  · intro he
    have hc : view (x.val i) = view t := by
      simpa only [display, slot_same] using congrFun he i
    have hn : x.val i ≠ zero := by
      intro he'
      rw [he'] at hc
      exact h (view_zero.mp hc.symm)
    have hs : x = slot i (x.val i) := by
      apply Subtype.ext
      funext j
      rcases lt_trichotomy j i with hj | rfl | hj
      · exact ((x.property j i hj).resolve_right hn).trans (ite_eq_left hj).symm
      · exact (slot_same _ _).symm
      · have hv : view (x.val j) = view zero := by
          simpa only [display, slot, ite_eq_right hj.not_gt, ite_eq_right hj.ne'] using
            congrFun he j
        simpa only [slot, ite_eq_right hj.not_gt, ite_eq_right hj.ne'] using view_zero.mp hv
    exact (view_eq.mp hc).imp (fun ht ↦ hs.trans (congrArg _ ht))
      (fun ht ↦ hs.trans (congrArg _ ht))
  · rintro (rfl | rfl)
    · rfl
    · exact display_twin _ _

theorem exists_partner {x : Row} (hl : x ≠ left) (hr : x ≠ right) :
    ∃ y, y ≠ x ∧ ∀ z, display z = display x ↔ z = x ∨ z = y := by
  obtain ⟨i, t, ht, rfl⟩ := exists_slot hl hr
  refine ⟨slot i (twin t), ?_, fun _ ↦ display_slot ht⟩
  intro he
  exact ht (twin_fixed.mp (by simpa using congrArg (fun x : Row ↦ x.val i) he))

end TopologyByExample.Krzempek
