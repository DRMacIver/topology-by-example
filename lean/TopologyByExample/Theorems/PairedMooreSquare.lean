/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedMoore
import all TopologyByExample.Spaces.PairedMoore

/-!
# A non-Lindelöf square of a Hurewicz space

The open sets separating the two shifted copies cover every initial segment.
Their squares cover the product but meet only countably many matching pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Order
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PairedMoore

/-- The square of the sum of the shifted Moore spaces is not Lindelöf. -/
theorem not_lindelof_square : ¬LindelofSpace (Space × Space) := by
  intro h
  choose U ho hc hm using avoid_pairs
  have hcov : (univ : Set (Space × Space)) ⊆ ⋃ α, U α ×ˢ U α := by
    rintro ⟨x, y⟩ -
    exact mem_iUnion.mpr ⟨max x.snd.toΩ y.snd.toΩ, hc _ x (le_max_left _ _),
      hc _ y (le_max_right _ _)⟩
  obtain ⟨s, hs, he⟩ := isLindelof_univ.elim_countable_subcover
    (fun α ↦ U α ×ˢ U α) (fun α ↦ (ho α).prod (ho α)) hcov
  have bad : ¬(univ : Set Ω).Countable := fun ht ↦ not_countable (countable_univ_iff.mp ht)
  apply bad
  apply (hs.biUnion fun α _ ↦ (OmegaOne.countable_Iic α).mono (hm α)).mono
  intro β _
  obtain ⟨α, ha, hp⟩ := mem_iUnion₂.mp (he (mem_univ (atIndex false β, atIndex true β)))
  exact mem_iUnion₂.mpr ⟨α, ha, hp⟩

end TopologyByExample.PairedMoore
