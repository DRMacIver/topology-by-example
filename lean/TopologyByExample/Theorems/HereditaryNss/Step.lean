/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.LiftArc
public import TopologyByExample.Theorems.HereditaryNss.Component
import TopologyByExample.Theorems.CompactCharacterGroups

/-!
# Decreasing unitary kernels and commuting connected sets

Each strict drop detected in the identity component can be witnessed by
a whole one-parameter subgroup centralizing the next component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open CompactGroup

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The commuting connected set used when shrinking one kernel inside another. -/
structure Step (N M : Subgroup G) (S : Set G) : Prop where
  /-- Every later component is smaller. -/
  le : M ≤ N
  /-- The chosen set is in the larger subgroup. -/
  sub : S ⊆ N
  /-- All sets have the identity in common. -/
  one : 1 ∈ S
  /-- Each piece is connected. -/
  conn : IsPreconnected S
  /-- Each piece contains a witness to strict decrease. -/
  escapes : ∃ x ∈ S, x ∉ M
  /-- Elements in one piece commute. -/
  commute : ∀ x ∈ S, ∀ y ∈ S, x * y = y * x
  /-- Each piece commutes with later components. -/
  central : ∀ x ∈ S, ∀ y ∈ component M, y * x = x * y

/-- Detect a point of the component, then find a connected commuting family
inside that component which still detects this point's representation. -/
theorem shrink [CompactSpace G] [T2Space G] {N : Subgroup G} (h : UnitaryKernel N)
    (hn : component N ≠ ⊥) : ∃ M : Subgroup G, UnitaryKernel M ∧ ∃ S : Set G, Step N M S := by
  let P := component N
  have : CompactSpace P := isCompact_iff_compactSpace.mp (component_closed h.isClosed).isCompact
  have : ConnectedSpace P := isConnected_iff_connectedSpace.mp (component_connected _)
  obtain ⟨b, hb, he⟩ := exists_mem_notMem_of_lt (bot_lt_iff_ne_bot.mpr hn)
  obtain ⟨n, ρ, hc, hb'⟩ := exists_unitary_detector b (fun e ↦ he (Subgroup.mem_bot.mpr e))
  obtain ⟨γ, hγ, hm, ⟨t, ht⟩, hk⟩ := central_arc (ρ.comp P.subtype)
    (hc.comp continuous_subtypeVal) (b := ⟨b, hb⟩) hb'
  let S := Set.range (fun t ↦ (γ t : G))
  refine ⟨N ⊓ ρ.ker, h.inf ⟨Fin n, inferInstance, inferInstance, ρ, hc, rfl⟩,
    S, inf_le_left, ?_, ?_, isPreconnected_range hγ.subtypeVal,
    ⟨γ t, mem_range_self t, fun h ↦ ht h.2⟩, ?_, ?_⟩
  · rintro _ ⟨r, rfl⟩
    exact component_le _ (γ r).property
  · have h₀ : γ 0 = 1 := by
      have hv := hm 0 0
      rw [zero_add] at hv
      exact (mul_left_cancel ((mul_one (γ 0)).trans hv)).symm
    exact ⟨0, congrArg Subtype.val h₀⟩
  · rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩
    exact congrArg Subtype.val (show γ r * γ s = γ s * γ r by rw [← hm, add_comm, hm])
  · rintro _ ⟨r, rfl⟩ y hy
    have hy' : y ∈ P := component_mono inf_le_left hy
    exact congrArg Subtype.val (hk r ⟨y, hy'⟩ (component_le _ hy).2)

end TopologyByExample.HereditaryNss
