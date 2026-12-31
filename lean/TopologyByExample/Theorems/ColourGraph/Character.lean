/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.GridProperties

/-!
# Countable outer character when countable sets are closed

Every subset of countable outer character is open in a space where
countable sets are closed. Thus a nonempty compact subset of countable
character supplies an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {X : Type*} [TopologicalSpace X] [CountableSetsClosed X]

/-- In a space where countable sets are closed, any set of countable
outer character is open. -/
theorem open_of_countable_character {K : Set X} (h : (𝓝ˢ K).IsCountablyGenerated) :
    IsOpen K := by
  obtain ⟨B,ho,hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  by_contra hn
  have ex (n : ℕ) : ∃ x ∈ B n, x ∉ K := by
    refine not_subset.mp ?_
    intro hs
    exact hn ((subset_antisymm hs (ho n).2) ▸ (ho n).1)
  choose x hx hk using ex
  have hc := CountableSetsClosed.out (range x) (countable_range x)
  have hs : K ⊆ (range x)ᶜ := by
    rintro _ hy ⟨n,rfl⟩
    exact hk n hy
  obtain ⟨n,-,he⟩ := hh.toHasBasis.mem_iff.mp (hc.isOpen_compl.mem_nhdsSet.mpr hs)
  exact he (hx n) (mem_range_self n)

/-- In a space where countable sets are closed, a nonempty compact set
of countable character yields an isolated point. -/
theorem isolated_of_compact_character (h : HasCompactSetOfCountableCharacter X) :
    HasIsolatedPoint X := by
  obtain ⟨K,⟨x,hx⟩,hk,hc⟩ := h
  have ho := open_of_countable_character hc
  have hf := CountableSetsClosed.finite hk.isCountablyCompact
  have hs := CountableSetsClosed.out (K \ {x}) (hf.countable.mono sdiff_subset)
  refine ⟨x,?_⟩
  convert ho.sdiff hs using 1
  ext y
  by_cases hy : y = x <;> simp [hy,hx]

end TopologyByExample.ColourGraph
