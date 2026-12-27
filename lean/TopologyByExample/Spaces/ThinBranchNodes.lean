/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchBasic
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Nodes and branches over an arbitrary alphabet

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

/-- A node records a finite string. -/
abbrev Node (I : Type) := Σ n : ℕ, Fin n → I

variable {I : Type} {S : Set I} {x y : ℕ → I} {m n : ℕ}

/-- All nodes with letters in the specified set. -/
def over (S : Set I) : Set (Node I) := {t | ∀ j, t.2 j ∈ S}

/-- The initial node of length n. -/
def seg (x : ℕ → I) (n : ℕ) : Node I := ⟨n, fun i ↦ x i⟩

/-- The set of all prefixes of an infinite branch. -/
def path (x : ℕ → I) := range (seg x)

/-- A finite portion of an initial chain, including both ends. -/
def cut (x : ℕ → I) (n : ℕ) := seg x '' Iic n

/-- Thinness bounds the number of branches contained in each countable alphabet. -/
def Thin (B : Set (ℕ → I)) : Prop :=
  ∀ S : Set I, S.Countable → {x ∈ B | range x ⊆ S}.Countable

theorem seg_inj (x : ℕ → I) : Function.Injective (seg x) :=
  fun _ _ he ↦ congrArg Sigma.fst he

theorem seg_eq : seg x n = seg y n ↔ ∀ i < n, x i = y i := by
  constructor
  · intro h i hi
    exact congrFun (eq_of_heq (Sigma.mk.inj h).2) ⟨i, hi⟩
  intro h
  exact congrArg (Sigma.mk n) (funext fun i ↦ h i i.isLt)

theorem path_sub (h : path x ⊆ path y) : x = y := by
  funext i
  obtain ⟨n, hn⟩ := h (mem_range_self (f := seg x) (i + 1))
  obtain rfl : n = i + 1 := congrArg Sigma.fst hn
  exact (seg_eq.mp hn i (Nat.lt_succ_self _)).symm

theorem path_inj : Function.Injective (path (I := I)) :=
  fun _ _ h ↦ path_sub h.subset

theorem path_countable (x : ℕ → I) : (path x).Countable := countable_range _

theorem cut_finite (x : ℕ → I) (n : ℕ) : (cut x n).Finite :=
  (finite_Iic n).image _

theorem path_over (h : range x ⊆ S) : path x ⊆ over S := by
  rintro _ ⟨n, rfl⟩ j
  exact h (mem_range_self _)

theorem over_countable (h : S.Countable) : (over S).Countable := by
  have := h.to_subtype
  let u (t : Node S) : Node I := ⟨t.1, fun i ↦ (t.2 i).val⟩
  apply (countable_range u).mono
  exact fun t ht ↦ ⟨⟨t.1, fun i ↦ ⟨t.2 i, ht i⟩⟩, rfl⟩

theorem node_size (I : Type) [Infinite I] : #(Node I) = #I := by
  apply le_antisymm
  · rw [Node, mk_sigma]
    apply (sum_le_mk_mul_iSup _).trans
    rw [mk_nat]
    apply (mul_le_mul' le_rfl _).trans (aleph0_mul_eq (aleph0_le_mk I)).le
    apply ciSup_le'
    intro n
    rw [mk_arrow, lift_id, lift_id, mk_fin]
    exact power_nat_le (aleph0_le_mk I)
  apply mk_le_of_injective (f := fun i ↦ seg (fun _ ↦ i) 1)
  exact fun _ _ h ↦ seg_eq.mp h 0 Nat.zero_lt_one

end TopologyByExample.ThinBranch
