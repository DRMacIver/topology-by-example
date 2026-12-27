/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointIdeal
public import TopologyByExample.Spaces.RankedIdealRing
public import TopologyByExample.Spaces.RankedIdealDiagonal

/-!
# The ideal on the admitted labels

The construction by ranks gives points as functions on all labels.
Restricting to labels that actually occur removes the coordinates
fixed at zero. Every singleton of the remaining discrete set then
belongs to the ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports

/-- Only the admitted labels can occur in the support of a row. -/
abbrev Index := {d // RankedIdeal.Valid d}

/-- All sets contained in a support of an admitted label. -/
def family : System Index where
  Small A := ∃ a, RankedIdeal.Valid a ∧ ∀ d ∈ A, d.val ∈ supp a
  empty := by
    obtain ⟨a, ha, -⟩ := RankedIdeal.rich.empty_mem
    exact ⟨a, ha, by simp⟩
  single d := by
    classical
    let x := fun i : Label ↦ decide (i = d.val)
    obtain ⟨a, ha, he⟩ := RankedIdeal.rich.mem_rows (x := x)
      (by simp [x]) (by simp [x, d.property])
    refine ⟨a, ha, ?_⟩
    rintro e (rfl : e = d)
    rw [← code_true, he]
    simp [x]
  mono := by
    rintro A B h ⟨a, ha, hs⟩
    exact ⟨a, ha, fun d hd ↦ hs d (h hd)⟩
  union := by
    rintro A B ⟨a, ha, hs⟩ ⟨b, hb, ht⟩
    obtain ⟨c, he, hc⟩ := RankedIdeal.union ha hb
    refine ⟨c, hc, fun d hd ↦ ?_⟩
    rw [he]
    exact hd.imp (hs d) (ht d)
  countable := by
    rintro A ⟨a, -, hs⟩
    exact ((countable_supp a).preimage Subtype.val_injective).mono fun d hd ↦ hs d hd

/-- Restriction to the admitted coordinates. -/
def restrict (x : RankedIdeal.Space) : family.bits := by
  refine ⟨fun d ↦ x.val d.val, ?_⟩
  obtain ⟨a, ha, he⟩ := x.property
  refine ⟨a, ha, fun d hd ↦ ?_⟩
  rw [← code_true, he]
  exact hd

open Classical in
/-- Extend by zero on coordinates that never occur. -/
def extend (x : family.bits) : RankedIdeal.Space := by
  let y (d : Label) := if h : RankedIdeal.Valid d then x.val ⟨d, h⟩ else false
  refine ⟨y, ?_⟩
  obtain ⟨a, ha, hs⟩ := x.property
  apply RankedIdeal.mem_of_subset ha
  intro d hd
  by_cases h : RankedIdeal.Valid d
  · exact hs ⟨d, h⟩ (by simpa only [y, dite_eq_left h, mem_ofPred_eq] using hd)
  simp [y, h] at hd

open Classical in
/-- Removed coordinates were constantly zero, so restriction is a homeomorphism. -/
def homeomorph : RankedIdeal.Space ≃ₜ family.bits where
  toFun := restrict
  invFun := extend
  left_inv x := by
    refine Subtype.ext (funext fun i ↦ ?_)
    by_cases h : RankedIdeal.Valid i
    · simp only [extend, restrict, dite_eq_left h]
    simp only [extend, dite_eq_right h]
    obtain ⟨a, ha, he⟩ := x.property
    rw [← he, eq_comm, Bool.eq_false_iff, ne_eq, code_true]
    exact fun hi ↦ h (RankedIdeal.rules.child ha _ hi)
  right_inv x := by
    refine Subtype.ext (funext fun i ↦ ?_)
    simp only [restrict, extend, dite_eq_left i.property]
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_subtypeVal
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    refine continuous_pi fun i ↦ ?_
    by_cases h : RankedIdeal.Valid i
    · simp only [dite_eq_left h]
      exact (continuous_apply (⟨i, h⟩ : Index)).comp continuous_subtypeVal
    simp only [dite_eq_right h]
    exact continuous_const

end Ranked

end TopologyByExample.IdealPoint
