/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Tree
public import TopologyByExample.Theorems.JacksonMauldin.Bands

/-!
# Nested intervals indexed by words

Child gaps have pairwise disjoint closures. An open gap of greater
depth can meet a closed gap only when its index extends that gap's word.
In particular no deeper open gap meets the solid band at an earlier level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory

/-- The interval assigned to a word by following its successive child gaps. -/
def gap (u : Word) := u.foldl Band.child Band.unit

@[simp] theorem gap_nil : gap [] = Band.unit := rfl

@[simp] theorem gap_append (u : Word) (i : ℕ) : gap (u ++ [i]) = (gap u).child i := by
  simp [gap]

variable {u v : Word} {y : ℝ}

theorem gap_nested (hp : u <+: v) : (gap v).closed ⊆ (gap u).closed := by
  obtain ⟨w, rfl⟩ := hp
  induction w using List.reverseRecOn with
  | nil => simp
  | append_singleton w i ih =>
    rw [← List.append_assoc, gap_append]
    exact ((gap _).child_inside i).trans ((gap _).inside_closed.trans ih)

theorem gap_in_unit (u : Word) : (gap u).closed ⊆ Icc 0 1 :=
  gap_nested (show [] <+: u from List.nil_prefix)

theorem gap_inside (hp : u <+: v) : (gap v).inside ⊆ (gap u).inside := by
  obtain ⟨w, rfl⟩ := hp
  cases w with
  | nil => simp
  | cons i w =>
    rw [show u ++ i :: w = (u ++ [i]) ++ w by simp]
    refine ((gap _).inside_closed.trans (gap_nested (List.prefix_append _ w))).trans ?_
    rw [gap_append]
    exact (gap u).child_inside i

theorem Band.child_disjoint (D : Band) {i j : ℕ} (h : i < j)
    (hi : y ∈ (D.child i).closed) (hj : y ∈ (D.child j).closed) : False :=
  (D.mark_anti (show 2 * (i + 1) < 2 * j + 1 by omega)).not_ge (hi.1.trans hj.2)

theorem Band.solid_avoids (D : Band) (i j : ℕ) (hi : y ∈ (D.solid i).closed)
    (hj : y ∈ (D.child j).inside) : False := by
  rcases le_or_gt i j with h | h
  · exact (D.mark_anti.antitone (show 2 * i + 1 ≤ 2 * j + 1 by omega)).not_gt
      (hi.1.trans_lt hj.2)
  · exact (D.mark_anti.antitone (show 2 * (j + 1) ≤ 2 * i by omega)).not_gt
      (hj.1.trans_le hi.2)

/-- The shorter of two words whose closed gaps meet is a prefix of the other. -/
theorem gap_meet_take (hu : y ∈ (gap u).closed) (hv : y ∈ (gap v).closed)
    (hl : u.length ≤ v.length) : v.take u.length = u := by
  induction u using List.reverseRecOn with
  | nil => simp
  | append_singleton u i ih =>
    have h : u.length < v.length := by simpa using hl
    have ht := ih (gap_nested (List.prefix_append u [i]) hu) h.le
    have hy := gap_nested (List.take_prefix (u.length + 1) v) hv
    rw [List.take_succ_eq_append_getElem h, ht, gap_append] at hy
    rw [gap_append] at hu
    have he : v[u.length] = i := by
      rcases lt_trichotomy v[u.length] i with h' | h' | h'
      · exact ((gap u).child_disjoint h' hy hu).elim
      · exact h'
      · exact ((gap u).child_disjoint h' hu hy).elim
    simp [List.take_succ_eq_append_getElem h, ht, he]

theorem gap_meet_prefix (hu : y ∈ (gap u).closed) (hv : y ∈ (gap v).closed)
    (hl : u.length ≤ v.length) : u <+: v :=
  gap_meet_take hu hv hl ▸ List.take_prefix u.length v

theorem deeper_avoids_solid (i : ℕ) (hu : y ∈ ((gap u).solid i).closed)
    (hv : y ∈ (gap v).inside) (hl : u.length < v.length) : False := by
  have ht := gap_meet_take ((gap u).solid_closed i hu) ((gap v).inside_closed hv) hl.le
  have hy := gap_inside (List.take_prefix (u.length + 1) v) hv
  rw [List.take_succ_eq_append_getElem hl, ht, gap_append] at hy
  exact (gap u).solid_avoids i _ hu hy

end TopologyByExample.JacksonMauldin
