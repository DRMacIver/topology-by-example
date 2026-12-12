/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.OpenProblems.Solutions.CompactSequentiality
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.KCSquare

/-!
# Sequentiality and anticompactness under PFA and the tower hypothesis

In a countably tight space with KC square all compact subspaces are Hausdorff
and countably tight. Under PFA and equality of the tower number and the continuum
these subspaces are sequential and sequentially compact. This gives sequentiality
in compactly generated spaces and anticompactness in sequentially discrete spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countable tightness is hereditary. -/
theorem CountablyTightSpace.subtype [h : CountablyTightSpace X] (K : Set X) :
    CountablyTightSpace K := by
  refine ⟨fun A x hx ↦ ?_⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image] at hx
  obtain ⟨B, hB, hc, hb⟩ := h.out (Subtype.val '' A) x.val hx
  refine ⟨Subtype.val ⁻¹' B, (preimage_mono hB).trans
    (preimage_image_eq _ Subtype.val_injective).le, hc.preimage Subtype.val_injective, ?_⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image,
    image_preimage_eq_of_subset (hB.trans (image_subset_range _ _))]
  exact hb

/-- Sequential discreteness is hereditary. -/
theorem SequentiallyDiscreteSpace.subtype [SequentiallyDiscreteSpace X] (K : Set X) :
    SequentiallyDiscreteSpace K where
  eventually_eq_of_tendsto u x hx :=
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Subtype.val ∘ u) x.val
      ((continuous_subtypeVal.tendsto x).comp hx)).mono fun _ h ↦ Subtype.ext h

namespace CompactHausdorff

/-- Under PFA and `𝔱 = 𝔠`, every countably tight compactly generated space with KC square
is sequential. -/
theorem sequential_of_pfa_tower_kcSquare [h : KCSquare X] [CompactlyGeneratedSpace X]
    [CountablyTightSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    SequentialSpace X := by
  refine ⟨fun A hA ↦ CompactlyGeneratedSpace.isClosed fun K hK ↦ ?_⟩
  obtain ⟨hc, h₂⟩ := kcSquare_iff.mp h K hK
  have := isCompact_iff_compactSpace.mp hK
  have := CountablyTightSpace.subtype K
  have := sequential_of_pfa_tower (X := K) hp ht
  rw [inter_comm, ← Subtype.image_preimage_coe]
  exact hc.isClosedMap_subtypeVal _ (hA.preimage continuous_subtypeVal.seqContinuous).isClosed

/-- Under PFA and `𝔱 = 𝔠`, a countably tight Hausdorff space in which each point has a
compact neighbourhood is sequential. -/
theorem sequential_of_pfa_tower_t2_weaklyLocallyCompact [T2Space X] [WeaklyLocallyCompactSpace X]
    [CountablyTightSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    SequentialSpace X :=
  have := kcSquare_of_t2Space (X := X)
  sequential_of_pfa_tower_kcSquare hp ht

/-- Under PFA and `𝔱 = 𝔠`, compact subsets of countably tight sequentially discrete spaces
with KC square are finite. -/
theorem anticompact_of_pfa_tower_kcSquare [h : KCSquare X] [CountablyTightSpace X]
    [SequentiallyDiscreteSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    AnticompactSpace X where
  finite_of_isCompact K hK := by
    have := (kcSquare_iff.mp h K hK).2
    have := isCompact_iff_compactSpace.mp hK
    have := CountablyTightSpace.subtype K
    have := SequentiallyDiscreteSpace.subtype K
    have := seqCompact_of_pfa_tower_tight (X := K) hp ht
    exact Set.finite_coe_iff.mp SequentiallyDiscreteSpace.finite

end CompactHausdorff

namespace Forcing

/-- The two hypotheses used for the negative direction hold together in a countable
transitive model, relative to a countable transitive ground model with a supercompact.
This projects the joint model certificate used for sequence closures. -/
def weakSeparationModel : ConsistentRelativeToSupercompact
    (SetTheory.PFA ∧ towerNumber = 𝔠) where
  sentence := .and pfaSentence towerNumberEqContinuumSentence
  isSentence := by
    change max _ _ = 0
    rw [isSentence_pfaSentence, isSentence_towerNumberEqContinuumSentence]
    rfl
  faithful := and_congr satisfies_pfaSentence_univ_iff
    satisfies_towerNumberEqContinuumSentence_univ_iff
  model := by
    intro M κ hκ
    obtain ⟨N, _, hp, _, _, _, _, _, _, _, _, _, _, ht, _⟩ :=
      exists_ctm_model12_pfa_of_supercompact M hκ
    have : TransitiveModel N.carrier := N.model
    exact ⟨N, hp, satisfies_towerNumberEqContinuumSentence_iff.mpr ht⟩

end Forcing

end TopologyByExample
