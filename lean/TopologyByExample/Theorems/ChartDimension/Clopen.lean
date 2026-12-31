/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Local
import TopologyByExample.Theorems.ConnectedCuts.ClopenPartition

/-!
# Assembling the second partition from clopen neighbourhoods

On a Lindelöf space a clopen refinement of a two-element cover can
be disjointified. Near the exceptional fibres clopen refinements
come from a zero-dimensional range of depth coordinates. Away from
them they come from the countable horizontal projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

open TopologicalSpace

variable {X J : Type*} [TopologicalSpace X] [TopologicalSpace J] {p : X → J} {q : X → ℝ}

/-- Disjointify a countable clopen refinement of the two complements
and group the pieces into a single clopen separation. -/
theorem clopen_of_cover [LindelofSpace X] {A B : Set X}
    (h : ∀ x, ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ (Disjoint U A ∨ Disjoint U B)) :
    ∃ W : Set X, IsClopen W ∧ A ⊆ W ∧ B ⊆ Wᶜ := by
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨∅, isClopen_empty, fun x ↦ isEmptyElim x, fun x ↦ isEmptyElim x⟩
  | inr he =>
    choose V hv hx hd using h
    obtain ⟨S, hs, hc⟩ := isLindelof_univ.elim_countable_subcover V (fun i ↦ (hv i).isOpen)
      (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
    obtain ⟨a, ha⟩ := countable_iff_exists_subset_range.mp hs
    let U := V ∘ a
    have ho (n : ℕ) := (ConnectedCuts.disjointed_clopen (U := U) (fun i ↦ hv (a i)) n).isOpen
    have hu (x : X) : ∃ n, x ∈ disjointed U n := by
      rw [← mem_iUnion, iUnion_disjointed]
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc (mem_univ x))
      obtain ⟨n, rfl⟩ := ha hi
      exact mem_iUnion.mpr ⟨n, hxi⟩
    let W := ⋃ n, ⋃ (_ : Disjoint (U n) B), disjointed U n
    refine ⟨W, ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
      isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ho n⟩, ?_, ?_⟩
    · intro x hw
      obtain ⟨i, hi⟩ := hu x
      refine mem_of_superset ((ho i).mem_nhds hi) fun y hy hy' ↦ ?_
      obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp hy'
      rcases eq_or_ne i j with rfl | hn
      · exact hw (mem_iUnion₂.mpr ⟨_, hj, hi⟩)
      exact disjoint_left.mp (disjoint_disjointed U hn) hy hj'
    · intro x hxa
      obtain ⟨n, hn⟩ := hu x
      exact mem_iUnion₂.mpr ⟨n, (hd (a n)).resolve_left fun h' ↦ disjoint_left.mp h'
        (disjointed_subset U n hn) hxa, hn⟩
    intro x hxb hxw
    obtain ⟨n, hn, hx'⟩ := mem_iUnion₂.mp hxw
    exact disjoint_left.mp hn (disjointed_subset U n hx') hxb

private theorem horizontal {i : J → ℝ} (hi : IsEmbedding i) (hp : Continuous p)
    (hc : (range p).Countable) {x : X} {A : Set X} (ha : p x ∉ closure (p '' A)) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ Disjoint U A := by
  have := hi.t1Space
  let f (x : X) : range p := ⟨p x, mem_range_self x⟩
  have hf : Continuous f := hp.subtype_mk _
  have hd : CoveringDimLe (range p) 0 := by
    apply zero_of_dense_compl (hi.comp IsEmbedding.subtypeVal)
    exact ((hc.image i).dense_compl ℝ).mono
      (compl_subset_compl.mpr (by rintro _ ⟨y, rfl⟩; exact mem_image_of_mem i y.property))
  obtain ⟨W, hw, hx, hs⟩ := split_zero hd (isClosed_singleton (x := f x))
    ((isClosed_closure (s := p '' A)).preimage continuous_subtypeVal)
    (disjoint_singleton_left.mpr ha)
  exact ⟨f ⁻¹' W, hw.preimage hf, hx (mem_singleton _), disjoint_left.mpr fun y hy hy' ↦
    hs (show f y ∈ Subtype.val ⁻¹' closure (p '' A) from
      subset_closure (mem_image_of_mem p hy')) hy⟩

variable [RegularSpace X] [T1Space X]

/-- On a countable union of fibres, two closed sets can be separated
by a clopen set provided every common point of their traces has an
inverse image with a neighbourhood missing a dense set of depths. -/
theorem clopen_of_slices {i : J → ℝ} (hi : IsEmbedding i)
    (hp : Continuous p) (hc : (range p).Countable) (hq : Coordinate p q)
    {V : Set X} (hv : IsOpen V) (hd : Dense (q '' V)ᶜ)
    {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) (hab : Disjoint A B)
    (ht : p ⁻¹' (closure (p '' A) ∩ closure (p '' B)) ⊆ V) :
    ∃ W : Set X, IsClopen W ∧ A ⊆ W ∧ B ⊆ Wᶜ := by
  have := coordinate_lindelof hq hc
  have := hi.t1Space
  apply clopen_of_cover
  intro x
  by_cases hx : x ∈ V
  · have step (U : Set X) (hu : IsClosed U) (hxu : x ∉ U) :
        ∃ W, IsClopen W ∧ x ∈ W ∧ Disjoint W U := by
      obtain ⟨W, hw, hx', hs⟩ := clopen_inside
        ((hv.inter hu.isOpen_compl).mem_nhds (show x ∈ V ∩ Uᶜ from ⟨hx, hxu⟩))
        (fun S hS _ ↦ by
          have hr := hc.mono (range_comp_subset_range (Subtype.val : S → X) p)
          have := coordinate_lindelof (hq.restrict S) hr
          apply zero_of_countable_range (hp.comp continuous_subtypeVal) hr (hq.restrict S)
          exact hd.mono (compl_subset_compl.mpr (by
            rintro _ ⟨z, rfl⟩
            exact mem_image_of_mem q (hS z.property).1)))
      exact ⟨W, hw, hx', disjoint_left.mpr fun _ h' ↦ (hs h').2⟩
    by_cases h : x ∈ A
    · obtain ⟨W, hw, hx', hs⟩ := step B hb (disjoint_left.mp hab h)
      exact ⟨W, hw, hx', Or.inr hs⟩
    obtain ⟨W, hw, hx', hs⟩ := step A ha h
    exact ⟨W, hw, hx', Or.inl hs⟩
  by_cases hn : p x ∈ closure (p '' A)
  · obtain ⟨W, hw, hx', hs⟩ := horizontal hi hp hc
      (show p x ∉ closure (p '' B) from fun h ↦ hx (ht ⟨hn, h⟩))
    exact ⟨W, hw, hx', Or.inr hs⟩
  obtain ⟨W, hw, hx', hs⟩ := horizontal hi hp hc hn
  exact ⟨W, hw, hx', Or.inl hs⟩

end TopologyByExample.ChartDimension
