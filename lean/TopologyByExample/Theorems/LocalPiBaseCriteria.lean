/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Tactic.TypeStar

/-!
# Local chain conditions and π-bases

A σ-locally finite π-base becomes countable on an open neighbourhood
with the countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SigmaLocallyFinitePiBase

variable {X : Type*} [TopologicalSpace X] [c : LocallyCCCSpace X]

/-- Open neighbourhoods have countable π-weight after shrinking. -/
theorem exists_open_of_locallyCCC (h : SigmaLocallyFinitePiBase X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ CountablePiWeight U := by
  obtain ⟨S, hs, hc⟩ := c.out x
  have ho : IsOpen (interior S) := isOpen_interior
  have : WeaklyLindelofSpace (interior S) := WeaklyLindelofSpace.of_ccc
    (ccc_of_isOpenEmbedding
      (IsOpenEmbedding.inclusion interior_subset (ho.preimage continuous_subtypeVal)) hc)
  exact ⟨_, ho, mem_interior_iff_mem_nhds.mpr hs,
    (of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal h).countable_of_weaklyLindelof⟩

/-- The local chain condition implies local separability in this class. -/
theorem locallySeparable (h : SigmaLocallyFinitePiBase X) : LocallySeparableSpace X := by
  constructor
  intro x
  obtain ⟨U, ho, hx, hw⟩ := h.exists_open_of_locallyCCC x
  exact ⟨U, ho.mem_nhds hx, CountablePiWeight.separable⟩

/-- A countable π-base of an open neighbourhood gives countable π-character. -/
theorem countablePiCharacter (h : SigmaLocallyFinitePiBase X) : CountablePiCharacter X := by
  constructor
  intro x
  obtain ⟨U, ho, hx, hw⟩ := h.exists_open_of_locallyCCC x
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := hw.out
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.image (Subtype.val : U → X))⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨ho.isOpenEmbedding_subtypeVal.isOpenMap _ (hb V hv).1, (hb V hv).2.image _⟩
  intro W hw hxw
  obtain ⟨V, hv, hs⟩ := hr _ (hw.preimage continuous_subtypeVal) ⟨⟨x, hx⟩, hxw⟩
  exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hs⟩

end TopologyByExample.SigmaLocallyFinitePiBase
