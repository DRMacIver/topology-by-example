/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalNull.Nodes
public import TopologyByExample.Forcing.Cichon.InternalNull.Table
public import TopologyByExample.Forcing.Cichon.Reflection.BitTable

/-!
# A real coding a sequence of binary trees

A fixed table assigns one bit test to each possible entry of a sequence
of binary trees. The resulting two-way coding applies to all internal
sequences and reals simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open ZFSet

/-- The tree number, the level and the word tested at that level. -/
abbrev Key := ℕ × (Σ n : ℕ, Fin n → Bool)

/-- A fixed choice of distinct coordinates for all tests. -/
def index : Key → ℕ := Classical.choose (exists_injective_nat _)

theorem index_injective : Function.Injective index :=
  Classical.choose_spec (exists_injective_nat _)

/-- A key interpreted as an entry of the membership relation. -/
def mark (p : Key) : ZFSet.{u} := pair (zfNat p.1) (node p.2.2)

theorem mark_injective : Function.Injective mark.{u} := by
  rintro ⟨k, n, v⟩ ⟨l, m, w⟩ h
  obtain ⟨ha, hb⟩ := pair_inj.mp h
  obtain rfl := zfNat_injective ha
  change node.{u} v = node w at hb
  have he := congrArg dom hb
  rw [dom_eq_of_isFunc (node_func v), dom_eq_of_isFunc (node_func w)] at he
  obtain rfl := zfNat_injective he
  obtain rfl := node_injective _ hb
  rfl

/-- The countable table for the two representations. -/
def chart : ZFSet.{u} := BitTable.table mark index

theorem chart_fixed : Fixed chart.{u} :=
  BitTable.fixed (fun _ => (Fixed.nat _).pair (node_fixed _)) _

/-- The sequence c has the same membership tests as the real z. -/
def Reads (c : ZFSet.{u}) (z : ℕ → ℕ) : Prop :=
  ∀ k n, ∀ v : Fin n → Bool, node v ∈ apply c (zfNat k) ↔ z (index (k, ⟨n, v⟩)) ≠ 0

variable {N : Set ZFSet.{u}} [TransitiveModel N] {c : ZFSet.{u}} {z : ℕ → ℕ}

theorem read_real (h : chart ∈ N) (hc : Family N c) : ∃ z, Inside N z ∧ Reads c z := by
  obtain ⟨d, hd, hr⟩ := hc.flatten
  obtain ⟨f, hf, he⟩ := BitTable.onto h index_injective hd
  obtain ⟨z, hz, hs⟩ := readsReal_inside hf
  exact ⟨z, hz, fun k n v => (hr _ (zfNat_mem_omega k) _ (node_binary v)).trans
    (he.read hs (k, ⟨n, v⟩))⟩

theorem read_sequence (h : chart ∈ N) (hz : Inside N z) : ∃ c, Family N c ∧ Reads c z := by
  obtain ⟨f, hf, hs⟩ := inside_iff.mp hz
  obtain ⟨d, hd, he⟩ := BitTable.total h mark_injective hf
  obtain ⟨c, hc, hr⟩ := inflate hd
  exact ⟨c, hc, fun k n v => (hr _ (zfNat_mem_omega k) _ (node_binary v)).trans
    (he.read hs (k, ⟨n, v⟩))⟩

end TopologyByExample.Forcing.Reflection.NullTrees
