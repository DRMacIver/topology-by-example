/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactificationTests.CompactTests

/-!
# Missing intervals for countably many finite tests

For a family of finite tests indexed by a row n and an initial segment of
the sequence, choose disjoint successive intervals. Make each interval long
enough to finish all tests in the first n rows on the preceding segment.
An ultrafilter can avoid either all even or all odd intervals. Hence in
each row we can choose an initial segment past which the test requires
no values on one fixed member of the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactificationTests

theorem missed_intervals (p : Ultrafilter ℕ) (b : ℕ → ℕ) :
    ∃ S ∈ p, ∀ n : ℕ, ∃ m ≥ n, ∀ j ∈ S, j ≤ b m → j ≤ m := by
  let a (k : ℕ) := (fun m ↦ max m (b m) + 1)^[k] 0
  have ha (k : ℕ) : a (k + 1) = max (a k) (b (a k)) + 1 :=
    iterate_succ_apply' _ _ _
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun k ↦ by
    rw [ha]
    omega
  let E (i : ℕ) := ⋃ k : ℕ, Ioc (a (2 * k + i)) (a (2 * k + i + 1))
  have hd : Disjoint (E 0) (E 1) := by
    refine disjoint_left.mpr fun x hx h'x ↦ ?_
    obtain ⟨k, hxk⟩ := mem_iUnion.mp hx
    obtain ⟨l, hxl⟩ := mem_iUnion.mp h'x
    rcases le_or_gt k l with h | h
    · exact (not_lt.mpr (hxk.2.trans (hmono.monotone (by omega)))) hxl.1
    · exact (not_lt.mpr (hxl.2.trans (hmono.monotone (by omega)))) hxk.1
  obtain ⟨i, hi⟩ : ∃ i, (E i)ᶜ ∈ p := by
    rcases p.mem_or_compl_mem (E 0) with h | h
    · exact ⟨1, mem_of_superset h (fun _ hx ↦ disjoint_left.mp hd hx)⟩
    · exact ⟨0, h⟩
  refine ⟨_, hi, fun n ↦ ⟨a (2 * n + i), le_trans (by dsimp; omega) (hmono.id_le _), ?_⟩⟩
  intro j hj hle
  by_contra! hn
  exact hj (mem_iUnion.mpr ⟨n, hn, by rw [ha]; omega⟩)

variable {K : Type}

theorem sparse_tests (p : Ultrafilter ℕ) {e : ℕ → K} (he : Injective e)
    {T : ℕ → ℕ → Set K} (hf : ∀ n m, (T n m).Finite) :
    ∃ S ∈ p, ∀ n : ℕ, ∃ m : ℕ, ∀ j ∈ S, e j ∈ T n m → j ≤ m := by
  choose b hb using fun m : ℕ ↦
    (Finite.preimage he.injOn ((finite_Iic m).biUnion fun n _ ↦ hf n m)).bddAbove
  obtain ⟨S, hs, hm⟩ := missed_intervals p b
  refine ⟨S, hs, fun n ↦ ?_⟩
  obtain ⟨m, hnm, h⟩ := hm n
  exact ⟨m, fun j hj he' ↦ h j hj (hb m (mem_iUnion₂.mpr ⟨n, hnm, he'⟩))⟩

theorem countable_tests [TopologicalSpace K] [T1Space K] (p : Ultrafilter ℕ)
    {e : ℕ → K} (he : Injective e) (hi : ∀ n, IsOpen ({e n} : Set K))
    (hg : IsGδ (vanish e)) :
    ∃ S ∈ p, ∃ Q : Set K, Q.Countable ∧ ∀ f : CpSpace K,
      (∀ x, f.val x ∈ Icc (0 : ℝ) 1) → (∀ j ∉ S, f.val (e j) = 0) →
      (∀ x ∈ Q, x ∉ range e → f.val x = 0) → f ∈ vanish e := by
  obtain ⟨O, ho, hO⟩ := hg.eq_iInter_nat
  choose T hf ht using fun n m : ℕ ↦
    finite_test hi (ho n) (hO.subset.trans (iInter_subset O n)) m
  obtain ⟨S, hs, h⟩ := sparse_tests p he hf
  refine ⟨S, hs, ⋃ n, ⋃ m, T n m, countable_iUnion fun n ↦
    countable_iUnion fun m ↦ (hf n m).countable, fun f hI hz hq ↦ ?_⟩
  rw [hO]
  refine mem_iInter.mpr fun n ↦ ?_
  obtain ⟨m, hm⟩ := h n
  refine ht n m f hI fun x hx hxm ↦ ?_
  by_cases h : x ∈ range e
  · obtain ⟨j, rfl⟩ := h
    exact hz j fun hj ↦ hxm ⟨j, hm j hj hx, rfl⟩
  · exact hq x (mem_iUnion₂.mpr ⟨n, m, hx⟩) h

end TopologyByExample.OpenProblems.Resolved.CompactificationTests
