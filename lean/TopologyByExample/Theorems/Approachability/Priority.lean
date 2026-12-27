/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.RecordOrder
public import TopologyByExample.Theorems.Approachability.Traces
public import Mathlib.Data.List.MinMax

/-!
# Ordering finite blocks by their largest coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T A : Type} [LinearOrder T]

/-- Order first by the maximum coordinate and then by shortlex. This
makes the search for a predecessor a bounded search. -/
def priority (u : List T) : WithBot T ×ₗ Tuple T := toLex (u.maximum, ⟨u⟩)

theorem priority_inj : Function.Injective (priority (T := T)) := by
  intro u v h
  exact congrArg (fun x ↦ (ofLex x).2.entries) h

theorem priority_lt {u v : List T} : priority u < priority v ↔
    ¬ v.maximum ≤ u.maximum ∨ u.maximum ≤ v.maximum ∧ v.maximum ≤ u.maximum ∧
      List.Shortlex (· < ·) u v := by
  rw [priority, priority, Prod.Lex.toLex_lt_toLex, not_le, Tuple.lt_iff, le_antisymm_iff,
    and_assoc]

theorem priority_bounded {u v : List T} {b : T} (h : priority u < priority v)
    (hv : Inside (Iic b) v) : Inside (Iic b) u := by
  have hm : u.maximum ≤ v.maximum :=
    (priority_lt.mp h).elim (fun he ↦ (lt_of_not_ge he).le) And.left
  have hb : v.maximum ≤ b :=
    List.maximum_le_of_forall_le (fun x hx ↦ WithBot.coe_le_coe.mpr (hv _ hx))
  exact fun x hx ↦ WithBot.coe_le_coe.mp ((List.le_maximum_of_mem' hx).trans (hm.trans hb))

variable {M : A → Frame T} {v w z : List (A → T)} {x : A → T}

theorem read_le_max (hx : x ∈ v) (hw : w ⊆ v) :
    Reads M v (fun i ↦ (x i : WithBot T) ≤ (values w i).maximum) := by
  induction w with
  | nil =>
    exact (read_const False).congr fun i ↦ by simp
  | cons y w ih =>
    obtain ⟨hy, hw⟩ := List.cons_subset.mp hw
    exact ((read_lt hy hx).neg.or (ih hw)).congr fun _ ↦ by
      simp only [values_cons, List.maximum_cons, le_max_iff, WithBot.coe_le_coe, not_lt]

theorem read_max_le (hw : w ⊆ v) (hz : z ⊆ v) :
    Reads M v (fun i ↦ (values w i).maximum ≤ (values z i).maximum) := by
  induction w with
  | nil => exact (read_const True).congr fun i ↦ by simp
  | cons x w ih =>
    obtain ⟨hx, hw⟩ := List.cons_subset.mp hw
    exact ((read_le_max hx hz).and (ih hw)).congr fun _ ↦ by
      simp only [values_cons, List.maximum_cons, max_le_iff]

theorem read_priority (hw : w ⊆ v) (hz : z ⊆ v) :
    Reads M v (fun i ↦ priority (values w i) < priority (values z i)) :=
  ((read_max_le hz hw).neg.or ((read_max_le hw hz).and
    ((read_max_le hz hw).and (read_shortlex hw hz)))).congr fun _ ↦ priority_lt.symm

end TopologyByExample.Approachability
