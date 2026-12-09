/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PSets

/-!
# P-sets and clopen separation

Shared notions for the formalization, in `TopologyByExample.OpenProblems.Solutions.TbeOp0793`,
of the separately continuous function of V. Mykhaylyuk and R. Pol on the product of a Baire
space and a compact space with no point of joint continuity.

P-sets are the library's `TopologyByExample.SpecialPoints.IsPSet` (the neighbourhood filter
`𝓝ˢ A` is closed under countable intersections). We record:

* `isPSet_iff`: `A` is a P-set if and only if every countable intersection of open sets
  containing `A` contains an open set containing `A`;
* `isPSet_empty`, `isPSet_union`, `isPSet_inter_isClopen`: closure properties used below;
* `HasFSep`: two disjoint countable unions of clopen sets are separated by a clopen set (a
  weak form of the `F`-space property, all that the construction uses).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.SpecialPoints

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

variable {Z : Type*} [TopologicalSpace Z]

/-- A set `A` is a P-set if and only if every countable intersection of open sets containing
`A` contains an open set containing `A`. -/
theorem isPSet_iff {A : Set Z} :
    IsPSet A ↔ ∀ G : ℕ → Set Z, (∀ n, IsOpen (G n)) → (∀ n, A ⊆ G n) →
      ∃ U, IsOpen U ∧ A ⊆ U ∧ U ⊆ ⋂ n, G n := by
  constructor
  · intro hA G hG hAG
    let : CountableInterFilter (𝓝ˢ A) := hA
    have hmem : (⋂ n, G n) ∈ 𝓝ˢ A :=
      countable_iInter_mem.2 fun n => (hG n).mem_nhdsSet.2 (hAG n)
    exact mem_nhdsSet_iff_exists.1 hmem
  · intro h
    refine ⟨fun S hS hSA => ?_⟩
    rcases S.eq_empty_or_nonempty with rfl | hne
    · simp
    obtain ⟨f, rfl⟩ := hS.exists_eq_range hne
    have hO : ∀ n, ∃ O, IsOpen O ∧ A ⊆ O ∧ O ⊆ f n := fun n =>
      mem_nhdsSet_iff_exists.1 (hSA _ (mem_range_self n))
    choose O hOo hAO hOf using hO
    obtain ⟨U, hU, hAU, hUO⟩ := h O hOo hAO
    refine mem_nhdsSet_iff_exists.2 ⟨U, hU, hAU, fun x hx => ?_⟩
    rw [sInter_range]
    exact mem_iInter.2 fun n => hOf n (mem_iInter.1 (hUO hx) n)

/-- The empty set is a P-set. -/
theorem isPSet_empty : IsPSet (∅ : Set Z) :=
  isPSet_iff.2 fun _ _ _ => ⟨∅, isOpen_empty, subset_rfl, empty_subset _⟩

/-- The union of two P-sets is a P-set. -/
theorem isPSet_union {A B : Set Z} (hA : IsPSet A) (hB : IsPSet B) : IsPSet (A ∪ B) := by
  rw [isPSet_iff] at hA hB ⊢
  intro G hG hAB
  obtain ⟨U, hU, hAU, hUG⟩ := hA G hG fun n => subset_union_left.trans (hAB n)
  obtain ⟨V, hV, hBV, hVG⟩ := hB G hG fun n => subset_union_right.trans (hAB n)
  exact ⟨U ∪ V, hU.union hV, union_subset_union hAU hBV, union_subset hUG hVG⟩

/-- The intersection of a P-set with a clopen set is a P-set. -/
theorem isPSet_inter_isClopen {L C : Set Z} (hL : IsPSet L) (hC : IsClopen C) :
    IsPSet (L ∩ C) := by
  rw [isPSet_iff] at hL ⊢
  intro G hG hLG
  obtain ⟨U, hU, hLU, hUG⟩ := hL (fun n => G n ∪ Cᶜ)
    (fun n => (hG n).union hC.isClosed.isOpen_compl)
    (fun n x hx => by
      by_cases h : x ∈ C
      · exact Or.inl (hLG n ⟨hx, h⟩)
      · exact Or.inr h)
  refine ⟨U ∩ C, hU.inter hC.isOpen, fun x hx => ⟨hLU hx.1, hx.2⟩, fun x hx => ?_⟩
  refine mem_iInter.2 fun n => ?_
  rcases mem_iInter.1 (hUG hx.1) n with h | h
  · exact h
  · exact absurd hx.2 h

/-- A space has *clopen separation of countable clopen unions* if any two disjoint countable
unions of clopen sets are separated by a clopen set. -/
def HasFSep (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ U V : ℕ → Set Z, (∀ n, IsClopen (U n)) → (∀ n, IsClopen (V n)) →
    Disjoint (⋃ n, U n) (⋃ n, V n) →
    ∃ W, IsClopen W ∧ (⋃ n, U n) ⊆ W ∧ Disjoint W (⋃ n, V n)

end TopologyByExample.OpenProblems.Solutions.TbeOp0793
