/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnGap
public import TopologyByExample.Spaces.TwoSidedGapExamples
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Disconnectedness

/-!
# Separation and countable extent after adjoining column limits

The new limits form a countable closed discrete set. They destroy countable
compactness while preserving the two closed ordinal sides, countable extent
and the obstruction to normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ColumnGap
namespace Data

variable (C : Data)

/-- The column limits form a closed subset. -/
theorem isClosed_tips : IsClosed (range C.tip) := by
  have h : (range C.tip)ᶜ = range C.old := by
    ext x
    cases x with
    | base p =>
      exact iff_of_true (by rintro ⟨n, e⟩; cases e) (mem_range_self p)
    | limit n =>
      exact iff_of_false (not_not.mpr (mem_range_self n)) (by rintro ⟨p, e⟩; cases e)
  rw [← isOpen_compl_iff, h]
  exact C.isOpenEmbedding_old.isOpen_range

/-- The column limits are discrete in their subspace topology. -/
theorem isDiscrete_tips : IsDiscrete (range C.tip) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  refine ⟨_, C.isOpen_tail n 0, subset_antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_insert _ _, mem_range_self _⟩)⟩
  rintro _ ⟨h, i, rfl⟩
  exact congrArg C.tip (C.tip_mem_tail.mp h)

/-- The column limits have no accumulation point. -/
theorem not_countablyCompactSpace : ¬ CountablyCompactSpace C.Space := by
  intro h
  have hi : (range C.tip).Infinite := infinite_range_of_injective fun _ _ e ↦ Space.limit.inj e
  obtain ⟨x, hx⟩ := limitPointCompact_of_countablyCompactSpace _ hi
  exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp
    ⟨C.isClosed_tips, C.isDiscrete_tips⟩ x hx

instance : LocallyCountableSpace C.Space where
  out x := by
    cases x with
    | base p =>
      obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out p
      exact ⟨_, C.isOpenEmbedding_old.image_mem_nhds.mpr hu, hc.image C.old⟩
    | limit n =>
      exact ⟨_, (C.isOpen_tail n 0).mem_nhds (mem_insert _ _),
        ((to_countable (Ici 0 : Set ℕ)).image (C.col n)).insert _⟩

instance : ScatteredSpace C.Space := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro S hs
  by_cases h : (C.old ⁻¹' S).Nonempty
  · obtain ⟨p, hp, U, hu, hi⟩ := ScatteredSpace.exists_isolated h
    refine ⟨C.old p, hp, _, C.isOpenEmbedding_old.image_mem_nhds.mpr hu, ?_⟩
    rintro _ ⟨⟨x, hx, rfl⟩, hxs⟩
    exact congrArg C.old (hi ⟨hx, hxs⟩)
  obtain ⟨x, hx⟩ := hs
  cases x with
  | base p => exact (h ⟨p, hx⟩).elim
  | limit n =>
    refine ⟨_, hx, _, (C.isOpen_tail n 0).mem_nhds (mem_insert _ _), ?_⟩
    rintro y ⟨hy | ⟨m, _, rfl⟩, hys⟩
    · exact hy
    exact (h ⟨_, hys⟩).elim

/-- The old space has countable extent and only countably many points are added. -/
theorem countableExtent (S : Set C.Space) (hs : ¬ S.Countable) :
    ∃ x, AccPt x (𝓟 S) := by
  have hp : ¬ (C.old ⁻¹' S).Countable := by
    intro hc
    apply hs
    apply ((hc.image C.old).union (countable_range C.tip)).mono
    rintro (p | n) h
    · exact .inl ⟨p, h, rfl⟩
    exact .inr ⟨n, rfl⟩
  obtain ⟨p, h⟩ := C.gap.countableExtent _ hp
  refine ⟨C.old p, C.isOpenEmbedding_old.accPt_comap_iff.mp ?_⟩
  rwa [comap_principal]

/-- The old open subspace already fails countable spread. -/
theorem not_countableSpread : ¬ CountableSpread C.Space :=
  fun _ ↦ C.gap.not_countableSpread (countableSpread_of_embedding C.isOpenEmbedding_old.isEmbedding)

/-- The two ordinal sides are still closed copies of ω₁. -/
theorem isClosedEmbedding_edge (s : Bool) : IsClosedEmbedding (C.old ∘ C.gap.edge s) := by
  refine ⟨C.isOpenEmbedding_old.isEmbedding.comp (C.gap.isClosedEmbedding_edge s).isEmbedding, ?_⟩
  rw [range_comp]
  refine C.isClosed_old_image (C.gap.isClosedEmbedding_edge s).isClosed_range fun n ↦ ?_
  apply finite_empty.subset
  rintro m ⟨a, h⟩
  cases h

/-- A closed ordinal side rules out the Lindelöf property. -/
theorem not_lindelofSpace : ¬ LindelofSpace C.Space :=
  fun _ ↦ OmegaOne.not_lindelofSpace (C.isClosedEmbedding_edge false).LindelofSpace

/-- Disjoint open neighbourhoods of the ordinal sides would separate
opposite tails in the original space. -/
theorem not_normalSpace : ¬ NormalSpace C.Space := by
  intro h
  have hd : Disjoint (range (C.old ∘ C.gap.edge false)) (range (C.old ∘ C.gap.edge true)) := by
    rw [disjoint_left]
    rintro _ ⟨a, rfl⟩ ⟨b, he⟩
    exact Bool.false_ne_true (TwoSidedGap.Data.Space.index.inj (Space.base.inj he.symm)).1
  obtain ⟨U, V, hu, hv, hU, hV, hd'⟩ := normal_separation
    (C.isClosedEmbedding_edge false).isClosed_range
    (C.isClosedEmbedding_edge true).isClosed_range hd
  exact C.gap.not_disjoint_tails hu.1 hv.1 (i := ⊥) (j := ⊥)
    (fun a _ ↦ hU ⟨a, rfl⟩) (fun a _ ↦ hV ⟨a, rfl⟩)
    (disjoint_left.mpr fun _ h₁ h₂ ↦ disjoint_left.mp hd' h₁ h₂)

end Data
end TopologyByExample.ColumnGap
