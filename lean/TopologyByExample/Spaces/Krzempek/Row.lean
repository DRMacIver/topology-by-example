/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Reflection
import Mathlib.Order.SuccPred.Archimedean

/-!
# Joining the blocks in a row

Use the subspace of the countable product consisting of an initial segment
of upper endpoints, followed by one variable coordinate and central points
thereafter. The all-upper sequence supplies the last endpoint. The upper
end of each block is also the central end of its successor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

/-- The monotonicity condition describing the row. -/
def row : Set (ℕ → Block) := {x | ∀ i j, i < j → x i = one ∨ x j = zero}

/-- The compact row of blocks. -/
abbrev Row := ↥row

theorem closed_row : IsClosed row := by
  simp only [row, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    (isClosed_eq (continuous_apply i) continuous_const).union
      (isClosed_eq (continuous_apply j) continuous_const)

instance : CompactSpace Row := isCompact_iff_compactSpace.mp closed_row.isCompact

/-- A compatible metric on the row. -/
abbrev rowMetric : MetricSpace Row := TopologicalSpace.metrizableSpaceMetric _

/-- The left endpoint of the row. -/
def left : Row := ⟨fun _ ↦ zero, fun _ _ _ ↦ .inr rfl⟩

/-- The right endpoint of the row. -/
def right : Row := ⟨fun _ ↦ one, fun _ _ _ ↦ .inl rfl⟩

theorem left_ne_right : left ≠ right :=
  fun h ↦ zero_ne_one_block (congrArg (fun x : Row ↦ x.val 0) h)

/-- Place one variable block in position `i`. -/
def slot (i : ℕ) (t : Block) : Row :=
  ⟨fun j ↦ if j < i then one else if j = i then t else zero, by
    intro j k hjk
    by_cases hj : j < i
    · exact .inl (ite_eq_left hj)
    · right
      simp only [ite_eq_right (show ¬ k < i by omega), ite_eq_right (show k ≠ i by omega)]⟩

@[fun_prop] theorem continuous_slot (i : ℕ) : Continuous (slot i) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro j
  split_ifs <;> fun_prop

@[simp] theorem slot_same (i : ℕ) (t : Block) : (slot i t).val i = t := by simp [slot]

@[simp] theorem slot_zero : slot 0 zero = left := by
  apply Subtype.ext
  funext j
  simp [slot, left]

theorem joint (i : ℕ) : slot i one = slot (i + 1) zero := by
  apply Subtype.ext
  funext j
  simp only [slot]
  split_ifs <;> first | rfl | omega

theorem connected_slots : IsConnected (⋃ i, range (slot i)) := by
  let : ConnectedSpace J := isConnected_iff_connectedSpace.mp
    (isConnected_Icc (show (-1 : ℝ) ≤ 1 by norm_num))
  apply IsConnected.iUnion_of_chain (fun i ↦ isConnected_range (continuous_slot i))
  exact fun i ↦ ⟨_, ⟨one, rfl⟩, ⟨zero, (joint i).symm⟩⟩

/-- Apart from the two endpoints, every point belongs to a unique block
when each block is taken without its central end. -/
theorem exists_slot {x : Row} (hl : x ≠ left) (hr : x ≠ right) :
    ∃ i t, t ≠ zero ∧ x = slot i t := by
  have hs : {i | x.val i ≠ zero}.Nonempty := by
    by_contra hn
    apply hl
    exact Subtype.ext (funext fun i ↦ by
      by_contra h
      exact hn ⟨i, h⟩)
  have hb : BddAbove {i | x.val i ≠ zero} := by
    obtain ⟨k, hk⟩ : ∃ k, x.val k ≠ one := by
      by_contra! hn
      exact hr (Subtype.ext (funext hn))
    exact ⟨k, fun i hi ↦ le_of_not_gt fun he ↦ hi ((x.property k i he).resolve_left hk)⟩
  obtain ⟨i, hi, hmax⟩ := hb.exists_isGreatest_of_nonempty hs
  refine ⟨i, x.val i, hi, Subtype.ext (funext fun j ↦ ?_)⟩
  rcases lt_trichotomy j i with hj | rfl | hj
  · exact ((x.property j i hj).resolve_right hi).trans (ite_eq_left hj).symm
  · exact (slot_same _ _).symm
  · have he : x.val j = zero := Classical.byContradiction fun h ↦ hj.not_ge (hmax h)
    simpa only [slot, ite_eq_right hj.not_gt, ite_eq_right hj.ne'] using he

end TopologyByExample.Krzempek
