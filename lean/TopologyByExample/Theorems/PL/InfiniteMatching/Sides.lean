/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.InfiniteMatching.Incidence
import TopologyByExample.Theorems.PL.Matching.Hall

/-!
# Hall tests on finite restrictions

Partition the faces into the two sizes of each parity in dimension three.
A test passes if the vertex links on the tested faces and their neighbours
are spherical. No rank bound elsewhere is needed for the finite test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.InfiniteMatching

open Matching

variable {V : Type*} {K : PreAbstractSimplicialComplex V} {s t : Finset V} {i : ℕ}

/-- The two ranks of a fixed parity, starting at rank one or two. -/
def side (K : PreAbstractSimplicialComplex V) (i : ℕ) : Set (Finset V) :=
  {s | s ∈ K ∧ (#s = i ∨ #s = i + 2)}

/-- Adjacency by a cover, in either orientation. -/
def Adj (s t : Finset V) : Prop := s ⋖ t ∨ t ⋖ s

theorem Adj.symm (h : Adj s t) : Adj t s := Or.symm h

variable [Finite V] [DecidableEq V] {A B C D U : Finset (Finset V)}

/-- Finite Hall tests restricted to families with spherical links along the test. -/
def TestBound (K : PreAbstractSimplicialComplex V) (i j : ℕ) : Prop :=
  ∀ U W : Finset (Finset V), ↑U ⊆ side K i → ↑W ⊆ side K j → Regular K U → Regular K W →
    (∀ a ∈ U, ∀ b ∈ side K j, Adj a b → b ∈ W) → #U ≤ #W

omit [DecidableEq V] in
private theorem in_side {k : ℕ} (h : s ∈ cells K k) (hk : k = i ∨ k = i + 2) :
    s ∈ side K i :=
  ⟨(mem_cells.mp h).1, (mem_cells.mp h).2.symm ▸ hk⟩

omit [DecidableEq V] in
private theorem consecutive (hs : s ∈ cells K i) (ht : t ∈ cells K (i + 1))
    (hst : s ⊆ t) : Adj s t := by
  classical
  left
  rw [covBy_iff_card_sdiff_eq_one, card_sdiff_of_subset hst, (mem_cells.mp hs).2,
    (mem_cells.mp ht).2]
  exact ⟨hst, Nat.add_sub_cancel_left _ _⟩

private theorem split_side (h : ↑U ⊆ side K i) :
    #U = #(U ∩ cells K i) + #(U ∩ cells K (i + 2)) := by
  have hd := disjoint_cells (K := K) (show i ≠ i + 2 by omega)
  have hs : U ⊆ cells K i ∪ cells K (i + 2) := by
    intro s hs
    obtain ⟨hsK, he⟩ := h hs
    rw [mem_union, mem_cells, mem_cells, ← and_or_left]
    exact ⟨hsK, he⟩
  rw [← card_union_of_disjoint (hd.mono inter_subset_right inter_subset_right),
    ← inter_union_distrib_left, inter_eq_left.mpr hs]

private theorem forward (hA' : Regular K A) (hB' : Regular K B)
    (hA : A ⊆ cells K 1) (hB : B ⊆ cells K 3) (hC : C ⊆ cells K 2) (hD : D ⊆ cells K 4)
    (hAC : ∀ a ∈ A, ∀ c ∈ cells K 2, a ⊆ c → c ∈ C)
    (hBC : ∀ b ∈ B, ∀ c ∈ cells K 2, c ⊆ b → c ∈ C)
    (hBD : ∀ b ∈ B, ∀ d ∈ cells K 4, b ⊆ d → d ∈ D) :
    #A + #B ≤ #C + #D := by
  have := forward_edges hA' hB' hA hB hC hAC hBC
  have := forward_tetrahedra hB' hB hD hBD
  omega

private theorem reverse (hA' : Regular K A) (hB' : Regular K B)
    (hA : A ⊆ cells K 1) (hB : B ⊆ cells K 3) (hC : C ⊆ cells K 2) (hD : D ⊆ cells K 4)
    (hCA : ∀ c ∈ C, ∀ a ∈ cells K 1, a ⊆ c → a ∈ A)
    (hCB : ∀ c ∈ C, ∀ b ∈ cells K 3, c ⊆ b → b ∈ B)
    (hDB : ∀ d ∈ D, ∀ b ∈ cells K 3, b ⊆ d → b ∈ B) :
    #C + #D ≤ #A + #B := by
  have := reverse_edges hA' hA hB hC hCA hCB
  have := reverse_tetrahedra hB' hB hD hDB
  omega

/-- Hall tests starting from vertices and triangles. -/
theorem test_vertices_triangles (K : PreAbstractSimplicialComplex V) : TestBound K 1 2 := by
  intro U W hU hW hreg _ h
  rw [split_side hU, split_side hW]
  refine forward (hreg.mono inter_subset_left) (hreg.mono inter_subset_left)
    inter_subset_right inter_subset_right inter_subset_right inter_subset_right ?_ ?_ ?_
  · intro a ha c hc hac
    obtain ⟨haU, ha1⟩ := mem_inter.mp ha
    exact mem_inter.mpr ⟨h a haU c (in_side hc (.inl rfl)) (consecutive ha1 hc hac), hc⟩
  · intro b hb c hc hcb
    obtain ⟨hbU, hb3⟩ := mem_inter.mp hb
    exact mem_inter.mpr ⟨h b hbU c (in_side hc (.inl rfl)) (consecutive hc hb3 hcb).symm, hc⟩
  · intro b hb d hd hbd
    obtain ⟨hbU, hb3⟩ := mem_inter.mp hb
    exact mem_inter.mpr ⟨h b hbU d (in_side hd (.inr rfl)) (consecutive hb3 hd hbd), hd⟩

/-- Hall tests starting from edges and tetrahedra. -/
theorem test_edges_tetrahedra (K : PreAbstractSimplicialComplex V) : TestBound K 2 1 := by
  intro U W hU hW _ hreg h
  rw [split_side hU, split_side hW]
  refine reverse (hreg.mono inter_subset_left) (hreg.mono inter_subset_left)
    inter_subset_right inter_subset_right inter_subset_right inter_subset_right ?_ ?_ ?_
  · intro c hc a ha hac
    obtain ⟨hcU, hc2⟩ := mem_inter.mp hc
    exact mem_inter.mpr ⟨h c hcU a (in_side ha (.inl rfl)) (consecutive ha hc2 hac).symm, ha⟩
  · intro c hc b hb hcb
    obtain ⟨hcU, hc2⟩ := mem_inter.mp hc
    exact mem_inter.mpr ⟨h c hcU b (in_side hb (.inr rfl)) (consecutive hc2 hb hcb), hb⟩
  · intro d hd b hb hbd
    obtain ⟨hdU, hd4⟩ := mem_inter.mp hd
    exact mem_inter.mpr ⟨h d hdU b (in_side hb (.inr rfl)) (consecutive hb hd4 hbd).symm, hb⟩

end TopologyByExample.PL.InfiniteMatching
