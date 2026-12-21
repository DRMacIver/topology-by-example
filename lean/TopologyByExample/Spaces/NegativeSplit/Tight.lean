/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NegativeSplit.Base
import all TopologyByExample.Spaces.SplitCompactum.Traces

/-!
# Countable tightness for negative coordinate tests

For a point of the remainder in the closure of other remainder points,
take the first coordinate present at each of them and absent at the
given point. If those first differences exist, infinitely many distinct
ones are needed. Selecting a sequence with distinct first differences
ensures each negative test excludes at most one term.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NegativeSplit

open SplitCompactum

private def extra (x y : Space) : Set (Set ℕ) :=
  {i | x ∈ miss i ∧ test i y.val = true}

private theorem shared {x y z : Space} (hy : y ∉ range nat) (hz : z ∉ range nat)
    {a i : Set ℕ} (ha : a ∈ extra x y)
    (hm : ∀ j ∈ extra x y, ¬WellOrderingRel j a)
    (hiy : i ∈ extra x y) (hiz : i ∈ extra x z) : a ∈ extra x z := by
  rcases trichotomous_of WellOrderingRel a i with h | rfl | h
  · exact ⟨ha.1, comparable h (off hy) (off hz) ha.2 hiy.2 hiz.2⟩
  · exact hiz
  · exact (hm _ hiy h).elim

private theorem tight_remainder {x : Space} {S : Set Space} (hx : x ∉ range nat)
    (hs : ∀ y ∈ S, y ∉ range nat) (hc : x ∈ closure S) :
    ∃ T ⊆ S, T.Countable ∧ x ∈ closure T := by
  classical
  by_cases h : ∀ y : S, (extra x y.val).Nonempty
  swap
  · obtain ⟨y, hy⟩ := not_forall.mp h
    refine ⟨{y.val}, singleton_subset_iff.mpr y.property, countable_singleton _,
      mem_closure_iff.mpr fun U hu hxu ↦ ?_⟩
    obtain ⟨F, _, hf, hsub⟩ := basis hu hxu hx
    exact ⟨y.val, hsub (fun i hi hi' ↦ hy ⟨i, hf i hi, hi'⟩), rfl⟩
  let wf := (WellOrderingRel.isWellOrder (α := Set ℕ)).wf
  let d (y : S) := wf.min (extra x y.val) (h y)
  have hd (y : S) : d y ∈ extra x y.val := wf.min_mem _ _
  have hm (y : S) : ∀ j ∈ extra x y.val, ¬WellOrderingRel j (d y) :=
    fun _ hj ↦ wf.not_lt_min _ hj
  have hi : (range d).Infinite := by
    intro hf
    have hx' : x ∈ avoid (range d) := by
      rintro _ ⟨y, rfl⟩
      exact (hd y).1
    obtain ⟨y, hy, hyS⟩ := mem_closure_iff.mp hc _ (open_avoid hf) hx'
    exact hy _ (mem_range_self (⟨y, hyS⟩ : S)) (hd ⟨y, hyS⟩).2
  let e := hi.natEmbedding _
  choose f hf using fun n ↦ (e n).property
  have finite (i : Set ℕ) (hi : x ∈ miss i) :
      {n | test i (f n).val.val = true}.Finite := by
    apply Set.Subsingleton.finite
    intro n hn m hm'
    have hn' : i ∈ extra x (f n).val := ⟨hi, hn⟩
    have hm'' : i ∈ extra x (f m).val := ⟨hi, hm'⟩
    have off' (k : ℕ) := hs _ (f k).property
    apply e.injective
    apply Subtype.ext
    rw [← hf, ← hf]
    rcases trichotomous_of WellOrderingRel (d (f n)) (d (f m)) with hnm | he | hmn
    · exact (hm _ _ (shared (off' n) (off' m) (hd _) (hm _) hn' hm'') hnm).elim
    · exact he
    · exact (hm _ _ (shared (off' m) (off' n) (hd _) (hm _) hm'' hn') hmn).elim
  refine ⟨range (fun n ↦ (f n).val), range_subset_iff.mpr (fun n ↦ (f n).property),
    countable_range _, mem_closure_iff.mpr fun U hu hxu ↦ ?_⟩
  obtain ⟨F, hF, hxF, hsub⟩ := basis hu hxu hx
  obtain ⟨n, hn⟩ := (hF.biUnion fun i hif ↦ finite i (hxF i hif)).exists_notMem
  exact ⟨(f n).val, hsub (fun i hif him ↦ hn (mem_iUnion₂.mpr ⟨i, hif, him⟩)),
    mem_range_self n⟩

/-- Closure at any point is witnessed by a countable subset. -/
theorem tight : CountablyTightSpace Space := by
  constructor
  intro S x hx
  by_cases h : x ∈ range nat
  · obtain ⟨n, rfl⟩ := h
    obtain ⟨_, rfl, hy⟩ := mem_closure_iff.mp hx _ (open_nat n) rfl
    exact ⟨{nat n}, singleton_subset_iff.mpr hy, countable_singleton _, subset_closure rfl⟩
  rw [← inter_union_sdiff S (range nat), closure_union] at hx
  rcases hx with h₁ | h₂
  · exact ⟨_, inter_subset_left, (countable_range nat).mono inter_subset_right, h₁⟩
  obtain ⟨T, ht, hc, hxT⟩ :=
    tight_remainder (S := S \ range nat) h (fun _ hy ↦ hy.2) h₂
  exact ⟨T, ht.trans sdiff_subset, hc, hxT⟩

end TopologyByExample.NegativeSplit
