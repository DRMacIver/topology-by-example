/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchSpread
public import TopologyByExample.Theorems.Door

/-!
# Full-sized discrete subsets of paired Cantor patches

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.TwinPatches.Carrier

/-- A homeomorphism with a full-sized discrete sample would contradict the
obstruction to complete normality. -/
theorem not_toronto (D : Carrier) (h : D.LargeSample) : ¬TorontoSpace D.Space := by
  intro ht
  apply D.not_completely_normal h
  obtain ⟨A, ha, _, S, hs, hd, he⟩ := h
  let f := (Subtype.val : D.Space → D.system.Space)
  have hi : S ⊆ range f := fun x hx ↦ ⟨⟨x, ha (hs hx)⟩, rfl⟩
  have hk : #(f ⁻¹' S) = #D.Space := by
    refine le_antisymm (mk_subtype_le _) ?_
    exact D.size.trans_le (he.symm.trans_le (mk_preimage_of_subset_range f S hi))
  have hp : IsDiscrete (f ⁻¹' S) :=
    hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective
  obtain ⟨e⟩ := ht.out _ (Cardinal.eq.mp hk.symm)
  have := isDiscrete_iff_discreteTopology.mp hp
  exact e.isEmbedding.isInducing.completelyNormalSpace

end TopologyByExample.TwinPatches.Carrier
