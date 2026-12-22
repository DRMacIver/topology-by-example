/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterBase
import TopologyByExample.Spaces.ScatterPetal

/-!
# Predictions in the scattered rank space

At a fixed label, predict membership in each open input from the predictions at
earlier stages. For a positive prediction we can ensure membership at any
sufficiently high rank by finite commands avoiding any given countable set
of tags. The proof uses a single point above a sequence of obstructing ranks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.Scatter

/-- Earlier observations in a set of tags. -/
def Agrees (p : Tag → ℝ) (i : Tag) (T : Set Tag) (x : X) : Prop :=
  ∀ j ∈ T, j.stage < i.stage → Valid j → test j x = p j

/-- No countable set of earlier observations rules out membership at high ranks. -/
def Possible (t : ℝ) (p : Tag → ℝ) (i : Tag) : Prop :=
  ∀ T : Set Tag, T.Countable → ∀ a : Rank, ∃ x ∈ i.input, a < r x ∧ h x = t ∧ Agrees p i T x

open Classical in
/-- Evaluate a generator given its earlier predictions. -/
def nextValue (t : ℝ) (i : Tag) (f : ∀ j : Tag, j.stage < i.stage → ℝ) : ℝ :=
  if i.center = none ∧ Possible t (fun j ↦ if hj : j.stage < i.stage then f j hj else 0) i
  then 1 else 0

/-- Predicted generator values at an unbounded rank and a fixed label. -/
def prediction (t : ℝ) : Tag → ℝ :=
  (InvImage.wf Tag.stage wellFounded_lt).fix (C := fun _ ↦ ℝ) (nextValue t)

open Classical in
theorem prediction_eq (t : ℝ) (i : Tag) :
    prediction t i = if i.center = none ∧ Possible t (prediction t) i then 1 else 0 := by
  conv_lhs => rw [prediction, WellFounded.fix_eq]
  unfold nextValue
  congr 1
  apply propext
  refine and_congr_right fun _ ↦ ?_
  change Possible t (fun j ↦ if _ : j.stage < i.stage then prediction t j else 0) i ↔ _
  constructor <;> intro hh T hc a <;> obtain ⟨x, hx, hr, hhx, hag⟩ := hh T hc a <;>
    refine ⟨x, hx, hr, hhx, fun j hj hji hv ↦ ?_⟩ <;>
    simpa only [dite_eq_left hji] using hag j hj hji hv

/-- A finite prescription of commands on distinct tags. -/
def Commands (s : Set (Tag × Cmd)) : Prop := s.Finite ∧ s.InjOn Prod.fst

/-- Membership at the given rank follows from the retained observations and the commands. -/
def Ensures (t : ℝ) (i : Tag) (T : Set Tag) (a : Rank) (s : Set (Tag × Cmd)) : Prop :=
  ∀ x, r x = a → h x = t → Agrees (prediction t) i T x →
    (∀ z ∈ s, read x z.1 = z.2) → x ∈ i.input

/-- At each sufficiently high rank, we can reinforce a countable collection of earlier
observations by a finite prescription completely outside any countably many forbidden tags. -/
theorem Possible.fresh {t : ℝ} {i : Tag} (hp : Possible t (prediction t) i) (hi : Valid i) :
    ∃ T : Set Tag, T.Countable ∧ ∀ᶠ a in atTop, ∀ N : Set Tag, N.Countable →
      ∃ s, Commands s ∧ (∀ z ∈ s, z.1 ∉ N) ∧ Ensures t i T a s := by
  classical
  by_contra hn
  let State := {T : Set Tag // T.Countable} × Rank
  have step (p : State) : ∃ q : State, p.1.val ⊆ q.1.val ∧ p.2 < q.2 ∧
      ∀ s, Commands s → (∀ z ∈ s, z.1 ∉ q.1.val) → ¬ Ensures t i p.1.val q.2 s := by
    have hf : ∃ᶠ a in atTop, ¬ ∀ N : Set Tag, N.Countable →
        ∃ s, Commands s ∧ (∀ z ∈ s, z.1 ∉ N) ∧ Ensures t i p.1.val a s :=
      not_eventually.mp fun h ↦ hn ⟨_, p.1.property, h⟩
    obtain ⟨a, ha, hl⟩ := (hf.and_eventually (eventually_gt_atTop p.2)).exists
    push Not at ha
    obtain ⟨N, hN, he⟩ := ha
    exact ⟨(⟨p.1.val ∪ N, p.1.property.union hN⟩, a), subset_union_left, hl,
      fun s hs hd ↦ he s hs fun z hz h ↦ hd z hz (.inr h)⟩
  choose f hsub hlt hbad using step
  let P : ℕ → State := fun n ↦ f^[n] (⟨∅, countable_empty⟩, Classical.arbitrary Rank)
  have succ (n : ℕ) : P (n + 1) = f (P n) := Function.iterate_succ_apply' f n _
  have ht : Monotone fun n ↦ (P n).1.val :=
    monotone_nat_of_le_succ fun n ↦ by rw [succ]; exact hsub (P n)
  have hr : StrictMono fun n ↦ (P n).2 :=
    strictMono_nat_of_lt_succ fun n ↦ by rw [succ]; exact hlt (P n)
  let M := ⋃ n, (P n).1.val
  obtain ⟨a, ha⟩ := rank_bound (countable_range fun n ↦ (P n).2)
  obtain ⟨b, hb, hrb, hzero, hag⟩ := hp M (countable_iUnion fun n ↦ (P n).1.property) a
  obtain ⟨K, U, s, E, hk, hK, _, hu, hs, hS, hinj, he, hw⟩ :=
    petal hi hb M (fun j ↦ ContinuousMap.const ℝ (prediction t j)) hag
  have hret : ∀ᶠ n in atTop, ∀ j ∈ K, j ∈ (P n).1.val := by
    apply (eventually_all_finite hk).mpr
    intro j hj
    obtain ⟨m, hm⟩ := mem_iUnion.mp (hK j hj).1
    exact (eventually_ge_atTop m).mono fun n hn ↦ ht hn hm
  have havoid : ∀ᶠ n in atTop, (P (n + 1)).2 ∉ E := by
    have hf := he.preimage (show Set.InjOn (fun n : ℕ ↦ (P (n + 1)).2) _ from
      (hr.injective.comp (add_left_injective 1)).injOn)
    obtain ⟨k, hbound⟩ := hf.bddAbove
    exact (eventually_gt_atTop k).mono fun _ hk h ↦ hk.not_ge (hbound h)
  obtain ⟨n, hn, he'⟩ := (hret.and havoid).exists
  have hh := hbad (P n)
  rw [← succ n] at hh
  apply hh s ⟨hs, hinj⟩ (fun z hz h ↦ (hS z hz).1 (mem_iUnion.mpr ⟨n + 1, h⟩))
  intro x hx h0 hxag hxread
  apply hw x (hx.trans_lt ((ha _ (mem_range_self (n + 1))).trans hrb))
    (hx ▸ he') hxread (by rwa [h0, ← hzero])
  exact fun j hj ↦ hxag j (hn j hj) (hK j hj).2.1 (hK j hj).2.2

end TopologyByExample.Scatter
