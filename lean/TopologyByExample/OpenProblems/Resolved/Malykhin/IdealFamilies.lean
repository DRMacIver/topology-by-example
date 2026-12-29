/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.IdealCode

/-!
# Coding tests and splitting

Rows of a set of pairs of finite ordinals give a sequence of sets of
numbers. Conversely, code the sequence of witnesses by such a set of pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Set UniverseCode MillerBridge
open OpenProblems.Resolved.FrechetGroups

namespace Coding

variable {I D C : Set (Set ℕ)} {f : ℕ → ℕ → ℕ}

/-- Code a sequence by the set of all its pairs of indices and entries. -/
def rows (X : ℕ → Set ℕ) := (nat.pairs nat).subsetCode {p | p.2 ∈ X p.1}

theorem mem_rows {i n : ℕ} {X : ℕ → Set ℕ} :
    ZFSet.pair (nat.enc i) (nat.enc n) ∈ rows X ↔ n ∈ X i :=
  (nat.pairs nat).enc_mem (a := (i, n))

theorem tested (h : StrongObstruction I D C f) : TestedIn U (family I) := by
  intro F _ _ hf hp
  let B := nat.rel nat F
  have hb (j) : B j ∈ I := by
    by_contra hn
    exact hf _ (nat.mem j) ((positive h (A := B j) fun _ ↦ Iff.rfl).mpr hn)
  have hu : (⋃ j, B j) ∉ I := by
    refine (positive h (A := ⋃ j, B j) (P := fun k ↦
      ∃ j ∈ ZFSet.omega, ZFSet.pair j k ∈ F) fun k ↦ ?_).mp hp
    rw [nat.ex_iff, mem_iUnion]
    rfl
  obtain ⟨E, he, ht⟩ := h.tests _ hu B hb Subset.rfl
  refine ⟨rows E, mem_univ _, (nat.pairs nat).subsetCode_subset _,
    nat.all_iff.mpr fun i ↦ (often (A := E i) fun _ ↦ mem_rows).mpr (he i), ?_⟩
  intro Y hy
  obtain ⟨Y, hy₀, rfl⟩ := R.mem_subsetCode.mp hy
  obtain ⟨i, hi⟩ := ht Y hy₀
  refine ⟨_, nat.mem i, (not_often (A := E i \ {j | ∃ k ∈ (⋃ j, B j) \ Y, k ∈ B j})
    fun j ↦ and_congr mem_rows (not_congr ?_)).mpr hi⟩
  refine nat.ex_iff.trans (exists_congr fun k ↦ ?_)
  exact ⟨fun hk ↦ ⟨⟨mem_iUnion.mpr ⟨j, hk.2⟩, fun h ↦ hk.1 (nat.enc_mem.mpr h)⟩, hk.2⟩,
    fun hk ↦ ⟨fun h ↦ hk.1.2 (nat.enc_mem.mp h), hk.2⟩⟩

theorem splits (h : StrongObstruction I D C f) : SplitsIn U (family I) (family D) := by
  intro X _
  let B := nat.rel nat X
  obtain ⟨d, hd, he⟩ := h.split B
  refine ⟨_, R.enc_mem.mpr hd, nat.all_iff.mpr fun i hi ↦ ?_⟩
  exact (positive h (A := B i ∩ d) fun _ ↦ and_congr Iff.rfl nat.enc_mem).mpr
    (he i ((positive h (A := B i) fun _ ↦ Iff.rfl).mp hi))

end Coding

end TopologyByExample.Forcing.Malykhin
