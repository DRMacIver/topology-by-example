/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigmaDiagonal
public import TopologyByExample.Theorems.LindelofDeleted

/-!
# Productively Lindelöf spaces with countably many separating open sets

A second countable topology on a copy of a given subset makes the graph
of the inclusion closed. This makes the original subset Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ProductivelyLindelof

variable {X : Type*} [TopologicalSpace X]

/-- Countably many open sets separating all ordered pairs suffice for
hereditary Lindelöfness in a productively Lindelöf space. -/
theorem hereditarily_of_separating (h : ProductivelyLindelof X)
    {S : Set (Set X)} (hc : S.Countable) (ho : ∀ U ∈ S, IsOpen U)
    (hs : ∀ x y : X, x ≠ y → ∃ U ∈ S, x ∈ U ∧ y ∉ U) :
    HereditarilyLindelofSpace X := by
  refine ⟨fun A _ ↦ ?_⟩
  let V (U : Set X) := {y : A | y.val ∉ U}
  let : TopologicalSpace A := generateFrom (V '' S)
  have : SecondCountableTopology A := ⟨_, hc.image V, rfl⟩
  have : LindelofSpace (X × A) := h A inferInstance
  let G := {p : X × A | p.1 = p.2.val}
  have hg : IsClosed G := by
    apply isOpen_compl_iff.mp
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    obtain ⟨U, hU, hx, hy⟩ := hs p.1 p.2.val hp
    have hv : IsOpen (V U) := isOpen_generateFrom_of_mem ⟨U, hU, rfl⟩
    refine ⟨U ×ˢ V U, ?_, (ho U hU).prod hv, hx, hy⟩
    exact fun q hq he ↦ hq.2 ((show q.1 = q.2.val from he) ▸ hq.1)
  have he : Prod.fst '' G = A := by
    refine Subset.antisymm (image_subset_iff.mpr fun p hp ↦ ?_)
      fun x hx ↦ ⟨(x, ⟨x, hx⟩), rfl, rfl⟩
    change p.1 ∈ A
    rw [show p.1 = p.2.val from hp]
    exact p.2.property
  exact he ▸ hg.isLindelof.image continuous_fst

/-- The deleted square provides the separating sets in a Hausdorff space. -/
theorem hereditarily_of_deleted [T2Space X] (h : ProductivelyLindelof X)
    (hd : LindelofDeletedSquare X) : HereditarilyLindelofSpace X := by
  obtain ⟨S, hc, ho, hs⟩ := exists_separating_of_lindelof_deleted_square hd
  apply h.hereditarily_of_separating hc ho
  intro x y hxy
  obtain ⟨U, hU, hx, hy⟩ := hs x y hxy
  exact ⟨U, hU, hx, fun h ↦ hy (subset_closure h)⟩

end TopologyByExample.ProductivelyLindelof
