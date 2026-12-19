/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudocompactSubmetacompact
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Compact closures inside nonmeagre open sets

Apply the finite multiplicity argument to a cover by sets way below the
whole space. Every nonmeagre open set contains a nonempty open subset
whose closure is compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CoreCompactSpace

variable {X : Type*} [TopologicalSpace X] [CoreCompactSpace X] [SubmetacompactSpace X]

/-- Some nonempty open part of each nonmeagre open set has compact closure. -/
theorem exists_compact_closure_of_not_isMeagre {O : Set X} (ho : IsOpen O)
    (hm : ¬ IsMeagre O) :
    ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ W ⊆ O ∧ IsCompact (closure W) := by
  classical
  let U := {u : Set X | IsOpen u ∧ WayBelowOpen u univ}
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hx, hw⟩ := exists_wayBelowOpen univ isOpen_univ x (mem_univ _)
    exact mem_sUnion.mpr ⟨u, ⟨hu, hw⟩, hx⟩
  obtain ⟨V, hv, hf⟩ := (‹SubmetacompactSpace X›).refineCover U (fun _ h ↦ h.1) hc
  obtain ⟨n, W, hw, hwne, hwo, hfin⟩ := finiteMeeting_region hv hf ho hm
  have hrel : ∀ v ∈ hfin.toFinset, WayBelowOpen v univ := by
    intro v h
    obtain ⟨u, hu, hsub⟩ := (hv n).refines v (hfin.mem_toFinset.mp h).1
    exact hu.2.mono hsub subset_rfl
  refine ⟨W, hw, hwne, hwo, SatQ.isCompact_of_wayBelowOpen
    (SatQ.wayBelowOpen_finset_iUnion hfin.toFinset (V := id) hrel) ?_
    (isOpen_univ.sdiff isClosed_closure)⟩
  intro x hx
  obtain ⟨v, hvn, hxv⟩ := mem_sUnion.mp ((hv n).cover.ge (mem_univ x))
  exact mem_iUnion₂.mpr ⟨v, hfin.mem_toFinset.mpr
    ⟨hvn, (mem_closure_iff.mp hx v ((hv n).isOpen _ hvn) hxv).mono (inter_comm _ _).le⟩, hxv⟩

/-- In a nonmeagre core-compact submetacompact space some point has a compact neighbourhood. -/
theorem not_nowhereLocallyCompact_of_submetacompact (hm : ¬ IsMeagre (univ : Set X)) :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨W, hw, ⟨x, hx⟩, -, hc⟩ := exists_compact_closure_of_not_isMeagre isOpen_univ hm
  exact fun h ↦ (show (interior (closure W)).Nonempty from
    ⟨x, interior_maximal subset_closure hw hx⟩).ne_empty (h.out _ hc)

end TopologyByExample.CoreCompactSpace
