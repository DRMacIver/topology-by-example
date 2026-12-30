/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterSelection

/-!
# Adjoining a family of ultrafilter limits to the natural numbers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting and extending an argument supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TipExtension

noncomputable section

variable {I : Type*} (U : I → Ultrafilter ℕ)

/-- Isolated nodes and one new point for each ultrafilter in a family. -/
inductive Space (_U : I → Ultrafilter ℕ) where
  /-- An isolated node. -/
  | node (n : ℕ)
  /-- The limit of the ultrafilter with index `i`. -/
  | tip (i : I)

local notation "X" => Space U
local notation "a" => @Space.node I U
local notation "b" => @Space.tip I U

instance : Nontrivial X := ⟨a 0, a 1, by simp⟩

/-- Each tip has basic neighbourhoods consisting of that tip and a large set of nodes. -/
instance : TopologicalSpace X where
  IsOpen W := ∀ i, b i ∈ W → a ⁻¹' W ∈ U i
  isOpen_univ _ _ := univ_mem
  isOpen_inter _ _ hv hw i h := inter_mem (hv i h.1) (hw i h.2)
  isOpen_sUnion S hs i h := by
    obtain ⟨W, hw, hi⟩ := mem_sUnion.mp h
    exact mem_of_superset (hs W hw i hi) (preimage_mono (subset_sUnion_of_mem hw))

variable {U}

theorem op {W : Set X} : IsOpen W ↔ ∀ i, b i ∈ W → a ⁻¹' W ∈ U i := Iff.rfl

theorem isolated (n : ℕ) : IsOpen ({a n} : Set X) :=
  op.mpr fun i hi ↦ by simp at hi

/-- A prescribed node part and tip part. -/
def block (U : I → Ultrafilter ℕ) (A : Set ℕ) (B : Set I) : Set (Space U) :=
  Space.node '' A ∪ Space.tip '' B

variable {A : Set ℕ} {B : Set I}

@[simp] theorem node_mem {n : ℕ} : a n ∈ block U A B ↔ n ∈ A := by simp [block]

@[simp] theorem tip_mem {i : I} : b i ∈ block U A B ↔ i ∈ B := by simp [block]

@[simp] theorem node_part : a ⁻¹' block U A B = A := by ext; simp

theorem open_block : IsOpen (block U A B) ↔ ∀ i ∈ B, A ∈ U i := by simp [op]

/-- All sets of tips are closed. -/
theorem tips_closed (B : Set I) : IsClosed (b '' B) := by
  rw [← isOpen_compl_iff]
  refine op.mpr fun i _ ↦ mem_of_superset (univ_mem : univ ∈ U i) ?_
  intro n _
  simp

theorem dense : Dense (range a) := by
  refine fun x ↦ mem_closure_iff.mpr fun W hw hx ↦ ?_
  cases x with
  | node n => exact ⟨_, hx, n, rfl⟩
  | tip i =>
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (op.mp hw i hx)
    exact ⟨_, hn, n, rfl⟩

instance : SeparableSpace X := ⟨range a, countable_range _, dense⟩

theorem t1 (hf : ∀ i, (U i : Filter ℕ) ≤ cofinite) : T1Space X := by
  constructor
  rintro (n | i)
  · rw [← isOpen_compl_iff]
    refine op.mpr fun i _ ↦ hf i ?_
    simp only [preimage_compl, mem_cofinite, compl_compl]
    exact (finite_singleton _).preimage (show Function.Injective a from
      fun _ _ he ↦ Space.node.inj he).injOn
  · simpa using tips_closed (U := U) {i}

open SingleUltrafilter

/-- The open subspace of all nodes and just one tip is a single ultrafilter space. -/
def chart (U : I → Ultrafilter ℕ) (i : I) (x : SingleUltrafilter (U i)) : Space U :=
  ((equivOption (U i)) x).elim (Space.tip i) Space.node

theorem embedding (i : I) : IsOpenEmbedding (chart U i) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ ?_ ?_
  · exact continuous_def.mpr fun W hw ↦ isOpen_iff.mpr fun h ↦ op.mp hw i h
  · intro x y he
    rcases eq_point_or_exists_nat x with rfl | ⟨n, rfl⟩ <;>
      rcases eq_point_or_exists_nat y with rfl | ⟨m, rfl⟩
    · rfl
    · exact nomatch (show b i = a m from he)
    · exact nomatch (show a n = b i from he)
    · exact congrArg _ (Space.node.inj he)
  · intro W hw
    refine op.mpr fun j hj ↦ ?_
    obtain ⟨x, hx, he⟩ := hj
    rcases eq_point_or_exists_nat x with rfl | ⟨n, rfl⟩
    · obtain rfl : i = j := Space.tip.inj he
      exact mem_of_superset (isOpen_iff.mp hw hx) fun n hn ↦ ⟨nat (U i) n, hn, rfl⟩
    · exact nomatch (show a n = b j from he)

end

end TopologyByExample.TipExtension
