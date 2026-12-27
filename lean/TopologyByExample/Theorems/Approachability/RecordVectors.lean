/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.RecordOrder

/-!
# Finite lists of records at the last stage

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Record

variable {L A B : Type} [LinearOrder L] {f : Table L} {a : A → L}
    {v w z : List (A → Record L)} {x : A → Record L}

/-- A whole assignment described by the previous level. -/
def DescribesList (a : A → L) (v w : List (A → Record L)) : Prop :=
  ∀ x ∈ w, Described a v x

@[simp] theorem described_nil : DescribesList a v [] := by simp [DescribesList]

@[simp] theorem described_cons : DescribesList a v (x :: w) ↔
    Described a v x ∧ DescribesList a v w := by simp [DescribesList]

theorem DescribesList.lift (h : DescribesList a v w) {g : B → A} {u} (e : Extends v g u) :
    DescribesList (a ∘ g) u (w.map (· ∘ g)) := by
  intro y hy
  obtain ⟨t, ht, rfl⟩ := List.mem_map.mp hy
  exact (h t ht).lift e

theorem DescribesList.select (h : DescribesList a v w) (l : List ℕ) :
    DescribesList a v (select l w) := Inside.select (s := {t | Described a v t}) h l

theorem DescribesList.of_sub (hs : w ⊆ v) (hl : ∀ i, Inside (Iio (mark (a i))) (values w i)) :
    DescribesList a v w :=
  fun _ ht ↦ .earlier (hs ht) fun i ↦ hl i _ (List.mem_map_of_mem ht)

theorem DescribesList.dichotomy (h : DescribesList a v w) :
    (w ⊆ v ∧ ∀ i, Inside (Iio (mark (a i))) (values w i)) ∨
      ∀ i, ¬ Inside (Iio (mark (a i))) (values w i) := by
  rcases isEmpty_or_nonempty A with he | ha
  · exact .inr isEmptyElim
  by_cases hl : ∀ t ∈ w, ∀ i, t i < mark (a i)
  · refine .inl ⟨?_, ?_⟩
    · intro t ht
      cases h t ht with
      | earlier hm => exact hm
      | top hs hd =>
        exact (hd.not_lt _ (hl t ht ha.some)).elim
    · intro i y hy
      obtain ⟨t, ht, rfl⟩ := List.mem_map.mp hy
      exact hl t ht i
  push Not at hl
  obtain ⟨t, ht, i, hi⟩ := hl
  cases h t ht with
  | earlier _ hh => exact (hi.not_gt (hh i)).elim
  | top _ hd => exact .inr fun j hj ↦ hd.not_lt j (hj _ (List.mem_map_of_mem ht))

theorem DescribesList.eq (h : DescribesList a v w) (h' : DescribesList a v z) :
    Reads (Before f a) v (fun i ↦ values w i = values z i) := by
  induction w generalizing z with
  | nil =>
    cases z with
    | nil => simpa using read_const (M := Before f a) (v := v) True
    | cons => simpa using read_const (M := Before f a) (v := v) False
  | cons x w ih =>
    cases z with
    | nil => simpa using read_const (M := Before f a) (v := v) False
    | cons y z =>
      obtain ⟨hx, hw⟩ := described_cons.mp h
      obtain ⟨hy, hz⟩ := described_cons.mp h'
      exact ((hx.eq hy).and (ih hw hz)).congr fun _ ↦ by simp

end TopologyByExample.Approachability
