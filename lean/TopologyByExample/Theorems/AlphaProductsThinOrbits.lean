/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsThinGroup
public import TopologyByExample.Theorems.AlphaProductsSelectionFirst
import TopologyByExample.Theorems.AlphaProductsSelectionFinite
import TopologyByExample.Theorems.LocalToGlobal

/-!
# Chain condition and separability for weakly Lindelöf open orbits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha.Feathered

open CdhLocallyCompact SemitopologicalGroups

variable {X : Type*} [TopologicalSpace X] [CechCompleteSpace X] [OpenOrbitsSpace X]
  [AbelianHomeomorphismGroup X] [WeaklyLindelofSpace X]

/-- The countable chain condition holds on each clopen orbit. -/
theorem ccc_orbits : HasCountableChainCondition X := by
  have : LocallyCCCSpace X := by
    constructor
    intro x
    obtain ⟨hg, ht⟩ := group_orbit x
    obtain ⟨_, hc, hs⟩ := onto_orbit x
    have : WeaklyLindelofSpace (orbit x) := WeaklyLindelofSpace.image hc hs
    exact ⟨orbit x, (clopen_orbit x).isOpen.mem_nhds (mem_orbit_self x), ccc_group ht⟩
  exact LocallyCCCSpace.ccc

/-- Excluding βℕ gives separability on each clopen orbit. -/
theorem separable_orbits_no_beta (hn : ¬ContainsBetaNat X) : SeparableSpace X := by
  have : LocallySeparableSpace X := by
    constructor
    intro x
    obtain ⟨hg, ht⟩ := group_orbit x
    obtain ⟨_, hc, hs⟩ := onto_orbit x
    have : WeaklyLindelofSpace (orbit x) := WeaklyLindelofSpace.image hc hs
    refine ⟨orbit x, (clopen_orbit x).isOpen.mem_nhds (mem_orbit_self x),
      separable_no_beta ht ?_⟩
    rintro ⟨f, hf⟩
    exact hn ⟨_, IsEmbedding.subtypeVal.comp hf⟩
  exact LocallySeparableSpace.separable

end TopologyByExample.Alpha.Feathered
