/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.VolterraSpaces
import all TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CechCompleteCoordinates

/-!
# Basically disconnected almost P-spaces

The boundary of each cozero set is a Gδ with empty interior.
In the completely regular case the cozero sets give a base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AlmostPSpace

variable {X : Type*} [TopologicalSpace X] [BasicallyDisconnectedSpace X]

/-- The closure of a cozero set cannot add a nonempty Gδ. -/
theorem isClosed_cozero (h : AlmostPSpace X) {U : Set X} (hu : IsCozero U) :
    IsClosed U := by
  have ho := BasicallyDisconnectedSpace.out U hu
  obtain ⟨f, hf, he⟩ := hu
  have hg : IsGδ Uᶜ := he ▸ isClosed_singleton.isGδ.preimage hf
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hnx
  obtain ⟨y, hy⟩ := h _ (ho.isGδ.inter hg) ⟨x, hx, hnx⟩
  obtain ⟨z, hz, hm⟩ :=
    mem_closure_iff.mp (interior_subset hy).1 _ isOpen_interior hy
  exact (interior_subset hz).2 hm

/-- A completely regular basically disconnected almost P-space is a P-space. -/
theorem pSpace [CompletelyRegularSpace X] (h : AlmostPSpace X) : PSpace X := by
  constructor
  intro A ha
  obtain ⟨U, ho, rfl⟩ := ha.eq_iInter_nat
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  choose V hv h₁ h₂ using fun n ↦ exists_cozero_of_lindelof
    (isCompact_singleton (x := x)).isLindelof (ho n) (singleton_subset_iff.mpr (mem_iInter.mp hx n))
  have hV (n) : IsClopen (V n) := ⟨h.isClosed_cozero (hv n), (hv n).isOpen⟩
  have ht : IsOpen (⋂ n, V n) := by
    rw [← isClosed_compl_iff, compl_iInter, ← sUnion_range]
    exact h.isClosed_cozero (isCozero_sUnion (countable_range _)
      (forall_mem_range.mpr fun n ↦ clopen_zero (hV n).compl.compl))
  exact Filter.mem_of_superset (ht.mem_nhds (mem_iInter.mpr fun n ↦
    h₁ n (mem_singleton x))) (iInter_mono h₂)

end TopologyByExample.AlmostPSpace
