/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Closed constraints on compact sets between two fibres

Inclusion is a closed condition when the smaller fibre is lower
semicontinuous and the larger one has closed graph. Apply the
criterion twice to a variable nonempty compact set with upper
and lower constraints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {A B : X → Set Y}

/-- A point witnessing a failed inclusion persists if the lower
fibre keeps meeting every open set it meets and the upper fibre
has closed graph. -/
theorem isClosed_setOf_subset_of_open_hits_of_isClosed_graph
    (ha : ∀ U : Set Y, IsOpen U → IsOpen {x | (A x ∩ U).Nonempty})
    (hb : IsClosed {p : X × Y | p.2 ∈ B p.1}) : IsClosed {x | A x ⊆ B x} := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  obtain ⟨y, hy, hn⟩ := Set.not_subset.mp (show ¬ A x ⊆ B x from hx)
  obtain ⟨U, hu, V, hv, hs⟩ := mem_nhds_prod_iff.mp
    (hb.isOpen_compl.mem_nhds (show (x, y) ∈ _ from hn))
  have hi := ha (interior V) isOpen_interior
  filter_upwards [hu, hi.mem_nhds (show x ∈ _ from
    ⟨y, hy, mem_interior_iff_mem_nhds.mpr hv⟩)] with a hau h
  obtain ⟨b, hb, hbv⟩ := h
  exact fun he ↦ hs (show (a, b) ∈ U ×ˢ V from ⟨hau, interior_subset hbv⟩) (he hb)

/-- The graph of the condition that a compact set lie between
a lower semicontinuous fibre and a fibre with closed graph. -/
theorem isClosed_setOf_compact_between [T2Space Y]
    (ha : ∀ U : Set Y, IsOpen U → IsOpen {x | (A x ∩ U).Nonempty})
    (hb : IsClosed {p : X × Y | p.2 ∈ B p.1}) :
    IsClosed {p : NonemptyCompacts Y × X | A p.2 ⊆ p.1 ∧ (p.1 : Set Y) ⊆ B p.2} := by
  rw [ofPred_and]
  apply IsClosed.inter
  · refine isClosed_setOf_subset_of_open_hits_of_isClosed_graph
      (A := fun p : NonemptyCompacts Y × X ↦ A p.2) (B := fun p ↦ p.1)
      (fun U hu ↦ (ha U hu).preimage continuous_snd) ?_
    exact NonemptyCompacts.isClosed_setOfPred_mem.preimage
      (continuous_snd.prodMk continuous_fst.fst)
  refine isClosed_setOf_subset_of_open_hits_of_isClosed_graph
    (A := fun p : NonemptyCompacts Y × X ↦ p.1) (B := fun p ↦ B p.2)
    (fun _ hu ↦ (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hu).preimage continuous_fst) ?_
  exact hb.preimage (continuous_fst.snd.prodMk continuous_snd)

end TopologyByExample
