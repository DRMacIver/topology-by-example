/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionEnvelopes
public import TopologyByExample.Spaces.ThinDeletionProfiles
public import TopologyByExample.Operators.NowhereDenseRefinementMaps
public import TopologyByExample.Theorems.ProjectiveImplications
public import TopologyByExample.Cardinals.CompactOpenCounts
public import TopologyByExample.Theorems.CompactClopenBases

/-!
# Separable metric quotients and clopen algebras of bounded refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open IdealRefinement Cardinal Cardinals

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- The families of separable metrizable continuous images agree. -/
theorem quotients {P : ∀ Y : Type, [TopologicalSpace Y] → Prop} :
    Projectively P (Space X κ) ↔ Projectively P X :=
  ⟨fun h ↦ h.image continuous_toBase toBase.surjective, fun h ↦
    (NowhereDenseRefinement.projectively_iff.mpr h).image from_alpha
      (toBase.symm.surjective.comp NowhereDenseRefinement.forget.surjective)⟩

theorem projective_sigma [SigmaCompactSpace X] : ProjectivelySigmaCompact (Space X κ) :=
  quotients.mpr ProjectivelySigmaCompact.of_sigmaCompact

theorem not_projective_menger [Nonempty X] [PolishSpace X] [NowhereLocallyCompactSpace X] :
    ¬ProjectivelyMenger (Space X κ) := by
  intro h
  have hp : ProjectivelyMenger X := quotients.mp h
  exact CountableDeletion.not_menger
    (CountableDeletion.point_refined (hp X _ continuous_id Function.surjective_id))

/-- The unrestricted and the original topology give matching bounds for the clopen algebra. -/
theorem clopens : CountablyManyClopenSets (Space X κ) ↔ CountablyManyClopenSets X := by
  have h : clopenCount (Space X κ) = clopenCount X :=
    le_antisymm ((clopenCount_le_of_surjective from_alpha
      (toBase.symm.surjective.comp NowhereDenseRefinement.forget.surjective)).trans_eq
      NowhereDenseRefinement.clopenCount_eq)
      (clopenCount_le_of_surjective continuous_toBase toBase.surjective)
  rw [← clopenCount_eq_aleph0_iff, ← clopenCount_eq_aleph0_iff, h]

theorem small_clopens [CompactSpace X] [SecondCountableTopology X] :
    CountablyManyClopenSets (Space X κ) := by
  have : CountableKNetwork X := CountableKNetwork.of_secondCountable
  exact clopens.mpr countablyManyClopenSets_of_compact

theorem many_clopens [ZeroDimensionalSpace X] (hn : ¬CompactSpace X) :
    ¬CountablyManyClopenSets (Space X κ) := by
  intro h
  have : CountablyManyClopenSets X := clopens.mp h
  exact hn CountablyManyClopenSets.compact_of_zero

end TopologyByExample.ThinDeletion
