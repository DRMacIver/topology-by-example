/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FilterTree
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact

/-!
# Compact sets in the product of the summable tree and the double arrow

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SummableArrow

noncomputable section

open FilterTree

/-- The product of the summable tree and the double arrow space. -/
abbrev Model := SummableTree × DoubleArrow

/-- The vertical compacta over finite sets of words are cofinal. -/
theorem finite_support (K : Set Model) (hk : IsCompact K) :
    ∃ F : Set SummableTree, F.Finite ∧ K ⊆ F ×ˢ (univ : Set DoubleArrow) ∧
      IsCompact (F ×ˢ (univ : Set DoubleArrow)) := by
  have ha : AnticompactSpace SummableTree :=
    SequentiallyDiscreteSpace.anticompactSpace_of_countable
  have hf := ha.finite_of_isCompact _ (hk.image continuous_fst)
  exact ⟨_, hf, fun _ h ↦ ⟨mem_image_of_mem _ h, trivial⟩, hf.isCompact.prod isCompact_univ⟩

end

end TopologyByExample.SummableArrow
