/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Theorems.LocalProperties

/-!
# Neighbourhoods of rational points on the Michael line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.MichaelLine

/-- The point corresponding to zero has no countable neighbourhood. -/
theorem not_locallyCountable : ¬ LocallyCountableSpace MichaelLine := by
  intro h
  obtain ⟨s, hs, hc⟩ := h.out (toReal.symm 0)
  obtain ⟨t, ht, hts⟩ := (mem_nhds_of_not_irrational (by simp)).mp hs
  obtain ⟨a, b, h0, hab⟩ := mem_nhds_iff_exists_Ioo_subset.mp ht
  have hi : (Set.Ioo a b).Countable := by
    apply (hc.image toReal).mono
    intro x hx
    exact ⟨toReal.symm x, hts (by simpa using hab hx), toReal.apply_symm_apply x⟩
  exact (not_le.mpr (h0.1.trans h0.2)) (Cardinal.Real.Ioo_countable_iff.mp hi)

end TopologyByExample.MichaelLine
