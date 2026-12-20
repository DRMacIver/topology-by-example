/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.TailFacts
public import TopologyByExample.Slices.Dispersion.CornerCover
import Mathlib.Tactic.TypeStar

/-!
# Subparacompactness on a countable closed cover

An open refinement of the induced cover on a closed subspace extends to a
refinement on the whole space preserving order one on that subspace. Combining
these sequences gives subparacompactness of the finite-support space and of its
products with compact Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Pilot

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

private theorem extend_refinement {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) {i : Z → X} (hi : IsClosedEmbedding i) {V : Set (Set Z)}
    (hv : OpenRefinement (preimage i '' U) V) :
    ∃ W, OpenRefinement U W ∧ ∀ z, {v ∈ V | z ∈ v}.Subsingleton →
      {w ∈ W | i z ∈ w}.Subsingleton := by
  have ext (v : V) : ∃ w : Set X, IsOpen w ∧ i ⁻¹' w = v.val ∧ ∃ u ∈ U, w ⊆ u := by
    obtain ⟨w, hw, he⟩ := hi.isInducing.isOpen_iff.mp (hv.isOpen _ v.property)
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hv.refines _ v.property
    exact ⟨w ∩ u, hw.inter (ho _ hu), by rw [preimage_inter, he, inter_eq_left.mpr hs],
      u, hu, inter_subset_right⟩
  choose w hw he hs using ext
  refine ⟨range w ∪ (fun u ↦ u \ range i) '' U, ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (⟨v, rfl⟩ | ⟨u, hu, rfl⟩)
    · exact hw v
    · exact (ho _ hu).sdiff hi.isClosed_range
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases h : x ∈ range i
    · obtain ⟨z, rfl⟩ := h
      obtain ⟨v, hm, hz⟩ := Refinements.member hv.cover z
      exact ⟨w ⟨v, hm⟩, Or.inl (mem_range_self _), show z ∈ i ⁻¹' w ⟨v, hm⟩ by
        rw [he]; exact hz⟩
    obtain ⟨u, hu, hx⟩ := Refinements.member hc x
    exact ⟨_, Or.inr (mem_image_of_mem _ hu), hx, h⟩
  · rintro _ (⟨v, rfl⟩ | ⟨u, hu, rfl⟩)
    · exact hs v
    · exact ⟨u, hu, sdiff_subset⟩
  · intro z hz
    have aux {t : Set X} (ht : t ∈ range w ∪ (fun u ↦ u \ range i) '' U) (hm : i z ∈ t) :
        ∃ v : V, z ∈ v.val ∧ w v = t := by
      rcases ht with ⟨v, rfl⟩ | ⟨u, _, rfl⟩
      · exact ⟨v, by rw [← he]; exact hm, rfl⟩
      exact (hm.2 (mem_range_self z)).elim
    rintro t ⟨ht, hm⟩ s ⟨hs, hn⟩
    obtain ⟨v, hv, rfl⟩ := aux ht hm
    obtain ⟨v', hv', rfl⟩ := aux hs hn
    exact congrArg w (Subtype.ext (hz ⟨v.property, hv⟩ ⟨v'.property, hv'⟩))

/-- Subparacompactness passes from any countable family of closed subspaces
covering the space to the whole space. -/
theorem subparacompact_of_closed_cover {M : ℕ → Type*} [∀ n, TopologicalSpace (M n)]
    (i : ∀ n, M n → X) (hi : ∀ n, IsClosedEmbedding (i n))
    (hc : ∀ x, ∃ n, x ∈ range (i n)) (hm : ∀ n, SubparacompactSpace (M n)) :
    SubparacompactSpace X := by
  constructor
  intro U ho hu
  choose V hv ho₁ using fun n ↦ (hm n).refineCover (preimage (i n) '' U)
    (by rintro _ ⟨u, h, rfl⟩; exact (ho _ h).preimage (hi n).continuous)
    (by rw [sUnion_image, ← preimage_sUnion, hu, preimage_univ])
  choose W hw he using fun n m ↦ extend_refinement ho hu (hi n) (hv n m)
  refine ⟨fun k ↦ W (Nat.unpair k).1 (Nat.unpair k).2, fun _ ↦ hw _ _, fun x ↦ ?_⟩
  obtain ⟨n, z, rfl⟩ := hc x
  obtain ⟨m, hm⟩ := ho₁ n z
  exact ⟨Nat.pair n m, by simpa using he n m z hm⟩

private theorem subparacompact_compact [CompactSpace X] [T2Space X] :
    SubparacompactSpace X := by
  constructor
  intro U ho hc
  rcases isEmpty_or_nonempty X with he | hne
  · exact ⟨fun _ ↦ U, fun _ ↦ ⟨ho, hc, fun u hu ↦ ⟨u, hu, Subset.rfl⟩⟩,
      fun x ↦ isEmptyElim x⟩
  let x := Classical.choice hne
  choose u hu hx using Refinements.member hc
  choose F hf hclosed hs using fun x ↦ exists_mem_nhds_isClosed_subset
    ((ho _ (hu x)).mem_nhds (hx x))
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
    (U := fun y ↦ interior (F y)) (fun _ ↦ isOpen_interior)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, mem_interior_iff_mem_nhds.mpr (hf y)⟩)
  obtain ⟨z, hz, _⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  have : Nonempty t := ⟨⟨z, hz⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat t
  apply PilotCorner.order_one_of_countable_closed ho hc (fun n ↦ F (e n))
    (fun _ ↦ hclosed _) _ (fun _ ↦ ⟨_, hu _, hs _⟩)
  intro y
  obtain ⟨w, hw, hy⟩ := mem_iUnion₂.mp (ht (mem_univ y))
  obtain ⟨n, hn⟩ := he ⟨w, hw⟩
  exact ⟨n, by rw [hn]; exact interior_subset hy⟩

end TopologyByExample.Pilot

namespace TopologyByExample.PilotTail

open Space

/-- The index zero stands for the vertex. Positive indices give the finite cubes. -/
def stage : ℕ → Set Space
  | 0 => {vertex}
  | n + 1 => pt '' E n

/-- All finite-support points occur in some stage. -/
theorem stage_cover (x : Space) : ∃ n, x ∈ stage n := by
  cases x with
  | vertex => exact ⟨0, rfl⟩
  | pt y =>
    obtain ⟨n, hn⟩ := exists_E y
    exact ⟨n+1, mem_image_of_mem _ hn⟩

/-- Every stage is closed in the enlarged space. -/
theorem isClosed_stage (n : ℕ) : IsClosed (stage n) := by
  cases n with
  | zero => exact isClosed_singleton
  | succ n => exact isOpen_compl_iff.mp (isOpen_tail n)

/-- Every stage carries its own compact topology. -/
theorem compact_stage (n : ℕ) : CompactSpace (stage n) :=
  isCompact_iff_compactSpace.mp (isClosed_stage n).isCompact

/-- Each individual stage is Hausdorff. -/
theorem t2_stage (n : ℕ) : T2Space (stage n) := by
  cases n with
  | zero => exact inferInstanceAs (T2Space ({vertex} : Set Space))
  | succ n => exact (isOpenEmbedding_pt.isEmbedding.homeomorphImage (E n)).t2Space

/-- The closed stages give subparacompactness. -/
theorem subparacompact : SubparacompactSpace Space := by
  refine Pilot.subparacompact_of_closed_cover (fun n ↦ (Subtype.val : stage n → Space))
    (fun n ↦ (isClosed_stage n).isClosedEmbedding_subtypeVal) ?_ ?_
  · intro x
    obtain ⟨n, hn⟩ := stage_cover x
    exact ⟨n, ⟨x, hn⟩, rfl⟩
  · intro n
    let := compact_stage n
    let := t2_stage n
    exact Pilot.subparacompact_compact

/-- Crossing the finite-support space with a compact Hausdorff space, in particular
a closed interval, still gives a subparacompact space. -/
theorem subparacompact_prod (K : Type*) [TopologicalSpace K] [CompactSpace K] [T2Space K] :
    SubparacompactSpace (Space × K) := by
  refine Pilot.subparacompact_of_closed_cover
    (fun n ↦ Prod.map (Subtype.val : stage n → Space) (id : K → K))
    (fun n ↦ (isClosed_stage n).isClosedEmbedding_subtypeVal.prodMap .id) ?_ ?_
  · rintro ⟨x, t⟩
    obtain ⟨n, hn⟩ := stage_cover x
    exact ⟨n, (⟨x, hn⟩, t), rfl⟩
  · intro n
    let := compact_stage n
    let := t2_stage n
    exact Pilot.subparacompact_compact

end TopologyByExample.PilotTail
