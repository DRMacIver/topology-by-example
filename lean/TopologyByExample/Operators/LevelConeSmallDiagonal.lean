/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LevelConeTransfers
public import TopologyByExample.Theorems.RegularDiagonalProducts
public import TopologyByExample.Theorems.SmallDiagonalProducts
import TopologyByExample.Theorems.RegularDiagonalCriteria
import TopologyByExample.Theorems.DiagonalPowers
import TopologyByExample.Theorems.SmallDiagonalPoint

/-!
# Extending diagonal properties across a cone apex

The apex is a regular Gδ point. It suffices to check the open product to
decide countable closed pseudocharacter, the Gδ diagonal property and
the small diagonal property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LevelCone

open LevelledSpace

variable {L X : Type*} [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X]

/-- The closures of the tails intersect in just the apex. -/
theorem apex_isRegularGDelta : IsRegularGDelta ({apex} : Set (LevelCone L X)) := by
  refine ⟨range (tail L X), countable_range _, forall_mem_range.mpr fun n ↦
    ⟨isOpen_tail n, singleton_subset_iff.mpr (apex_mem_tail n)⟩, Subset.antisymm ?_ ?_⟩
  · intro y hy
    cases y with
    | apex => rfl
    | of q =>
      obtain ⟨U, hu, _, V, hv, hc, hd⟩ := exists_nhds_apex q
      obtain ⟨n, _, hn⟩ := hasBasis_nhds_apex.mem_iff.mp hv
      have hq : of q ∈ closure (tail L X n) := mem_iInter₂.mp hy _ (mem_range_self n)
      exact (disjoint_left.mp hd (mem_of_mem_nhds hu) (closure_minimal hn hc hq)).elim
  refine singleton_subset_iff.mpr (mem_iInter₂.mpr ?_)
  rintro _ ⟨n, rfl⟩
  exact subset_closure (apex_mem_tail n)

variable [T25Space L] [SecondCountableTopology L]

omit [LevelledSpace L] in
private theorem levels_regular : RegularGDeltaDiagonal L :=
  RegularGDeltaDiagonal.of_deleted (HereditarilyLindelofSpace.isLindelof _)

/-- A level cone has countable closed pseudocharacter exactly when its base does. -/
theorem countableClosedPseudocharacter_iff :
    CountableClosedPseudocharacter (LevelCone L X) ↔ CountableClosedPseudocharacter X := by
  have hi := isClosedEmbedding_slice (X := X) (Classical.arbitrary L)
  exact ⟨fun h ↦ h.of_injective hi.continuous hi.injective, fun h ↦
    .of_open_extension isOpenEmbedding_of range_of apex_isRegularGDelta
      (h.prod levels_regular.closedPoints)⟩

/-- A level cone has a Gδ diagonal exactly when its base does. -/
theorem gdeltaDiagonal_iff : IsGδ (diagonal (LevelCone L X)) ↔ IsGδ (diagonal X) := by
  have hi := isClosedEmbedding_slice (X := X) (Classical.arbitrary L)
  exact ⟨gdeltaDiagonal_of_injective hi.continuous hi.injective, fun h ↦
    gdeltaDiagonal_of_open_extension isOpenEmbedding_of range_of apex_isRegularGDelta.isGdelta
      (gdeltaDiagonal_prod h levels_regular.gdelta)⟩

/-- The levels must be countable if the base is not T₁. -/
theorem smallDiagonal_iff : SmallDiagonal (LevelCone L X) ↔
    SmallDiagonal X ∧ (T1Space X ∨ Countable L) := by
  refine ⟨fun h ↦ ?_, fun ⟨h, ht⟩ ↦
    .of_open_extension isOpenEmbedding_of range_of apex_isRegularGDelta.isGdelta
      (h.prod (.of_gdelta levels_regular.gdelta) ht (.inl inferInstance))⟩
  have hp := SmallDiagonal.of_injective continuous_of of_injective h
  exact ⟨hp.of_prod, hp.t1_or_countable⟩

/-- Countably many levels impose no separation condition. -/
theorem smallDiagonal_thin : SmallDiagonal (LevelCone ThinLevels X) ↔ SmallDiagonal X := by
  rw [smallDiagonal_iff]
  exact ⟨And.left, fun h ↦ ⟨h, .inr inferInstance⟩⟩

/-- Uncountably many levels force the T₁ condition. -/
theorem smallDiagonal_thick :
    SmallDiagonal (LevelCone ThickLevels X) ↔ SmallDiagonal X ∧ T1Space X := by
  rw [smallDiagonal_iff]
  exact and_congr_right fun _ ↦ or_iff_left not_countable

end TopologyByExample.LevelCone
