/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GDeltaLindelof
public import TopologyByExample.Theorems.CountableTargets

/-!
# Point targets from a Lindelöf Gδ modification

First countability makes the intersection of all neighbourhoods of any one
point a countable intersection of open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample.LindelofGDeltaModification

variable {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]

/-- The neighbourhood kernel of a singleton in a first countable space is a Gδ. -/
theorem isGdelta_specializes (x : X) : IsGδ {y : X | y ⤳ x} := by
  obtain ⟨U, ho, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  have he : {y : X | y ⤳ x} = ⋂ n, U n := by
    ext y
    refine ⟨fun h ↦ mem_iInter.mpr fun n ↦ Specializes.mem_open h (ho n).2 (ho n).1, ?_⟩
    intro h
    refine specializes_iff_forall_open.mpr fun V hv hx ↦ ?_
    obtain ⟨n, hn⟩ := hb.mem_iff.mp (hv.mem_nhds hx)
    exact hn (mem_iInter.mp h n)
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ (ho n).2

/-- Countably many point kernels suffice as targets for a Markov strategy. -/
theorem markov (h : LindelofGDeltaModification X) :
    CoverGames.Wins .point .one .current X := by
  let G (x : X) := {y : X | y ⤳ x}
  have he : ⋃₀ range G = univ := eq_univ_of_forall fun x ↦
    mem_sUnion.mpr ⟨G x, mem_range_self x, specializes_refl x⟩
  obtain ⟨D, hd, ht, hD⟩ := iff_covers.mp h _
    (forall_mem_range.mpr isGdelta_specializes) he
  choose f hf using fun U : D ↦ hd U.property
  have : Countable D := ht.to_subtype
  refine CoverGames.markov_iff_countable_targets.mpr ⟨range f, countable_range _, fun x ↦ ?_⟩
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hD.ge (mem_univ x))
  exact ⟨f ⟨U, hu⟩, mem_range_self _, (hf ⟨U, hu⟩).ge hx⟩

end TopologyByExample.LindelofGDeltaModification
