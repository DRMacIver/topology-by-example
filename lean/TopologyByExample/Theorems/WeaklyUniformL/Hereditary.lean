/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Selection
public import TopologyByExample.Theorems.WeaklyUniformL.Basis

/-!
# Every subspace is Lindelöf

A neighbourhood assignment on the subspace can be refined pointwise
by columns of the incidence relation. Apply the countable selection lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

open TopologicalSpace Topology

theorem hereditary (u : Rules) : @HereditarilyLindelofSpace Stage u.space := by
  classical
  let _ := u.space
  refine ⟨fun Y _ ↦ isLindelof_of_countable_subcover ?_⟩
  intro ι V ho hcover
  have hex (x : Y) : ∃ i : ι, ∃ n, u.U (x.val, n) ⊆ V i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover x.property)
    exact ⟨i, u.local_base ((ho i).mem_nhds hi)⟩
  choose f n hf using hex
  let v (a : Stage) := if h : a ∈ Y then n ⟨a, h⟩ else 0
  obtain ⟨S, hs, hc, h⟩ := u.select Y v
  have hsc : ((Subtype.val : Y → Stage) ⁻¹' S).Countable :=
    hc.preimage Subtype.val_injective
  refine ⟨_, hsc.image f, fun b hb ↦ ?_⟩
  obtain ⟨a, ha, hi⟩ := h b hb
  let z : Y := ⟨a, hs ha⟩
  refine mem_iUnion₂.mpr ⟨f z, mem_image_of_mem _ (show z.val ∈ S from ha), hf z ?_⟩
  change (a, n ⟨a, hs ha⟩) ∈ u.row b
  simpa only [v, dite_eq_left (hs ha)] using hi

end Rules

end TopologyByExample.WeaklyUniformL
