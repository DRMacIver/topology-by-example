/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldCarrier
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.SumCountablyMetacompact

/-!
# Removing the isolated zero from Good's ordinal space

The surface attaches intervals only at positive ordinals. Its closed ordinal
copy therefore omits the least point. That point is clopen, and deleting it
preserves both failure of countable metacompactness and failure of complete
normality. This accounts explicitly for the difference between the ordinal and
surface carriers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics GoodDowker

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

/-- The positive part of Good's ordinal topology. -/
abbrev PositiveSpace := {a : Space G S.level // zero < (a : Index)}

/-- Zero is an isolated clopen point, independently of its assigned level. -/
theorem isClopen_zero : IsClopen ({ofOrdinal G S.level zero} : Set (Space G S.level)) := by
  convert isClopen_initial G S.level zero using 1
  ext a
  change a = ofOrdinal G S.level zero ↔ (a : Index) ≤ zero
  exact ⟨fun h ↦ h ▸ le_rfl, fun h ↦ le_antisymm h (zero_le a)⟩

/-- The positive part is clopen. -/
theorem isClopen_positive : IsClopen {a : Space G S.level | zero < (a : Index)} := by
  convert (isClopen_initial G S.level zero).compl using 1
  ext a
  change zero < (a : Index) ↔ ¬(a : Index) ≤ zero
  exact lt_iff_not_ge

/-- The positive part embeds as a clopen subspace of the ordinal construction. -/
theorem isClosedEmbedding_positive :
    IsClosedEmbedding (Subtype.val : PositiveSpace G S → Space G S.level) :=
  (isClopen_positive G S).isClosed.isClosedEmbedding_subtypeVal

/-- A clopen partition is an actual topological sum decomposition. -/
def clopenSumHomeomorph {X : Type*} [TopologicalSpace X] (A : Set X) (hA : IsClopen A) :
    A ⊕ (Aᶜ : Set X) ≃ₜ X := by
  classical
  exact (Equiv.Set.sumCompl A).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hA.isOpen.isOpenMap_subtypeVal.sumElim hA.compl.isOpen.isOpenMap_subtypeVal)

/-- The complement of zero is exactly the positive ordinal subspace. -/
def complementZeroHomeomorph :
    ({ofOrdinal G S.level zero}ᶜ : Set (Space G S.level)) ≃ₜ PositiveSpace G S :=
  Homeomorph.setCongr (s := ({ofOrdinal G S.level zero}ᶜ : Set (Space G S.level)))
    (t := {a : Space G S.level | zero < (a : Index)}) (by
    ext a
    change a ≠ ofOrdinal G S.level zero ↔ zero < (a : Index)
    exact ⟨fun h ↦ lt_of_le_of_ne (zero_le a) h.symm, fun h ↦ ne_of_gt h⟩)

/-- Deleting zero leaves a space which is not countably metacompact. -/
theorem positive_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace (PositiveSpace G S) := by
  intro h
  let A : Set (Space G S.level) := {ofOrdinal G S.level zero}
  let : CountablyMetacompactSpace (Aᶜ : Set (Space G S.level)) :=
    (Homeomorph.countablyMetacompactSpace_iff (complementZeroHomeomorph G S)).2 h
  have hs : CountablyMetacompactSpace (A ⊕ (Aᶜ : Set (Space G S.level))) :=
    countablyMetacompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  exact GoodDowker.not_countablyMetacompactSpace G S
    ((Homeomorph.countablyMetacompactSpace_iff
      (clopenSumHomeomorph A (isClopen_zero G S))).1 hs)

/-- Deleting zero leaves a space which is not completely normal. -/
theorem positive_not_completelyNormalSpace : ¬CompletelyNormalSpace (PositiveSpace G S) := by
  intro h
  let A : Set (Space G S.level) := {ofOrdinal G S.level zero}
  let : CompletelyNormalSpace (Aᶜ : Set (Space G S.level)) :=
    (Homeomorph.completelyNormalSpace_iff (complementZeroHomeomorph G S)).2 h
  have hs : CompletelyNormalSpace (A ⊕ (Aᶜ : Set (Space G S.level))) := inferInstance
  exact GoodDowker.not_completelyNormalSpace G S
    ((Homeomorph.completelyNormalSpace_iff
      (clopenSumHomeomorph A (isClopen_zero G S))).1 hs)

end TopologyByExample.GoodManifold
