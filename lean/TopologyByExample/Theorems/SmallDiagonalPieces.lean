/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Testing small diagonals on complementary subspaces

A closed Gδ and its complement suffice. Use closed pieces in the
complement so that closures of the pairs stay in the intended piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

private theorem on_subspace {D : Set X} (hd : IsClosed D) (h : SmallDiagonal D) :
    On ((D ×ˢ D) ∩ (diagonal X)ᶜ) := by
  refine ((iff_on.mp h).image hd.isClosedEmbedding_subtypeVal).mono ?_
  rintro ⟨x, y⟩ ⟨⟨hx, hy⟩, hn⟩
  exact ⟨(⟨x, hx⟩, ⟨y, hy⟩), fun he ↦ hn (congrArg Subtype.val he), rfl⟩

private theorem on_split {F K : Set X} (hf : IsClosed F) (hk : IsClosed K)
    (h : SmallDiagonal F) (k : SmallDiagonal K) (hd : K ⊆ Fᶜ) :
    On (((F ∪ K) ×ˢ (F ∪ K)) ∩ (diagonal X)ᶜ) := by
  have hfk : On (F ×ˢ K) := On.of_closed (hf.prod hk)
    fun ⟨x, y⟩ hp he ↦ hd hp.2 (show y ∈ F from (show x = y from he) ▸ hp.1)
  have hkf : On (K ×ˢ F) := On.of_closed (hk.prod hf)
    fun ⟨x, y⟩ hp he ↦ hd hp.1 (show x ∈ F from (show y = x from Eq.symm he) ▸ hp.2)
  refine (((on_subspace hf h).union hfk).union (hkf.union (on_subspace hk k))).mono ?_
  rintro ⟨x, y⟩ ⟨⟨hx | hx, hy | hy⟩, hn⟩
  · exact .inl (.inl ⟨⟨hx, hy⟩, hn⟩)
  · exact .inl (.inr ⟨hx, hy⟩)
  · exact .inr (.inl ⟨hx, hy⟩)
  · exact .inr (.inr ⟨⟨hx, hy⟩, hn⟩)

/-- A closed Gδ set and its complement suffice to test smallness of the diagonal. -/
theorem of_closed_gdelta {F : Set X} (hf : IsClosed F) (hg : IsGδ F)
    (h : SmallDiagonal F) (hc : SmallDiagonal (↥(Fᶜ : Set X))) : SmallDiagonal X := by
  obtain ⟨V, ho, he⟩ := hg.eq_iInter_nat
  let K (i : ℕ × ℕ) := (V i.1)ᶜ ∪ (V i.2)ᶜ
  have hs (n : ℕ) : (V n)ᶜ ⊆ Fᶜ := compl_subset_compl.mpr (he.subset.trans (iInter_subset _ n))
  have hd (i : ℕ × ℕ) : K i ⊆ Fᶜ := union_subset (hs _) (hs _)
  have hK (i : ℕ × ℕ) : SmallDiagonal (K i) :=
    of_injective (continuous_inclusion (hd i)) (Set.inclusion_injective _) hc
  have hk (i : ℕ × ℕ) : IsClosed (K i) :=
    (ho _).isClosed_compl.union (ho _).isClosed_compl
  refine iff_on.mpr ((On.biUnion (to_countable (univ : Set (ℕ × ℕ)))
    (fun i _ ↦ on_split hf (hk i) h (hK i) (hd i))).mono ?_)
  have hex (x : X) : ∃ n, x ∈ F ∨ x ∉ V n := by
    by_cases hx : x ∈ F
    · exact ⟨0, .inl hx⟩
    rw [he, mem_iInter, not_forall] at hx
    obtain ⟨n, hn⟩ := hx
    exact ⟨n, .inr hn⟩
  rintro ⟨x, y⟩ hn
  obtain ⟨n, hn'⟩ := hex x
  obtain ⟨m, hm⟩ := hex y
  exact mem_iUnion₂.mpr ⟨(n, m), trivial, ⟨hn'.imp_right Or.inl, hm.imp_right Or.inr⟩, hn⟩

end TopologyByExample.SmallDiagonal
