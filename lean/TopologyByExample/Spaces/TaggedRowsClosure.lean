/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsConditions

/-!
# Unions of descending sequences of matrices

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Matrix

namespace Condition

variable {T : Template}

theorem lower {f : ℕ → Condition T} (hf : ∀ n, f (n + 1) ≤ f n) :
    ∃ q : Condition T, (∀ n, q ≤ f n) ∧ q.rows = ⋃ n, (f n).rows := by
  have ha := antitone_nat_of_succ_le hf
  let q : Condition T := {
    rows := ⋃ n, (f n).rows
    cols := ⋃ n, (f n).cols
    bits := ⋃ n, (f n).bits
    collapse := ⋃ n, (f n).collapse
    hr := countable_iUnion fun n ↦ (f n).hr
    hc := countable_iUnion fun n ↦ (f n).hc
    hu := countable_iUnion fun n ↦ (f n).hu
    ha := mem_iUnion.mpr ⟨0, (f 0).ha⟩
    good := by
      intro d i he
      obtain ⟨n, hn⟩ := mem_iUnion.mp he
      obtain ⟨hd, hi, h⟩ := (f n).good hn
      exact ⟨mem_iUnion.mpr ⟨n, hd⟩, mem_iUnion.mpr ⟨n, hi⟩, h⟩
    unique := by
      intro j r s h k
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      obtain ⟨m, hm⟩ := mem_iUnion.mp k
      exact (f (max n m)).unique ((ha (le_max_left _ _)).graph hn)
        ((ha (le_max_right _ _)).graph hm) }
  have keep (n : ℕ) (d) (hd : d ∈ (f n).rows) (i) (hi : i ∈ (f n).cols) :
      (d, i) ∈ q.bits ↔ (d, i) ∈ (f n).bits := by
    refine ⟨fun h ↦ ?_, fun h ↦ mem_iUnion.mpr ⟨n, h⟩⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp h
    exact ((ha (le_max_left n m)).keep d hd i hi).mp
      (monotone_bits (ha (le_max_right n m)) hm)
  refine ⟨q, fun n ↦ ⟨subset_iUnion (fun j ↦ (f j).rows) n,
    subset_iUnion (fun j ↦ (f j).cols) n, subset_iUnion (fun j ↦ (f j).collapse) n,
    keep n, ?_⟩, rfl⟩
  intro d hd
  obtain ⟨m, hm⟩ := mem_iUnion.mp hd
  have hl := ha (le_max_left n m)
  have hd' := (ha (le_max_right n m)).rows hm
  obtain ⟨e, he, a, he'⟩ := hl.approx d hd'
  exact ⟨e, he, a, fun i hi ↦ (keep _ d hd' i (hl.cols hi)).trans (he' i hi)⟩

theorem closed {f : ℕ → Condition T} (hf : ∀ n, f (n + 1) ≤ f n) :
    ∃ q : Condition T, ∀ n, q ≤ f n :=
  (lower hf).imp fun _ h ↦ h.1

end Condition

end Matrix

end TopologyByExample.TaggedRows
