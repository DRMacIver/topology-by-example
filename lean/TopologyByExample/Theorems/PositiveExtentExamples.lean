/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableExtentRemainders
public import TopologyByExample.Theorems.AlexandroffCountablyMetacompact
public import TopologyByExample.Theorems.DeletedTychonoffCountablyMetacompact
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.LongRay

/-!
# Countable extent of four spaces with countably compact parts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology OnePoint
namespace TopologyByExample

/-- The open long ray is a countable union of countably compact closed tails. -/
theorem OpenLongRay.countableExtent :
    ∀ s : Set OpenLongRay, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_of_countable_countablyCompact_cover (fun n ↦ Ici (r n))
    (fun n ↦ isCountablyCompact_Ici (r n))
  apply eq_univ_of_forall
  intro x
  obtain ⟨n, hn⟩ := exists_r_lt x
  exact mem_iUnion.mpr ⟨n, hn.le⟩

/-- The initial Franklin–Rajagopalan space has countable extent in ZFC. -/
theorem FranklinRajagopalanInitial.countableExtent :
    ∀ s : Set FranklinRajagopalanInitial, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_of_countablyCompact_of_lindelof_compl (K := range indexPoint)
  · rw [← image_univ]
    exact (isCountablyCompact_univ_iff.2 inferInstance).image
      isClosedEmbedding_indexPoint.continuous
  · apply Set.Countable.isLindelof
    apply (countable_range natPoint).mono
    intro x hx
    rcases natPoint_or_indexPoint x with ⟨n, rfl⟩ | ⟨a, rfl⟩
    · exact mem_range_self n
    · exact (hx (mem_range_self a)).elim

/-- The Alexandroff plank has a countably compact bottom edge and sigma-compact complement. -/
theorem AlexandroffPlank.countableExtent :
    ∀ s : Set AlexandroffPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_of_countablyCompact_of_lindelof_compl
    (K := bottom) _ isSigmaCompact_compl_bottom.isLindelof
  have he : bottom = (fun x : OmegaOne ↦ col x zero) '' univ := by
    ext z
    constructor
    · rintro ⟨hy, hx⟩
      obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hx
      refine ⟨x, mem_univ _, ?_⟩
      rw [← ofP_toP z]
      exact congrArg ofP (Prod.ext hx hy.symm)
    · rintro ⟨x, _, rfl⟩
      exact ⟨rfl, coe_ne_infty x⟩
  rw [he]
  exact CountablyCompactSpace.isCountablyCompact_univ.image
    isClosedEmbedding_bottom.continuous

/-- The deleted Tychonoff plank has a countably compact top edge and Lindelöf complement. -/
theorem DeletedTychonoffPlank.countableExtent :
    ∀ s : Set DeletedTychonoffPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  let O := range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2)
  apply countableExtent_of_countablyCompact_of_lindelof_compl (K := Oᶜ)
  · rw [show Oᶜ = range (fun x : OmegaOne ↦ mkCoe x ∞) from compl_range_rows,
      ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image (continuous_mkCoe_left ∞)
  · rw [compl_compl]
    change IsLindelof (range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2))
    rw [← image_univ]
    exact isLindelof_univ.image isOpenEmbedding_rows.continuous

end TopologyByExample
