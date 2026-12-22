/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceFanSpace
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Logic.Equiv.List

/-!
# Single choices from compact covers of a one-point fan

A block of choices handles all finite lists of generators below a given
ordinal. Preservation of avoidance extends this to every finite list
missing one bounded interval. Successive blocks have disjoint intervals,
so each compact set is covered by one choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TraceFan

open CoverGames

variable {A : I → Set Y}

private theorem extend_avoidance {E : ℕ → Set Y} {a b : I}
    (he : ∀ s : Finset I, (∀ j ∈ s, j < a) → Avoids E (pieces A s))
    (hp : ∀ i ≥ b, ∀ s : Finset I, (∀ j ∈ s, j < i) →
      Avoids E (pieces A s) → Avoids E (pieces A s ∪ A i))
    (s : Finset I) (hs : ∀ i ∈ s, i < a ∨ b ≤ i) : Avoids E (pieces A s) := by
  classical
  induction s using Finset.induction_on_max with
  | empty => exact he ∅ fun _ h ↦ (Finset.notMem_empty _ h).elim
  | insert i s hlt ih =>
    rcases hs _ (Finset.mem_insert_self _ _) with hi | hi
    · apply he
      intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact hi
      exact (hlt j hj).trans hi
    have hstep := hp i hi s hlt (ih fun _ hj ↦ hs _ (Finset.mem_insert_of_mem hj))
    have heq : pieces A (insert i s) = pieces A s ∪ A i := by
      change (⋃ j ∈ ((insert i s : Finset I) : Set I), A j) = pieces A s ∪ A i
      rw [Finset.coe_insert, biUnion_insert, union_comm]
      rfl
    rwa [heq]

private theorem select_block (h : Good A) (U : ℕ → Set (Set (Point A)))
    (hu : ∀ n, Legal .compact (U n)) (a : I) :
    ∃ (b : I) (W : ℕ → Set (Point A)), a ≤ b ∧
      (∀ n, W n ∈ U n ∧ tip A ∈ W n) ∧
      ∀ s : Finset I, (∀ i ∈ s, i < a ∨ b ≤ i) →
        Avoids (fun n ↦ {y | pt A y ∉ W n}) (pieces A s) := by
  classical
  let S := {s : Finset I | ∀ j ∈ s, j < a}
  have hc : S.Countable :=
    ((countable_ofPred_finite_subset (to_countable (Iio a))).preimage
      Finset.coe_injective).mono fun s hs ↦
        show (s : Set I).Finite ∧ (s : Set I) ⊆ Iio a from
          ⟨s.finite_toSet, fun i hi ↦ hs i hi⟩
  have : Countable S := hc.to_subtype
  have : Nonempty S := ⟨⟨∅, fun _ hx ↦ (Finset.notMem_empty _ hx).elim⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (S × Finset Y)
  let B (n : ℕ) := pieces A (e n).1.val ∪ ((e n).2 : Set Y)
  have hb (n) : Small A (B n) := by
    refine ⟨(e n).1.val, (e n).2.finite_toSet.subset ?_⟩
    exact fun _ hx ↦ hx.1.resolve_left hx.2
  choose W hw hsub using fun n ↦ (hu n).2.2.2 _ ((compact_cap h).mpr (hb n))
  let E (n : ℕ) := {y | pt A y ∉ W n}
  have ht (n) : tip A ∈ W n := hsub n (mem_insert _ _)
  have ho (n) : Orth A (E n) := missing ((hu n).2.1 _ (hw n)) (ht n)
  obtain ⟨b, hp⟩ := h.preserve E ho
  refine ⟨max a b, W, le_max_left _ _, fun n ↦ ⟨hw n, ht n⟩, ?_⟩
  refine extend_avoidance ?_ (fun i hi ↦ hp i ((le_max_right _ _).trans hi))
  intro s hs F
  obtain ⟨n, hn⟩ := he (⟨s, hs⟩, F)
  refine ⟨n, disjoint_left.mpr fun y hy hy' ↦ hy (hsub n (Or.inr ⟨y, ?_, rfl⟩))⟩
  simpa only [B, hn] using hy'

private theorem gap {a : ℕ → I} (ha : Monotone a) (s : Finset I) :
    ∃ n, ∀ i ∈ s, i < a n ∨ a (n + 1) ≤ i := by
  by_contra! hn
  choose i hi hlo hhi using hn
  have hm : StrictMono i :=
    fun n m hnm ↦ (hhi n).trans_le ((ha (Nat.succ_le_of_lt hnm)).trans (hlo m))
  exact infinite_range_of_injective hm.injective
    (s.finite_toSet.subset (range_subset_iff.mpr hi))

private theorem select (h : Good A) (U : ℕ → Set (Set (Point A)))
    (hu : ∀ n, Legal .compact (U n)) :
    ∃ W : ℕ → Set (Point A), (∀ n, W n ∈ U n) ∧ ∀ K, IsCompact K → ∃ n, K ⊆ W n := by
  classical
  choose step V hle hv he using fun i : ℕ ↦
    select_block h (fun n ↦ U (Nat.pair i n)) (fun _ ↦ hu _)
  let a : ℕ → I := Nat.rec (Classical.arbitrary I) step
  have ha : Monotone a := monotone_nat_of_le_succ fun i ↦ hle i (a i)
  let W (n : ℕ) := V n.unpair.1 (a n.unpair.1) n.unpair.2
  refine ⟨W, fun n ↦ ?_, fun K hk ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using (hv n.unpair.1 (a n.unpair.1) n.unpair.2).1
  obtain ⟨B, ⟨s, hs⟩, hK⟩ := compact_bound h hk
  obtain ⟨i, hi⟩ := gap ha s
  obtain ⟨n, hn⟩ := he i (a i) s hi hs.toFinset
  refine ⟨Nat.pair i n, hK.trans ?_⟩
  simp only [W, Nat.unpair_pair]
  rintro x (rfl | ⟨y, hy, rfl⟩)
  · exact (hv i (a i) n).2
  by_contra hmiss
  apply disjoint_left.mp hn hmiss
  by_cases hp : y ∈ pieces A s
  · exact Or.inl hp
  exact Or.inr (hs.mem_toFinset.mpr ⟨hy, hp⟩)

/-- The preservation of avoidance gives single selections from compact covers. -/
theorem kRothberger (h : Good A) : Wins .compact .one .sequence (Point A) := by
  classical
  choose! V hv hc using select h
  refine ⟨fun U n ↦ {V U n}, ?_, ?_⟩
  · intro U W n he
    rw [show U = W from funext fun i ↦ he i trivial]
  intro U hu
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hv U hu n), _, rfl⟩, fun K hk ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc U hu K hk
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

end TopologyByExample.TraceFan
