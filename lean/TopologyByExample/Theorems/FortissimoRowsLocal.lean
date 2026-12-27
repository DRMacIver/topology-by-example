/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Spaces.FortissimoRows
import all TopologyByExample.Spaces.FortissimoRows
import Mathlib.Tactic.TypeStar

/-!
# Large closed discrete sets in every neighbourhood

At the exceptional point some entire row, except for a countable
set of labels, occurs in each neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FortissimoRows

open Space

/-- The exceptional point has no Lindelöf neighbourhood. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace Space := by
  intro h
  obtain ⟨S, hs, hl⟩ := h.out tip
  obtain ⟨U, hus, hu, ht⟩ := mem_nhds_iff.mp hs
  obtain ⟨n, E, he, hi⟩ := hu ht
  have hd : IsDiscrete (range (pt n)) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨x, rfl⟩
    exact ⟨_, open_pt n x, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self _))⟩
  have hc : (S ∩ range (pt n)).Countable :=
    (hl.inter_right
      (isOpen_compl_iff.mp (open_avoid n))).countable_of_isDiscrete (hd.mono inter_subset_right)
  have hpt : Function.Injective (pt n) := fun _ _ h ↦ (pt.inj h).2
  have hf : Eᶜ.Countable :=
    (hc.preimage hpt).mono (by
      intro x hx
      exact And.intro (hus (hi n le_rfl x hx)) (mem_range_self x))
  exact not_countable_univ (α := ℝ) (by simpa using he.union hf)

end TopologyByExample.FortissimoRows
