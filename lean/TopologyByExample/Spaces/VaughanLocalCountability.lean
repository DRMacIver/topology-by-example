/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VaughanSpace

/-!
# Countable compact neighbourhoods in the existing Vaughan space

The source's locally countable, omega-bounded nonnormal example is the
already constructed Vaughan space. Its compact open initial parts are
countable, so no second construction is needed for the local-countability
statement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.VaughanSpace

/-- Every bounded-rank initial part of Vaughan's space is countable. -/
theorem countable_setOf_rank_le (α : OmegaOne) :
    {x : VaughanSpace | rank x ≤ α}.Countable := by
  have hpt : (⋃ β ∈ Iic α, Set.range (pt β)).Countable :=
    (OmegaOne.countable_Iic α).biUnion fun β _ ↦ countable_range (pt β)
  have htip : (⋃ β ∈ Iic α, ⋃ h : ¬Order.IsSuccLimit β, {tip β h}).Countable :=
    (OmegaOne.countable_Iic α).biUnion fun β _ ↦
      countable_iUnion fun _ ↦ countable_singleton _
  have htop : (⋃ β ∈ Iic α, ⋃ h : Order.IsSuccLimit β, Set.range (top β h)).Countable :=
    (OmegaOne.countable_Iic α).biUnion fun β _ ↦
      countable_iUnion fun _ ↦ countable_range _
  apply (hpt.union (htip.union htop)).mono
  intro x hx
  cases x with
  | pt β i => exact Or.inl (mem_iUnion₂.mpr ⟨β, hx, mem_range_self i⟩)
  | tip β h => exact Or.inr (Or.inl (mem_iUnion₂.mpr ⟨β, hx, mem_iUnion.mpr ⟨h, rfl⟩⟩))
  | top β h b =>
    exact Or.inr (Or.inr (mem_iUnion₂.mpr ⟨β, hx, mem_iUnion.mpr ⟨h, mem_range_self b⟩⟩))

/-- Each point has a neighbourhood that is countable, compact and open. -/
theorem exists_countable_compact_open_nhds (x : VaughanSpace) :
    ∃ U : Set VaughanSpace, x ∈ U ∧ IsOpen U ∧ IsCompact U ∧ U.Countable :=
  ⟨_, show rank x ≤ rank x from le_rfl,
    isOpen_setOf_rank_le (rank x), isCompact_setOf_rank_le (rank x),
    countable_setOf_rank_le (rank x)⟩

end TopologyByExample.VaughanSpace
