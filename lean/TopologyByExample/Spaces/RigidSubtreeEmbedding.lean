/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.EmbeddingHeredity

/-!
# Embedding the rigid subtrees

Restoring the attachment coordinate embeds each subtree as a closed subspace of the rigid
dendrite. This gives the same inclusion for dimension bounds and countable dispersion sets.

The original proofs were written by Claude Opus 5.5 (Anthropic's AI model) working under
the direction of Deklan Webster. This module was extracted by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology

namespace TopologyByExample.RigidSubtree

open RigidAttachmentsConstruction

/-- The inclusion of the `n`-th subtree in the rigid dendrite (restoring the root coordinate). -/
def toDendrite (n : ℕ) (z : RigidSubtree n) : RigidDendrite :=
  ⟨unshift n z.val, isSubtreePoint_isDendritePoint_unshift z.property⟩

theorem isClosedEmbedding_toDendrite (n : ℕ) : IsClosedEmbedding (toDendrite n) := by
  refine Continuous.isClosedEmbedding ?_ fun a b h ↦ ?_
  · exact ((continuous_unshift n).comp continuous_subtypeVal).subtype_mk _
  · have h' : unshift n a.val = unshift n b.val := congrArg Subtype.val h
    apply Subtype.ext
    funext e
    rcases eq_or_ne e 0 with rfl | he
    · rw [isSubtreePoint_coord_zero a.property, isSubtreePoint_coord_zero b.property]
    · have := congrFun h' e
      simpa only [unshift, update_of_ne he] using this

/-- The subtrees of the rigid dendrite have countable dispersion sets. -/
theorem hasCountableDispersionSet (n : ℕ) :
    HasCountableDispersionSet (RigidSubtree n) :=
  have := RigidDendrite.hasCountableDispersionSet
  hasCountableDispersionSet_of_injective (isClosedEmbedding_toDendrite n).injective
    (isClosedEmbedding_toDendrite n).continuous

end TopologyByExample.RigidSubtree
