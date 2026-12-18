/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Trees of blocks with a filter on the children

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
def Tree (_F : Filter ℕ) := List (Bool × ℕ)

/-- The tree with the cofinite topology on each block. -/
abbrev Space := Tree atTop

instance : Fact ((atTop : Filter ℕ) ≤ atTop) := ⟨le_rfl⟩
instance : Fact ((hyperfilter ℕ).toFilter ≤ atTop) :=
  ⟨hyperfilter_le_cofinite.trans Nat.cofinite_eq_atTop.le⟩

variable {F : Filter ℕ}

instance : Countable (Tree F) := by unfold Tree; infer_instance

instance : Nontrivial (Tree F) :=
  ⟨[], [(false, 0)], fun h ↦ List.cons_ne_nil _ _ h.symm⟩

/-- A child in a specified block. -/
def child (x : Tree F) (b : Bool) (n : ℕ) : Tree F := (b, n) :: x

/-- The parent together with one of its two groups of children. -/
def block (x : Tree F) (b : Bool) := insert x (range (child x b))

@[simp] theorem child_inj {x y : Tree F} {b c : Bool} {n m : ℕ} :
    child x b n = child y c m ↔ x = y ∧ b = c ∧ n = m := by
  constructor
  · intro h
    obtain ⟨he, ht⟩ := List.cons.inj h
    exact ⟨ht, Prod.mk.inj he⟩
  rintro ⟨rfl, rfl, rfl⟩
  rfl

@[simp] theorem self_mem_block (x : Tree F) (b : Bool) : x ∈ block x b := Or.inl rfl

@[simp] theorem child_mem_block (x : Tree F) (b : Bool) (n : ℕ) :
    child x b n ∈ block x b := Or.inr (mem_range_self _)

instance : TopologicalSpace (Tree F) where
  IsOpen U := ∀ x b, (block x b ∩ U).Nonempty → ∀ᶠ n in F, child x b n ∈ U
  isOpen_univ := fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hu hv := by
    rintro x b ⟨y, hy, hyu, hyv⟩
    exact (hu x b ⟨y, hy, hyu⟩).and (hv x b ⟨y, hy, hyv⟩)
  isOpen_sUnion _ h := by
    rintro x b ⟨y, hy, U, hu, hyu⟩
    exact (h U hu x b ⟨y, hy, hyu⟩).mono fun _ hn ↦ mem_sUnion_of_mem hn hu

variable [Fact (F ≤ atTop)]

theorem eventually_ne (x : Tree F) (b : Bool) (y : Tree F) :
    ∀ᶠ n in F, child x b n ≠ y := by
  by_cases h : ∃ m, child x b m = y
  · obtain ⟨m, rfl⟩ := h
    exact ((eventually_gt_atTop m).filter_mono (Fact.out : F ≤ atTop)).mono fun _ hn he ↦
      hn.ne (child_inj.mp he).2.2.symm
  exact Eventually.of_forall fun n he ↦ h ⟨n, he⟩

instance : T1Space (Tree F) where
  t1 y := isOpen_compl_iff.mp fun x b _ ↦ eventually_ne x b y

end TopologyByExample.CofiniteTree
