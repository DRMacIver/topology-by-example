/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CubicalParity
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Abel

/-!
# A parity obstruction for finite sequences of labels

A node consists of a terminal label `j` and a set `S` of earlier labels.
An incidence at `q ∈ S` joins this node to the one obtained by removing
`q`. When `q` is the largest member of `S`, the incidence also contributes
to the node with terminal label `q` and preceding labels `S.erase q`.

Weight each node by the change of a set function on adjoining the terminal
label. If each incidence preserves the set function on the two joined
nodes, and also on their initial segments whenever a later label precedes
`j`, then the total weighted incidence vanishes modulo two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Finset

noncomputable section

namespace TopologyByExample.Gate.Parity

open CubicalParity

/-- Values assigned to incidences at an earlier label. -/
abbrev Table := ℕ → Finset ℕ → ℕ → ZMod 2

/-- Change in a set function when the terminal label is adjoined. -/
def weight (g : Finset ℕ → ZMod 2) (j : ℕ) (S : Finset ℕ) : ZMod 2 :=
  g S + g (insert j S)

/-- Sum of the contributions at a node, including contributions
from longer sequences where `j` becomes penultimate. -/
def balance (M : ℕ) (e : Table) (j : ℕ) (S : Finset ℕ) : ZMod 2 :=
  (∑ q ∈ range j, e j (insert q S) q) + ∑ k ∈ Ico (j+1) M, e k (insert j S) j

/-- Split the incidences according as the earlier label is present or absent. -/
theorem split (M : ℕ) (e : Table) (j : ℕ) {S : Finset ℕ} (hs : S ⊆ range j) :
    balance M e j S = (∑ q ∈ S, e j S q) +
      ((∑ q ∈ range j \ S, e j (insert q S) q) + ∑ k ∈ Ico (j+1) M, e k (insert j S) j) := by
  unfold balance
  rw [← sum_sdiff hs, add_comm (∑ q ∈ range j \ S, _), add_assoc]
  congr 1
  exact sum_congr rfl fun q hq ↦ by rw [insert_eq_of_mem hq]

/-- An incidence preserves the set function on the whole sequence.
It also preserves it before the terminal label unless the deleted label
immediately precedes that terminal label. -/
structure Compatible (M : ℕ) (e : Table) (g : Finset ℕ → ZMod 2) : Prop where
  move : ∀ j < M, ∀ q < j, ∀ S ⊆ (range j).erase q, e j (insert q S) q ≠ 0 →
    g (insert j (insert q S)) = g (insert j S) ∧
      (¬ S ⊆ range q → g (insert q S) = g S)

variable {M : ℕ} {e : Table} {g : Finset ℕ → ZMod 2}

private theorem Compatible.term (h : Compatible M e g) {j q : ℕ} (hj : j < M) (hq : q < j)
    {S : Finset ℕ} (hs : S ⊆ (range j).erase q) :
    weight g j S * e j (insert q S) q +
      weight g j (insert q S) * e j (insert q (insert q S)) q =
        weight g q S * e j (insert q S) q := by
  rw [insert_idem, ← add_mul]
  by_cases he : e j (insert q S) q = 0
  · simp [he]
  · obtain ⟨hv, _⟩ := h.move j hj q hq S hs he
    unfold weight
    rw [hv, add_add_add_comm, cancel, add_zero]

private theorem Compatible.sumSlot (h : Compatible M e g) {j q : ℕ} (hj : j < M) (hq : q < j) :
    (∑ S ∈ (range j).powerset, weight g j S * e j (insert q S) q) =
      ∑ S ∈ (range q).powerset, weight g q S * e j (insert q S) q := by
  have he : insert q ((range j).erase q) = range j := insert_erase (mem_range.mpr hq)
  rw [← he, sum_powerset_insert (notMem_erase _ _), ← sum_add_distrib]
  refine (sum_congr rfl (fun S hs ↦ h.term hj hq (mem_powerset.mp hs))).trans ?_
  symm
  have hsub : range q ⊆ (range j).erase q := by
    intro i hi
    have hl := mem_range.mp hi
    exact mem_erase.mpr ⟨hl.ne, mem_range.mpr (hl.trans hq)⟩
  refine sum_subset (powerset_mono.mpr hsub) ?_
  intro S hs hn
  by_cases he : e j (insert q S) q = 0
  · simp [he]
  · have hv := (h.move j hj q hq S (mem_powerset.mp hs) he).2
      (fun u ↦ hn (mem_powerset.mpr u))
    rw [weight, hv, cancel, zero_mul]

private theorem triangle (M : ℕ) (f : ℕ → ℕ → ZMod 2) :
    (∑ j ∈ range M, ∑ q ∈ range j, f q j) =
      ∑ q ∈ range M, ∑ j ∈ Ico (q+1) M, f q j := by
  calc
    _ = ∑ j ∈ range M, ∑ q ∈ range M, if q < j then f q j else 0 := by
      refine sum_congr rfl fun j hj ↦ ?_
      have he : (range M).filter (· < j) = range j := by
        ext q
        simp only [mem_filter, mem_range]
        exact and_iff_right_of_imp fun h ↦ h.trans (mem_range.mp hj)
      rw [← sum_filter, he]
    _ = _ := by
      rw [sum_comm]
      refine sum_congr rfl fun q _ ↦ ?_
      have he : (range M).filter (q < ·) = Ico (q+1) M := by
        ext j
        simp [and_comm]
      rw [← sum_filter, he]

/-- The sum of all weighted incidences cancels in pairs. -/
theorem Compatible.total (h : Compatible M e g) :
    (∑ j ∈ range M, ∑ S ∈ (range j).powerset, weight g j S * balance M e j S) = 0 := by
  let f (q j : ℕ) := ∑ S ∈ (range q).powerset, weight g q S * e j (insert q S) q
  have hs (j : ℕ) (hj : j ∈ range M) :
      (∑ S ∈ (range j).powerset, weight g j S * balance M e j S) =
        (∑ q ∈ range j, f q j) + ∑ k ∈ Ico (j+1) M, f j k := by
    simp only [balance, mul_add, mul_sum, sum_add_distrib]
    congr 1
    · rw [sum_comm]
      exact sum_congr rfl fun _ hq ↦ h.sumSlot (mem_range.mp hj) (mem_range.mp hq)
    · exact sum_comm
  rw [sum_congr rfl hs, sum_add_distrib, triangle, cancel]

/-- An isolated contribution at the first terminal label is impossible
when its weight is one. -/
theorem Compatible.no_root (h : Compatible M e g) (hm : 0 < M)
    (he : g ∅ = 0) (hs : g {0} = 1)
    (hb : ∀ j < M, ∀ S ⊆ range j, weight g j S ≠ 0 →
      balance M e j S = if j = 0 then 1 else 0) : False := by
  have hz := h.total
  rw [sum_eq_single_of_mem 0 (mem_range.mpr hm)] at hz
  · have hw : weight g 0 ∅ = 1 := by simp [weight, he, hs]
    have hu := hb 0 hm ∅ (empty_subset _) (hw ▸ one_ne_zero)
    simp [hw, hu] at hz
  · intro j hj hn
    refine sum_eq_zero fun S hS ↦ ?_
    by_cases hw : weight g j S = 0
    · exact mul_eq_zero_of_left hw _
    · rw [hb j (mem_range.mp hj) _ (mem_powerset.mp hS) hw, ite_eq_right hn, mul_zero]

end TopologyByExample.Gate.Parity
