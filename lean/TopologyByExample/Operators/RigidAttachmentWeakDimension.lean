/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PuncturedRigidAttachmentOp
import TopologyByExample.Theorems.WeakDimensionUnion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Weak infinite dimension of rigid attachments

Both attachment spaces are countable unions of a copy of the base and subspaces
of the attached trees. The latter are countable-dimensional.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {K : Type*} [TopologicalSpace K]

private theorem weak_of_subtree {Z : Type*} [TopologicalSpace Z] {n : ℕ}
    {f : Z → RigidSubtree n} (hf : IsEmbedding f) : WeaklyInfiniteDimensionalSpace Z := by
  have : CountableDimensionalSpace (RigidSubtree n) := RigidSubtree.countableDimensionalSpace n
  have : CountableDimensionalSpace Z := PolishSpaces.countableDimensionalSpace_of_isEmbedding hf
  have : IsEmbedding (Subtype.val : RigidSubtree n → ℕ → unitInterval) := IsEmbedding.subtypeVal
  have h := this.comp hf
  have := h.isInducing.secondCountableTopology
  have := h.completelyNormalSpace
  exact PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- Weak infinite dimension passes to the rigid attachment. -/
public theorem RigidAttachmentOp.weaklyInfiniteDimensional_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → WeaklyInfiniteDimensionalSpace K →
      Subsingleton K ∨ WeaklyInfiniteDimensionalSpace (RigidAttachmentOp K) := by
  intro _ _ _ _
  rcases RigidAttachmentOp.setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  apply Or.inr
  apply (hP fun Y _ ↦ WeaklyInfiniteDimensionalSpace Y).2
  have := RigidAttachment.metrizableSpace (K := K) (d := d)
  let := metrizableSpaceMetric (RigidAttachment K d)
  refine PolishSpaces.weaklyInfiniteDimensional_of_countable_union (F := RigidAttachment.piece d)
    RigidAttachment.iUnion_piece ?_
  rintro (_ | n)
  · exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff
      RigidAttachment.isClosedEmbedding_baseIncl.isEmbedding.toHomeomorph).mp inferInstance
  exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff
    (RigidAttachment.isEmbedding_fiberIncl n).toHomeomorph).mp (weak_of_subtree IsEmbedding.id)

/-- Weak infinite dimension passes to the punctured rigid attachment. -/
public theorem PuncturedRigidAttachmentOp.weaklyInfiniteDimensional_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → WeaklyInfiniteDimensionalSpace K →
      Subsingleton K ∨ WeaklyInfiniteDimensionalSpace (PuncturedRigidAttachmentOp K) := by
  intro _ _ _ _
  rcases PuncturedRigidAttachmentOp.setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  apply Or.inr
  apply (hP fun Y _ ↦ WeaklyInfiniteDimensionalSpace Y).2
  have := PuncturedRigidAttachment.metrizableSpace (K := K) (d := d)
  let := metrizableSpaceMetric (PuncturedRigidAttachment K d)
  refine PolishSpaces.weaklyInfiniteDimensional_of_countable_union
    (F := PuncturedRigidAttachment.piece d) PuncturedRigidAttachment.iUnion_piece ?_
  rintro (_ | n)
  · exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff
      PuncturedRigidAttachment.isClosedEmbedding_incl.isEmbedding.toHomeomorph).mp inferInstance
  exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff
    (PuncturedRigidAttachment.isEmbedding_fiberIncl n).toHomeomorph).mp
    (weak_of_subtree IsEmbedding.subtypeVal)

/-- The closed copy of the base inherits countable dimension from the punctured attachment. -/
public theorem PuncturedRigidAttachmentOp.countableDimensional_transfer_base :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      CountableDimensionalSpace (PuncturedRigidAttachmentOp K) →
        Subsingleton K ∨ CountableDimensionalSpace K := by
  intro _ _ _ hR
  rcases PuncturedRigidAttachmentOp.setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  have := (hP fun Y _ ↦ CountableDimensionalSpace Y).1 hR
  exact Or.inr (PolishSpaces.countableDimensionalSpace_of_isEmbedding
    (PuncturedRigidAttachment.isClosedEmbedding_incl (d := d)).isEmbedding)

end TopologyByExample
