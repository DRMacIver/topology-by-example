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
with the countable chain condition, or in the interior of a weakly
Lindelöf neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Shrink a neighbourhood with the countable chain condition to an open one. -/
theorem LocallyCCCSpace.exists_open [c : LocallyCCCSpace X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ HasCountableChainCondition U := by
  obtain ⟨S, hs, hc⟩ := c.out x
  have ho : IsOpen (interior S) := isOpen_interior
  exact ⟨_, ho, mem_interior_iff_mem_nhds.mpr hs,
    ccc_of_isOpenEmbedding
      (IsOpenEmbedding.inclusion interior_subset (ho.preimage continuous_subtypeVal)) hc⟩

/-- A neighbourhood of countable π-weight is separable. -/
theorem LocallySeparableSpace.of_open_countablePiWeight
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ CountablePiWeight U) :
    LocallySeparableSpace X := by
  constructor
  intro x
  obtain ⟨U, ho, hx, hw⟩ := h x
  exact ⟨U, ho.mem_nhds hx, CountablePiWeight.separable⟩

/-- A countable π-base of an open neighbourhood gives countable π-character. -/
theorem CountablePiCharacter.of_open_countablePiWeight
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ CountablePiWeight U) :
    CountablePiCharacter X := by
  constructor
  intro x
  obtain ⟨U, ho, hx, hw⟩ := h x
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := hw.out
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.image (Subtype.val : U → X))⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨ho.isOpenEmbedding_subtypeVal.isOpenMap _ (hb V hv).1, (hb V hv).2.image _⟩
  intro W hw hxw
  obtain ⟨V, hv, hs⟩ := hr _ (hw.preimage continuous_subtypeVal) ⟨⟨x, hx⟩, hxw⟩
  exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hs⟩

namespace SigmaLocallyFinitePiBase

/-- Only countably many members of each layer meet a weakly Lindelöf subspace.
The subspace need not be open. -/
theorem countablePiWeight_interior (h : SigmaLocallyFinitePiBase X) (S : Set X)
    [WeaklyLindelofSpace S] : CountablePiWeight (interior S) := by
  obtain ⟨B, hb, hl⟩ := h
  let T := {W ∈ ⋃ n, B n | W ⊆ interior S}
  have ht : T.Countable := by
    have hc (n : ℕ) := WeaklyLindelofSpace.countable_nonempty
      ((hl n).preimage_continuous (continuous_subtypeVal (p := (· ∈ S))))
      fun b ↦ (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).1.preimage continuous_subtypeVal
    refine (countable_iUnion fun n ↦ (hc n).image Subtype.val).mono ?_
    rintro W ⟨hw, hm⟩
    obtain ⟨y, hy⟩ := (hb.1 _ hw).2
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw
    exact mem_iUnion.mpr ⟨n, ⟨W, hn⟩, ⟨⟨y, interior_subset (hm hy)⟩, hy⟩, rfl⟩
  refine ⟨_, ⟨?_, ?_⟩, ht.image (Set.preimage (Subtype.val : interior S → X))⟩
  · rintro _ ⟨W, ⟨hw, hm⟩, rfl⟩
    obtain ⟨hw, y, hy⟩ := hb.1 W hw
    exact ⟨hw.preimage continuous_subtypeVal, ⟨y, hm hy⟩, hy⟩
  intro A ha hn
  obtain ⟨W, hw, hm⟩ := hb.2 _ (isOpen_interior.isOpenEmbedding_subtypeVal.isOpenMap _ ha)
    (hn.image Subtype.val)
  have hu : W ⊆ interior S := hm.trans (image_subset_iff.mpr fun y _ ↦ y.property)
  exact ⟨_, mem_image_of_mem _ (show W ∈ T from ⟨hw, hu⟩),
    fun _ hy ↦ Subtype.val_injective.mem_set_image.mp (hm hy)⟩

/-- A σ-locally finite π-base makes a locally Lindelöf space locally separable. -/
theorem locallySeparable_of_locallyLindelof [l : LocallyLindelofSpace X]
    (h : SigmaLocallyFinitePiBase X) : LocallySeparableSpace X := by
  apply LocallySeparableSpace.of_open_countablePiWeight
  intro x
  obtain ⟨S, hs, hl⟩ := l.out x
  have : LindelofSpace S := isLindelof_iff_lindelofSpace.mp hl
  have : WeaklyLindelofSpace S := WeaklyLindelofSpace.of_lindelof
  exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs, h.countablePiWeight_interior S⟩

variable [LocallyCCCSpace X]

/-- Open neighbourhoods have countable π-weight after shrinking. -/
theorem exists_open_of_locallyCCC (h : SigmaLocallyFinitePiBase X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ CountablePiWeight U := by
  obtain ⟨U, ho, hx, hc⟩ := LocallyCCCSpace.exists_open x
  have : WeaklyLindelofSpace U := WeaklyLindelofSpace.of_ccc hc
  exact ⟨U, ho, hx,
    (of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal h).countable_of_weaklyLindelof⟩

/-- The local chain condition implies local separability in this class. -/
theorem locallySeparable (h : SigmaLocallyFinitePiBase X) : LocallySeparableSpace X :=
  LocallySeparableSpace.of_open_countablePiWeight h.exists_open_of_locallyCCC

/-- A countable π-base of an open neighbourhood gives countable π-character. -/
theorem countablePiCharacter (h : SigmaLocallyFinitePiBase X) : CountablePiCharacter X :=
  CountablePiCharacter.of_open_countablePiWeight h.exists_open_of_locallyCCC

end SigmaLocallyFinitePiBase

end TopologyByExample
