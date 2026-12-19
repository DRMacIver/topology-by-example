/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.PuncturedRigidAttachmentDense
public import TopologyByExample.Wip.PuncturedRigidAttachmentDim
public import TopologyByExample.Wip.PuncturedRigidAttachmentRigid

/-!
# The punctured rigid-attachment operator

`PuncturedRigidAttachmentOp K` is the rigid attachment `RigidAttachmentOp K` with every edge tip
removed. In the setting of the operator (`K` preconnected, metrizable and separable, with at least
two points) it is `PuncturedRigidAttachment K d` for an injective sequence `d` with dense range
(`setting_cases`), so properties transfer between the two.

The main results are the transfer statements in the form used by the catalogue: each is a
conjunction of implications whose hypotheses include that `K` is preconnected, metrizable and
separable, and whose conclusion allows `K` to be a subsingleton.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample.RigidDendriteConstruction

universe u

namespace TopologyByExample

open RigidAttachmentsConstruction RigidAttachment

/-- The **punctured rigid attachment** of `K`: the rigid attachment of `K` with every edge tip
removed. -/
abbrev PuncturedRigidAttachmentOp (K : Type u) [TopologicalSpace K] : Type u :=
  {x : RigidAttachmentOp K // ¬IsTip x.val}

namespace PuncturedRigidAttachmentOp

variable {K : Type u} [TopologicalSpace K]

/-- In the setting of the operator (`K` preconnected, metrizable, separable), either `K` is a
subsingleton or `PuncturedRigidAttachmentOp K` is `PuncturedRigidAttachment K d` for an injective
`d` with dense range, so that every property of spaces transfers between them. -/
theorem setting_cases [PreconnectedSpace K] [MetrizableSpace K] [SeparableSpace K] :
    Subsingleton K ∨ ∃ d : ℕ → K, Injective d ∧ Dense (range d) ∧
      ∀ P : ∀ (Y : Type u), [TopologicalSpace Y] → Prop,
        P (PuncturedRigidAttachmentOp K) ↔ P (PuncturedRigidAttachment K d) := by
  rcases subsingleton_or_nontrivial K with hK | hK
  · exact Or.inl hK
  have h := exists_injective_denseRange K
  refine Or.inr ⟨h.choose, h.choose_spec.1, h.choose_spec.2, fun P ↦ ?_⟩
  change P {x : Subtype (IsRigidAttachmentOpPoint K) // ¬IsTip x.val} ↔
    P {x : Subtype (IsRigidAttachmentPoint h.choose) // ¬IsTip x.val}
  rw [RigidAttachmentOp.isRigidAttachmentOpPoint_eq h]

/-! ### Transfer statements -/

/-- The punctured attachment of a completely metrizable space is completely metrizable. -/
theorem completelyMetrizable_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      IsCompletelyMetrizableSpace K →
        Subsingleton K ∨ IsCompletelyMetrizableSpace (PuncturedRigidAttachmentOp K) := by
  intro _ _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ IsCompletelyMetrizableSpace Y).2
      PuncturedRigidAttachment.isCompletelyMetrizableSpace)

/-- The punctured attachment of a separable metrizable space is separable. -/
theorem separable_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      Subsingleton K ∨ SeparableSpace (PuncturedRigidAttachmentOp K) := by
  intro _ _ _
  have := RigidAttachmentOp.secondCountableTopology_of_metrizable (K := K)
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · have := PuncturedRigidAttachment.secondCountableTopology (K := K) (d := d)
    exact Or.inr ((hP fun Y _ ↦ SeparableSpace Y).2 inferInstance)

/-- A preconnected base gives a preconnected punctured attachment. -/
theorem connected_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      Subsingleton K ∨ PreconnectedSpace (PuncturedRigidAttachmentOp K) := by
  intro _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ PreconnectedSpace Y).2 PuncturedRigidAttachment.preconnectedSpace)

/-- Path-preconnectedness transfers both ways. -/
theorem pathConnected_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → PathPreconnectedSpace K →
      Subsingleton K ∨ PathPreconnectedSpace (PuncturedRigidAttachmentOp K)) ∧
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      PathPreconnectedSpace (PuncturedRigidAttachmentOp K) →
        Subsingleton K ∨ PathPreconnectedSpace K) := by
  constructor
  · intro _ _ _ _
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · exact Or.inr ((hP fun Y _ ↦ PathPreconnectedSpace Y).2
        PuncturedRigidAttachment.pathPreconnectedSpace)
  · intro _ _ _ hR
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · have := (hP fun Y _ ↦ PathPreconnectedSpace Y).1 hR
      exact Or.inr (PuncturedRigidAttachment.pathPreconnectedSpace_base (d := d))

/-- Local connectedness transfers both ways. -/
theorem locallyConnected_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → LocallyConnectedSpace K →
      Subsingleton K ∨ LocallyConnectedSpace (PuncturedRigidAttachmentOp K)) ∧
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      LocallyConnectedSpace (PuncturedRigidAttachmentOp K) →
        Subsingleton K ∨ LocallyConnectedSpace K) := by
  constructor
  · intro _ _ _ _
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · exact Or.inr ((hP fun Y _ ↦ LocallyConnectedSpace Y).2
        PuncturedRigidAttachment.locallyConnectedSpace)
  · intro _ _ _ hR
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · have := (hP fun Y _ ↦ LocallyConnectedSpace Y).1 hR
      exact Or.inr (PuncturedRigidAttachment.locallyConnectedSpace_base (d := d))

/-- Contractibility transfers both ways. -/
theorem contractible_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → ContractibleSpace K →
      Subsingleton K ∨ ContractibleSpace (PuncturedRigidAttachmentOp K)) ∧
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      ContractibleSpace (PuncturedRigidAttachmentOp K) → Subsingleton K ∨ ContractibleSpace K) := by
  constructor
  · intro _ _ _ _
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · exact Or.inr ((hP fun Y _ ↦ ContractibleSpace Y).2
        PuncturedRigidAttachment.contractibleSpace)
  · intro _ _ _ hR
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · have := (hP fun Y _ ↦ ContractibleSpace Y).1 hR
      exact Or.inr (PuncturedRigidAttachment.contractibleSpace_base (d := d))

/-- The punctured attachment is nowhere locally compact. -/
theorem nowhereLocallyCompact_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      Subsingleton K ∨ NowhereLocallyCompactSpace (PuncturedRigidAttachmentOp K) := by
  intro _ _ _
  rcases subsingleton_or_nontrivial K with hK | _
  · exact Or.inl hK
  rcases setting_cases (K := K) with hK | ⟨d, -, hd, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ NowhereLocallyCompactSpace Y).2
      (PuncturedRigidAttachment.nowhereLocallyCompactSpace hd))

/-- The punctured attachment does not have the fixed-point property. -/
theorem fixedPointProperty_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      FixedPointProperty (PuncturedRigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (PuncturedRigidAttachment.not_fixedPointProperty (d := d)
      ((hP fun Y _ ↦ FixedPointProperty Y).1 hR)).elim

/-- The punctured attachment is not totally path disconnected. -/
theorem totallyPathDisconnected_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      TotallyPathDisconnectedSpace (PuncturedRigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (PuncturedRigidAttachment.not_totallyPathDisconnectedSpace (d := d)
      ((hP fun Y _ ↦ TotallyPathDisconnectedSpace Y).1 hR)).elim

/-- The punctured attachment of a space without cut points is rigid. -/
theorem rigid_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      Subsingleton K ∨ HasCutPoint K ∨ RigidSpace (PuncturedRigidAttachmentOp K) := by
  intro _ _ _
  by_cases hcut : HasCutPoint K
  · exact Or.inr (Or.inl hcut)
  rcases setting_cases (K := K) with hK | ⟨d, hinj, hdense, hP⟩
  · exact Or.inl hK
  · refine Or.inr (Or.inr ((hP fun Y _ ↦ RigidSpace Y).2 ?_))
    refine PuncturedRigidAttachment.rigidSpace (fun k ↦ ?_) hinj hdense
    by_contra hk
    exact hcut ⟨⟨k, hk⟩⟩

/-- A countable dispersion set passes from `K` to its punctured attachment. -/
theorem hasCountableDispersionSet_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → HasCountableDispersionSet K →
      Subsingleton K ∨ HasCountableDispersionSet (PuncturedRigidAttachmentOp K) := by
  intro _ _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ HasCountableDispersionSet Y).2
      PuncturedRigidAttachment.hasCountableDispersionSet)

/-- A countable dispersion set passes from the punctured attachment to `K`. -/
theorem hasCountableDispersionSet_transfer_base :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      HasCountableDispersionSet (PuncturedRigidAttachmentOp K) →
        Subsingleton K ∨ HasCountableDispersionSet K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · have := (hP fun Y _ ↦ HasCountableDispersionSet Y).1 hR
    exact Or.inr (PuncturedRigidAttachment.hasCountableDispersionSet_base (d := d))

/-- Covering dimension at most one passes from `K` to its punctured attachment. -/
theorem dimAtMostOne_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → DimAtMostOneSpace K →
      Subsingleton K ∨ DimAtMostOneSpace (PuncturedRigidAttachmentOp K) := by
  intro _ _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ DimAtMostOneSpace Y).2
      PuncturedRigidAttachment.dimAtMostOneSpace)

/-- Covering dimension at most one passes from the punctured attachment to `K`. -/
theorem dimAtMostOne_transfer_base :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      DimAtMostOneSpace (PuncturedRigidAttachmentOp K) → Subsingleton K ∨ DimAtMostOneSpace K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · have := (hP fun Y _ ↦ DimAtMostOneSpace Y).1 hR
    exact Or.inr (PuncturedRigidAttachment.dimAtMostOneSpace_base (d := d))

/-- Finite-dimensionality passes from `K` to its punctured attachment. -/
theorem finiteDimensional_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → FiniteDimensionalSpace K →
      Subsingleton K ∨ FiniteDimensionalSpace (PuncturedRigidAttachmentOp K) := by
  intro _ _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ FiniteDimensionalSpace Y).2
      PuncturedRigidAttachment.finiteDimensionalSpace)

/-- Finite-dimensionality passes from the punctured attachment to `K`. -/
theorem finiteDimensional_transfer_base :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      FiniteDimensionalSpace (PuncturedRigidAttachmentOp K) →
        Subsingleton K ∨ FiniteDimensionalSpace K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · have := (hP fun Y _ ↦ FiniteDimensionalSpace Y).1 hR
    exact Or.inr (PuncturedRigidAttachment.finiteDimensionalSpace_base (d := d))

/-- Countable-dimensionality passes from `K` to its punctured attachment. -/
theorem countableDimensional_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → CountableDimensionalSpace K →
      Subsingleton K ∨ CountableDimensionalSpace (PuncturedRigidAttachmentOp K) := by
  intro _ _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ CountableDimensionalSpace Y).2
      PuncturedRigidAttachment.countableDimensionalSpace)

/-- Weak infinite-dimensionality passes from the punctured attachment to `K`. -/
theorem weaklyInfiniteDimensional_transfer_base :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      WeaklyInfiniteDimensionalSpace (PuncturedRigidAttachmentOp K) →
        Subsingleton K ∨ WeaklyInfiniteDimensionalSpace K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · have := (hP fun Y _ ↦ WeaklyInfiniteDimensionalSpace Y).1 hR
    exact Or.inr (PuncturedRigidAttachment.weaklyInfiniteDimensionalSpace_base (d := d))

end PuncturedRigidAttachmentOp

end TopologyByExample
