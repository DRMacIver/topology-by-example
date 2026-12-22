/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PoolOracle

/-!
# Labels for the finite pools

At each stage consult only earlier labels when choosing the next observation
time. Each finite intersection of earlier labels contains all sufficiently
late times of its last stage. Consequently the single rule of taking the
least common element above the requested bound works at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter

namespace TopologyByExample.LabelledLadders.Pools

private def advance (S : Set ℕ) (m : ℕ) : ℕ := by
  classical
  exact if h : ∃ k, m < k ∧ k ∈ S then Nat.find h else m + 1

private def rule (B : I → Set ℕ) (s : Finset I) :=
  advance {k | ∀ i ∈ s, k ∈ B i}

private theorem advance_gt (S : Set ℕ) (m : ℕ) : m < advance S m := by
  classical
  unfold advance
  split
  · rename_i h
    exact (Nat.find_spec h).1
  exact Nat.lt_succ_self _

private theorem advance_mem (S : Set ℕ) (m : ℕ)
    (h : ∃ k, m < k ∧ k ∈ S) : advance S m ∈ S := by
  classical
  unfold advance
  rw [dite_eq_left h]
  exact (Nat.find_spec h).2

private def labels (o : Pools) : I → Set ℕ :=
  wellFounded_lt.fix fun a p ↦
    let B (i : I) := if h : i < a then p i h else ∅
    range fun n ↦ o.times (rule B) a (n + 1)

private theorem labels_eq (o : Pools) (a : I) :
    labels o a = range (fun n ↦ o.times (rule (labels o)) a (n + 1)) := by
  let B (i : I) := if i < a then labels o i else ∅
  have he (m : ℕ) : rule B (o.u a m) = rule (labels o) (o.u a m) := by
    unfold rule
    congr 1
    ext k
    exact forall_congr' fun i ↦ forall_congr' fun hi ↦ by
      rw [show B i = labels o i from ite_eq_left (o.below a m i hi)]
  have ht (n : ℕ) : o.times (rule B) a n = o.times (rule (labels o)) a n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      let k := o.times (rule B) a n
      let l := o.times (rule (labels o)) a n
      change rule B (o.u a k) (o.v a k) = rule (labels o) (o.u a l) (o.v a l)
      rw [he, show k = l from ih]
  have h : labels o a = range (fun n ↦ o.times (rule B) a (n + 1)) := by
    rw [labels, WellFounded.fix_eq]
    rfl
  exact h.trans (congrArg range (funext fun n ↦ ht (n + 1)))

/-- Every sequence of finite pools admits labels computed by a common
rule, with each next time in all the labels consulted at the current time. -/
theorem exists_labels (o : Pools) :
    ∃ (B : I → Set ℕ) (F : Finset I → ℕ → ℕ), o.Labels B F := by
  let B := labels o
  let F := rule B
  have hF (s m) : m < F s m := advance_gt _ _
  have ht (a : I) : StrictMono (o.times F a) := o.strictMono_times hF a
  refine ⟨B, F, hF, labels_eq o, ?_⟩
  intro a
  induction a using (wellFounded_lt (α := I)).induction with
  | h a ih =>
    intro n i hi
    let m := o.times F a n
    let s := o.u a m
    have hs : s.Nonempty := ⟨i, hi⟩
    let b := s.max' hs
    have hb : b < a := o.below a m b (s.max'_mem hs)
    have hcommon : ∀ᶠ j in atTop, ∀ k ∈ s, o.times F b (j + 1) ∈ B k := by
      refine (eventually_all_finset s).mpr ?_
      intro k hk
      rcases (show k ≤ b from s.le_max' k hk).eq_or_lt with rfl | hkb
      · refine Eventually.of_forall fun j ↦ ?_
        rw [show B b = _ from labels_eq o b]
        exact mem_range_self j
      exact ((ht b).tendsto_atTop.eventually (o.early b k hkb)).mono
        fun j hj ↦ ih b hb j k hj
    obtain ⟨j, hj, hj'⟩ := ((eventually_ge_atTop (o.v a m)).and hcommon).exists
    have hl : o.v a m < o.times F b (j + 1) :=
      (hj.trans ((ht b).id_le j)).trans_lt ((ht b) (Nat.lt_succ_self _))
    exact advance_mem {k | ∀ t ∈ s, k ∈ B t} (o.v a m) ⟨_, hl, hj'⟩ i hi

end TopologyByExample.LabelledLadders.Pools
