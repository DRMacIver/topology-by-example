/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.StarLayerExtent
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Star-Lindelöf spaces and the local countable chain condition

If every open set is a countable union of closed sets, a locally countable
open family can be reduced to a countable subfamily with the same union.
Apply this to disjoint families using the chain condition on neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.StarCover.StarLindelof

variable {X : Type*} [TopologicalSpace X] [GDeltaSpace X]

/-- A locally countable open family has a countable subfamily with the same union. -/
theorem countable_subfamily (h : StarLindelof X) {B : Set (Set X)}
    (ho : ∀ U ∈ B, IsOpen U)
    (hl : ∀ x : X, ∃ V ∈ 𝓝 x, {U ∈ B | (U ∩ V).Nonempty}.Countable) :
    ∃ A ⊆ B, A.Countable ∧ ⋃₀ B ⊆ ⋃₀ A := by
  obtain ⟨V, hv, he⟩ := (GDeltaSpace.out (isOpen_sUnion ho).isClosed_compl).eq_iInter_nat
  have hd : ⋃₀ B = ⋃ n, (V n)ᶜ := by rw [← compl_iInter, ← he, compl_compl]
  have hs (n : ℕ) : (V n)ᶜ ⊆ ⋃₀ B := hd.symm ▸ subset_iUnion (fun i ↦ (V i)ᶜ) n
  choose A ha hc hsub using fun n ↦ h.countable_subcover (hv n).isClosed_compl B ho (hs n) hl
  refine ⟨⋃ n, A n, iUnion_subset ha, countable_iUnion hc, ?_⟩
  rw [hd]
  exact iUnion_subset fun n ↦ (hsub n).trans (sUnion_mono (subset_iUnion A n))

/-- The local chain condition becomes global for star-Lindelöf Gδ spaces. -/
theorem ccc_of_locallyCCC [hc : LocallyCCCSpace X] (h : StarLindelof X) :
    HasCountableChainCondition X := by
  intro B ho hd
  have hl (x : X) : ∃ V ∈ 𝓝 x, {U ∈ B | (U ∩ V).Nonempty}.Countable := by
    obtain ⟨V, hv, hV⟩ := hc.out x
    refine ⟨V, hv, (countable_setOf_preimage_nonempty_of_ccc continuous_subtypeVal hV
      (fun U hU ↦ (ho U hU).1) hd).mono ?_⟩
    rintro U ⟨hU, y, hy, hyV⟩
    exact ⟨hU, ⟨y, hyV⟩, hy⟩
  obtain ⟨A, ha, hac, hs⟩ := h.countable_subfamily (fun U hU ↦ (ho U hU).1) hl
  refine hac.mono fun U hu ↦ ?_
  obtain ⟨x, hx⟩ := (ho U hu).2
  obtain ⟨V, hv, hxV⟩ := mem_sUnion.mp (hs (mem_sUnion.mpr ⟨U, hu, hx⟩))
  have he : U = V := hd.elim hu (ha hv) (not_disjoint_iff.mpr ⟨x, hx, hxV⟩)
  exact he.symm ▸ hv

end TopologyByExample.StarCover.StarLindelof
