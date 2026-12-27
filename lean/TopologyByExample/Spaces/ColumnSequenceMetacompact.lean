/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceCompactFamily
public import TopologyByExample.Theorems.Metacompactness

/-!
# Point-finite expansions of compact covers

An open expansion of order at most two suffices for the compact columns
and the compact convergent sequences. This gives metacompactness without
any boundedness hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences

open Set Filter Topology TopologicalSpace

/-- A compact cover with a point-finite open expansion gives metacompactness. -/
theorem metacompact_of_compact_cover {X J : Type} [TopologicalSpace X]
    (K W : J → Set X) (hc : ∀ i, IsCompact (K i)) (hs : ∀ x, ∃ i, x ∈ K i)
    (ho : ∀ i, IsOpen (W i) ∧ K i ⊆ W i) (hf : ∀ x, {i | x ∈ W i}.Finite) :
    MetacompactSpace X := by
  refine ⟨fun U hu hU ↦ ?_⟩
  have ht (i : J) : K i ⊆ ⋃ s : U, s.val := by rw [← sUnion_eq_iUnion, hU]; exact subset_univ _
  choose T hT using fun i ↦ (hc i).elim_finite_subcover Subtype.val (fun s ↦ hu _ s.property)
    (ht i)
  let F (i : J) := (fun s : U ↦ W i ∩ s.val) '' (T i : Set U)
  refine ⟨⋃ i, F i, ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_, ?_⟩
  · intro V hV
    obtain ⟨i, s, _, rfl⟩ := mem_iUnion.mp hV
    exact (ho i).1.inter (hu _ s.property)
  · obtain ⟨i, hi⟩ := hs x
    obtain ⟨s, hs, hx⟩ := mem_iUnion₂.mp (hT i hi)
    exact mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨i, s, hs, rfl⟩, (ho i).2 hi, hx⟩
  · have hF (i : J) (_ : i ∈ {i | x ∈ W i}) : (F i).Finite := (T i).finite_toSet.image _
    refine Finite.of_finite_image (((hf x).biUnion hF).subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨⟨V, hV⟩, hx, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hV
    refine mem_iUnion₂.mpr ⟨i, ?_, hi⟩
    obtain ⟨s, _, rfl⟩ := hi
    exact hx.1
  intro V hV
  obtain ⟨i, s, _, rfl⟩ := mem_iUnion.mp hV
  exact ⟨s.val, s.property, inter_subset_right⟩

namespace Data

open Space

variable {I : Type} (A : Data I)

/-- The private sequence converges to its tip. -/
theorem tendsto_term (i : I) : Tendsto (term i : ℕ → A.Space) atTop (𝓝 (tip i)) := by
  apply tendsto_nhds.mpr
  intro U hu hi
  obtain ⟨k, hk⟩ := tail_of_open hu hi
  exact (eventually_ge_atTop k).mono fun n hn ↦ hk (term_mem_tail.mpr ⟨rfl, hn⟩)

/-- A tip and all its private terms form a compact open set. -/
theorem compact_tail (i : I) : IsCompact (A.tail i 0) := by
  simpa [tail] using (A.tendsto_term i).isCompact_insert_range

/-- Every column sequence space is metacompact. -/
theorem metacompact : MetacompactSpace A.Space := by
  let K : ℕ ⊕ I → Set A.Space
    | .inl n => range (base n)
    | .inr i => A.tail i 0
  let W : ℕ ⊕ I → Set A.Space
    | .inl n => A.band n univ 0
    | .inr i => A.tail i 0
  refine metacompact_of_compact_cover K W ?_ ?_ ?_ ?_
  · rintro (n | i)
    · exact A.compact_family (.inl n)
    exact A.compact_tail i
  · intro x
    cases x with
    | base n x => exact ⟨.inl n, mem_range_self x⟩
    | tip i => exact ⟨.inr i, tip_mem_tail.mpr rfl⟩
    | term i n => exact ⟨.inr i, term_mem_tail.mpr ⟨rfl, Nat.zero_le n⟩⟩
  · rintro (n | i)
    · refine ⟨A.isOpen_band isOpen_univ _, ?_⟩
      rintro _ ⟨x, rfl⟩
      exact base_mem_band.mpr (mem_univ _)
    exact ⟨A.isOpen_tail _ _, Subset.rfl⟩
  intro p
  have hl : {n | p ∈ A.band n univ 0}.Subsingleton := by
    intro n hn m hm
    exact by_contra fun h ↦ disjoint_left.mp (A.disjoint_band_of_ne h univ univ 0 0) hn hm
  have hr : {i | p ∈ A.tail i 0}.Subsingleton := by
    intro i hi j hj
    exact by_contra fun h ↦ disjoint_left.mp (A.disjoint_tail h 0 0) hi hj
  refine ((hl.finite.image Sum.inl).union (hr.finite.image Sum.inr)).subset ?_
  rintro (n | i) h
  · exact Or.inl ⟨n, h, rfl⟩
  exact Or.inr ⟨i, h, rfl⟩

end Data

end TopologyByExample.ColumnSequences
