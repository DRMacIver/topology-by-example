/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupSingular

/-!
# Combining uncountably many blocks

On a common neighbourhood of the identity, each point belongs to all
but countably many of the thinned root neighbourhoods. Disjoint
charges still control point-countability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal OrdinalFunction

variable {G I J M : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  {p : Presentation G I} {U : J → Set G} {C : M → Set J}

theorem union_marks (b : ∀ m, Block p U (C m))
    (hd : Pairwise fun m n ↦ Disjoint (b m).used (b n).used) :
    Marks (fun j ↦ ⋃ m, (b m).mark j) := by
  let L (j) := ⋃ m, (b m).cost j
  have hl : Pairwise fun j k ↦ Disjoint (L j) (L k) := by
    intro j k hjk
    apply disjoint_left.mpr
    intro i hi hi'
    obtain ⟨m, hm⟩ := mem_iUnion.mp hi
    obtain ⟨n, hn⟩ := mem_iUnion.mp hi'
    by_cases h : m = n
    · subst n
      exact disjoint_left.mp ((b m).apart hjk) hm hn
    exact disjoint_left.mp (hd h) ((b m).cost_subset j hm) ((b n).cost_subset k hn)
  refine ⟨fun j ↦ isOpen_iUnion (fun m ↦ (b m).opened j), ?_⟩
  intro x
  apply charged_countable (p := p) x L hl
  intro j hj hn
  obtain ⟨m, hm⟩ := mem_iUnion.mp hj
  exact (b m).charged j x hm (hn.mono_left (subset_iUnion (fun t ↦ (b t).cost j) m))

/-- Use local intersection when the blocks are indexed by the uncountable cofinality. -/
theorem combine (h : SigmaEmbedding G) {θ : Cardinal.{0}} (hr : θ.IsRegular)
    (ho : ℵ₀ < θ) (hm : θ ≤ #M) (b : ∀ m, Block p U (C m))
    (hd : Pairwise fun m n ↦ Disjoint (b m).used (b n).used)
    (he : ∀ j, #{m | j ∉ C m} < θ) : LocallyMarked U := by
  let V (m : M) := (step (b m).root 0).val
  obtain ⟨T, -, ht, W, hw, hW⟩ :=
    h.local_intersection hr ho (S := (univ : Set M)) (by rwa [mk_univ])
      1 V (fun m ↦ (step (b m).root 0).property)
  refine ⟨_, union_marks b hd, W, hw, ?_⟩
  intro x hx j
  have hgood : ∃ m ∈ T, j ∈ C m ∧ x ∈ V m := by
    by_contra hn
    have hs : T ⊆ {m | j ∉ C m} ∪ {m ∈ T | x ∉ V m} := by
      intro m hmt
      by_cases hj : j ∈ C m
      · exact Or.inr ⟨hmt, fun hm' ↦ hn ⟨m, hmt, hj, hm'⟩⟩
      exact Or.inl hj
    exact (((mk_le_mk_of_subset hs).trans (mk_union_le _ _)).trans_lt
      (add_lt_of_lt ho.le (he j) ((hW x hx).le_aleph0.trans_lt ho))).not_ge ht
  obtain ⟨m, -, hj, hm'⟩ := hgood
  obtain ⟨y, hy, hy'⟩ := (b m).local_reach x hm' j hj
  exact ⟨y, hy, mem_iUnion.mpr ⟨m, hy'⟩⟩

end TopologyByExample.SigmaGroup
