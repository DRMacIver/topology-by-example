/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleCategory
public import TopologyByExample.Spaces.MichaelScaleImplications
public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Spaces.MichaelCompact

/-!
# Properties shared by the nonempty powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics MichaelModification ScaleSets SelectionPrinciples CoverGames

namespace Scale

variable (s : Scale) (I : Type)

/-- A power of the modification, with the product topology. -/
abbrev Power := I → s.Space

theorem power_nonempty : Nonempty (s.Power I) := ⟨fun _ ↦ s.nonempty.some⟩

theorem t2 : T2Space (s.Power I) := by
  have : T2Space s.Space := hausdorff
  infer_instance

theorem first_countable [Countable I] : FirstCountableTopology (s.Power I) := by
  have : FirstCountableTopology s.Space := MichaelModification.first_countable
  infer_instance

theorem not_normal [Infinite I] : ¬NormalSpace (s.Power I) :=
  s.family.power_not_normal s.escapes I

theorem not_lindelof [Infinite I] : ¬LindelofSpace (s.Power I) :=
  s.family.power_not_lindelof s.large I

variable [Nonempty I]

theorem constant : IsClosedEmbedding (fun x : s.Space ↦ fun _ : I ↦ x) := by
  have : T2Space s.Space := hausdorff
  let i := Classical.arbitrary I
  exact Function.LeftInverse.isClosedEmbedding (f := fun z ↦ z i) (fun _ ↦ rfl)
    (continuous_apply i) (continuous_pi fun _ ↦ continuous_id)

/-- A closed copy of the countable crowded core rules out complete Baireness. -/
theorem not_completelyBaire : ¬CompletelyBaire (s.Power I) :=
  fun h ↦ core_not_baire (h.baire_of_closedEmbedding
    ((s.constant I).comp closedEmbedding_keep))

theorem not_powerfully : ¬PowerfullyLindelof (s.Power I) := fun h ↦
  s.not_lindelof ℕ (h.image (continuous_apply (Classical.arbitrary I))
    (fun p ↦ ⟨fun _ ↦ p, rfl⟩))

theorem not_productive : ¬ProductivelyLindelof (s.Power I) := fun h ↦
  s.family.not_productive s.large (h.image (continuous_apply (Classical.arbitrary I))
    (fun p ↦ ⟨fun _ ↦ p, rfl⟩))

theorem not_gdelta : ¬GDeltaSpace (s.Power I) := by
  intro h
  let i := Classical.arbitrary I
  let p : s.Power I → s.Space := fun z ↦ z i
  have hc := s.family.closed_retained.preimage (show Continuous p from continuous_apply i)
  exact s.escapes (s.family.bounded_of_gdelta
    ((h.out hc).preimage (show Continuous (fun x : s.Space ↦ fun _ : I ↦ x)
      from continuous_pi fun _ ↦ continuous_id)))

theorem not_countable : ¬Countable (s.Space) :=
  MichaelModification.not_countable s.codes_large

theorem not_sigmaCompact : ¬SigmaCompactSpace (s.Power I) := by
  intro h
  exact MichaelModification.not_sigmaCompact (small_of_countable countable_finiteSupport)
    s.not_countable (sigmaCompactSpace_of_surjective
      (continuous_apply (Classical.arbitrary I)) (fun p ↦ ⟨fun _ ↦ p, rfl⟩))

/-- The product is Lindelöf exactly at the finite exponents with 𝔟 = ℵ₁. -/
theorem lindelof_iff : LindelofSpace (s.Power I) ↔ Finite I ∧ boundingNumber = ℵ₁ := by
  refine ⟨fun h ↦ ⟨?_, s.lindelof.mp (LindelofSpace.of_continuous_surjective
    (continuous_apply (Classical.arbitrary I)) (fun p ↦ ⟨fun _ ↦ p, rfl⟩))⟩, ?_⟩
  · exact not_infinite_iff_finite.mp (fun _ ↦ s.not_lindelof I h)
  · rintro ⟨hi, hb⟩
    exact (s.omega_hurewicz I hb).hurewicz.lindelof

end Scale

end TopologyByExample.MichaelScale
