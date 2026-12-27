/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerSpace
public import TopologyByExample.Spaces.PsiExtraction

/-!
# The almost disjoint family of successor increments

A basic set cutting off all earlier ordinals has just one old point.
Its integer coordinates are a tail of a successor increment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Order Topology

variable (C : Chain)

/-- The integers entering the successor of an index. -/
def inc (i : OmegaOne) := C.part (succ i) \ C.part i

theorem inc_infinite (i : OmegaOne) : (C.inc i).Infinite := C.strict (lt_succ i)

theorem inc_apart_lt {i j : OmegaOne} (h : i < j) :
    (C.inc i ∩ C.inc j).Finite :=
  (C.mono (succ_le_of_lt h)).subset fun _ hn ↦ ⟨hn.1.1, hn.2.2⟩

theorem inc_apart {i j : OmegaOne} (h : i ≠ j) : (C.inc i ∩ C.inc j).Finite := by
  rcases h.lt_or_gt with h | h
  · exact C.inc_apart_lt h
  rw [inter_comm]
  exact C.inc_apart_lt h

/-- The almost disjoint family of increments. -/
def increments : PsiPartitions.Data OmegaOne :=
  ⟨C.inc, C.inc_infinite, fun _ _ h ↦ C.inc_apart h⟩

theorem interval_succ (i : OmegaOne) : interval (succ i, i) = {succ i} := by
  ext x
  rw [mem_singleton_iff]
  refine ⟨fun h ↦ le_antisymm h.1 (succ_le_of_lt (h.2 (lt_succ i))), ?_⟩
  rintro rfl
  exact apex _

theorem successor_old (i x : OmegaOne) (k : ℕ) :
    C.marked.old x ∈ C.block (succ i, i) k ↔ x = succ i := by
  rw [old_mem, interval_succ, mem_singleton_iff]

theorem successor_added (i : OmegaOne) (k n : ℕ) :
    C.marked.added n ∈ C.block (succ i, i) k ↔ n ∈ C.inc i ∧ k ≤ n := by
  rw [added_mem, label_lt _ (lt_succ i)]
  rfl

/-- Identify a tip with its successor and leave the integers unchanged. -/
def includePsi : C.increments.Space → C.Space
  | .nat n => C.marked.added n
  | .point a => C.marked.old (succ a.property.choose)

theorem includePsi_pt (n : ℕ) : C.includePsi (C.increments.pt n) = C.marked.added n := rfl

theorem includePsi_tip (i : OmegaOne) :
    C.includePsi (C.increments.tip i) = C.marked.old (succ i) := by
  let a : range C.increments.trace := ⟨_, mem_range_self i⟩
  change C.marked.old (succ a.property.choose) = _
  rw [C.increments.injective (show C.increments.trace a.property.choose =
    C.increments.trace i from a.property.choose_spec)]

theorem includePsi_injective : Function.Injective C.includePsi := by
  intro x y he
  rcases C.increments.cases_space x with ⟨n, rfl⟩ | ⟨i, rfl⟩ <;>
    rcases C.increments.cases_space y with ⟨m, rfl⟩ | ⟨j, rfl⟩ <;>
      simp only [includePsi_pt, includePsi_tip] at he
  · exact congrArg _ (C.marked.inj he)
  · exact (C.marked.apart _ _ he.symm).elim
  · exact (C.marked.apart _ _ he).elim
  exact congrArg _ (succ_strictMono.injective (C.marked.embedding.injective he))

end TopologyByExample.GammaTowers.Chain
