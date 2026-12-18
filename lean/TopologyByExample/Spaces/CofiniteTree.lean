/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# A tree of cofinite blocks

Each point belongs to two downward blocks and, except at the root,
one upward block. The second downward block lets a regular open
neighbourhood of a child omit its parent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteTree

/-- A word records a path from the root in reverse order. -/
def Space := List (Bool × ℕ)

instance : Countable Space := by unfold Space; infer_instance

/-- A child in a specified block. -/
def child (x : Space) (b : Bool) (n : ℕ) : Space := (b, n) :: x

/-- The parent together with one of its two groups of children. -/
def block (x : Space) (b : Bool) := insert x (range (child x b))

@[simp] theorem child_inj {x y : Space} {b c : Bool} {n m : ℕ} :
    child x b n = child y c m ↔ x = y ∧ b = c ∧ n = m := by
  constructor
  · intro h
    obtain ⟨he, ht⟩ := List.cons.inj h
    exact ⟨ht, Prod.mk.inj he⟩
  rintro ⟨rfl, rfl, rfl⟩
  rfl

@[simp] theorem self_mem_block (x : Space) (b : Bool) : x ∈ block x b := Or.inl rfl

@[simp] theorem child_mem_block (x : Space) (b : Bool) (n : ℕ) :
    child x b n ∈ block x b := Or.inr (mem_range_self _)

instance : TopologicalSpace Space where
  IsOpen U := ∀ x b, (block x b ∩ U).Nonempty → ∀ᶠ n in atTop, child x b n ∈ U
  isOpen_univ := fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hu hv := by
    rintro x b ⟨y, hy, hyu, hyv⟩
    exact (hu x b ⟨y, hy, hyu⟩).and (hv x b ⟨y, hy, hyv⟩)
  isOpen_sUnion _ h := by
    rintro x b ⟨y, hy, U, hu, hyu⟩
    exact (h U hu x b ⟨y, hy, hyu⟩).mono fun _ hn ↦ mem_sUnion_of_mem hn hu

theorem eventually_ne (x : Space) (b : Bool) (y : Space) :
    ∀ᶠ n in atTop, child x b n ≠ y := by
  by_cases h : ∃ m, child x b m = y
  · obtain ⟨m, rfl⟩ := h
    exact (eventually_gt_atTop m).mono fun n hn he ↦ hn.ne (child_inj.mp he).2.2.symm
  exact Eventually.of_forall fun n he ↦ h ⟨n, he⟩

instance : T1Space Space where
  t1 y := isOpen_compl_iff.mp fun x b _ ↦ eventually_ne x b y

end TopologyByExample.CofiniteTree
