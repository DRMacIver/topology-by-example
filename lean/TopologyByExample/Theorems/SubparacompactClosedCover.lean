/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements

/-!
# Countable closed covers by subparacompact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ClosedRefinements

noncomputable section

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)}

/-- Extend a relative open set to an ambient member subordinate to the
original cover, keeping its trace exactly. -/
private theorem lift_member (ho : ∀ u ∈ U, IsOpen u) (C : Set X) (s : Set C)
    (hs : IsOpen s) (hr : ∃ v ∈ Set.preimage (Subtype.val : C → X) '' U, s ⊆ v) :
    ∃ w : Set X, IsOpen w ∧ (∃ u ∈ U, w ⊆ u) ∧ Subtype.val ⁻¹' w = s := by
  obtain ⟨_, ⟨u, hu, rfl⟩, hsu⟩ := hr
  obtain ⟨v, hv, rfl⟩ := isOpen_induced_iff.mp hs
  exact ⟨v ∩ u, hv.inter (ho _ hu), ⟨u, hu, inter_subset_right⟩,
    (preimage_inter).trans (inter_eq_self_of_subset_left hsu)⟩

/-- A closed subspace supplies a sequence of ambient refinements which
eventually attains order one at each of its points. -/
private theorem on_piece (ho : ∀ u ∈ U, IsOpen u) (hcov : ⋃₀ U = univ)
    {C : Set X} (hc : IsClosed C) (h : SubparacompactSpace C) :
    ∃ V : ℕ → Set (Set X), (∀ n, OpenRefinement U (V n)) ∧
      ∀ x ∈ C, ∃ n, {v ∈ V n | x ∈ v}.Subsingleton := by
  let F := Set.preimage (Subtype.val : C → X) '' U
  have hF : ⋃₀ F = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (show x.val ∈ ⋃₀ U by rw [hcov]; trivial)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, hxu⟩
  have hoF : ∀ v ∈ F, IsOpen v := by
    rintro _ ⟨u, hu, rfl⟩
    exact (ho _ hu).preimage continuous_subtypeVal
  obtain ⟨W, hW, good⟩ := h.refineCover _ hoF hF
  choose G hg hr ht using fun n (s : W n) ↦
    lift_member ho C s.val ((hW n).isOpen _ s.property) ((hW n).refines _ s.property)
  let E := (fun u : Set X ↦ u \ C) '' U
  refine ⟨fun n ↦ range (G n) ∪ E, fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (⟨s, rfl⟩ | ⟨u, hu, rfl⟩)
    · exact hg n s
    · exact (ho _ hu).sdiff hc
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ C
    · obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp
        (show (⟨x, hx⟩ : C) ∈ ⋃₀ W n from (hW n).cover.symm ▸ mem_univ _)
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self (⟨s, hs⟩ : W n)),
        show (⟨x, hx⟩ : C) ∈ Subtype.val ⁻¹' G n ⟨s, hs⟩ by rw [ht]; exact hxs⟩
    · obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hcov]; trivial)
      exact mem_sUnion.mpr ⟨_, Or.inr ⟨u, hu, rfl⟩, hxu, hx⟩
  · rintro _ (⟨s, rfl⟩ | ⟨u, hu, rfl⟩)
    · exact hr n s
    · exact ⟨u, hu, sdiff_subset⟩
  intro x hx
  obtain ⟨n, hn⟩ := good ⟨x, hx⟩
  have rep {v : Set X} (hv : v ∈ range (G n) ∪ E) (h : x ∈ v) :
      ∃ s : W n, (⟨x, hx⟩ : C) ∈ s.val ∧ G n s = v := by
    rcases hv with ⟨s, rfl⟩ | ⟨u, _, rfl⟩
    · exact ⟨s, by rw [← ht n s]; exact h, rfl⟩
    · exact (h.2 hx).elim
  refine ⟨n, ?_⟩
  rintro v ⟨hv, h⟩ w ⟨hw, k⟩
  obtain ⟨s, hs, rfl⟩ := rep hv h
  obtain ⟨t, ht, rfl⟩ := rep hw k
  exact congrArg (G n) (Subtype.ext (hn ⟨s.property, hs⟩ ⟨t.property, ht⟩))

/-- A countable closed cover suffices for subparacompactness without any
separation hypothesis. -/
theorem countable_closed_cover (C : ℕ → Set X) (hc : ∀ n, IsClosed (C n))
    (hcover : ⋃ n, C n = univ) (hp : ∀ n, SubparacompactSpace (C n)) :
    SubparacompactSpace X := by
  refine ⟨fun U ho hcov ↦ ?_⟩
  choose V hr hg using fun i ↦ on_piece ho hcov (hc i) (hp i)
  refine ⟨fun n ↦ V n.unpair.1 n.unpair.2, fun n ↦ hr _ _, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ n, C n by rw [hcover]; trivial)
  obtain ⟨k, hk⟩ := hg i x hi
  exact ⟨Nat.pair i k, by simpa only [Nat.unpair_pair] using hk⟩

end

end TopologyByExample.ClosedRefinements
