/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Basic
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Prefixes, cones and scale codes

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

open ScaleSets

variable {f : BoundingIndex → ℕ → ℕ}

theorem Scale.injective (hf : Scale f) : Injective (code f) := by
  intro i j he
  have eq := rangeCode_injective_on_strictMono (hf.strict i) (hf.strict j) he
  rcases lt_trichotomy i j with h | h | h
  · obtain ⟨n, hn⟩ := (hf.increasing i j h).exists
    exact ((congrFun eq n).not_lt hn).elim
  · exact h
  obtain ⟨n, hn⟩ := (hf.increasing j i h).exists
  exact ((congrFun eq.symm n).not_lt hn).elim

theorem Scale.infinite (hf : Scale f) (i : BoundingIndex) : code f i ∉ finiteSupport :=
  rangeCode_notMem_finiteSupport (hf.strict i)

theorem cone_anti (z : Path) : Antitone (cone z) :=
  fun _ _ h _ hd ↦ ⟨h.trans hd.1, fun j hj ↦ hd.2 j (hj.trans_le h)⟩

theorem cone_disjoint {z w : Path} (h : z ≠ w) : ∃ n, Disjoint (cone z n) (cone w n) := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  exact ⟨i + 1, disjoint_left.mpr fun _ hz hw ↦
    hi ((hz.2 i (by omega)).symm.trans (hw.2 i (by omega)))⟩

theorem word_mem (z : Path) (k n m : ℕ) (h : k ≤ n) :
    (word z n, m) ∈ cone z k := by
  refine ⟨h, fun j hj ↦ ?_⟩
  exact dite_eq_left (hj.trans_le h)

theorem exists_scale : ∃ f, Scale f := by
  obtain ⟨f, hm, hi, hu⟩ := exists_bounding_scale
  refine ⟨fun i n ↦ f i n + 1, fun i _ _ h ↦ Nat.succ_lt_succ (hm i h),
    fun _ ↦ Nat.succ_pos _, fun i j h ↦ (hi i j h).mono fun _ ↦ Nat.succ_lt_succ, ?_⟩
  rintro ⟨g, hg⟩
  apply hu
  refine ⟨g, ?_⟩
  rintro _ ⟨i, rfl⟩
  exact (hg _ (mem_range_self i)).mono fun _ h ↦ (Nat.le_succ _).trans h

end TopologyByExample.Alpha.Transversal.Paths
