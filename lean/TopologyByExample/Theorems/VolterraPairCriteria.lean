/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.TypeStar

/-!
# Ordered neighbourhoods and local finiteness

Comparison in the specialisation preorder gives common points of dense
Gδ sets. A finite neighbourhood contains a minimal nonempty open set,
which leads to a locally finite π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Disjoint dense Gδ sets witness resolvability. -/
theorem ResolvableSpace.of_not_weaklyVolterra (h : ¬ WeaklyVolterraSpace X) :
    ResolvableSpace X := by
  unfold WeaklyVolterraSpace at h
  push Not at h
  obtain ⟨A, B, da, _, db, _, he⟩ := h
  exact ⟨A, B, da, db, disjoint_iff_inter_eq_empty.mpr he⟩

private theorem mem_of_specializes {A : Set X} (ha : IsGδ A) {x y : X} (h : x ⤳ y)
    (hy : y ∈ A) : x ∈ A := by
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  exact mem_iInter.mpr fun n ↦ h.mem_open (hu n) (mem_iInter.mp hy n)

/-- Dense Gδ sets in a hereditarily connected space have dense intersection. -/
theorem VolterraSpace.of_hereditarilyConnected [HereditarilyConnectedSpace X] :
    VolterraSpace X := by
  intro A B da ga db gb
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨x, hx, ha⟩ := da.inter_open_nonempty U hu hn
  obtain ⟨y, hy, hb⟩ := db.inter_open_nonempty U hu hn
  rcases HereditarilyConnectedSpace.specializes_or_specializes x y with h | h
  · exact ⟨x, hx, ha, mem_of_specializes gb h hb⟩
  exact ⟨y, hy, mem_of_specializes ga h ha, hb⟩

/-- In a locally finite space the minimal nonempty open sets form a locally finite π-base. -/
theorem SigmaLocallyFinitePiBase.of_locallyFinite [LocallyFiniteSpace X] :
    SigmaLocallyFinitePiBase X := by
  let B := {V : Set X | Minimal (fun W ↦ IsOpen W ∧ W.Nonempty) V}
  have hl : LocallyFinite (fun b : B ↦ b.val) := by
    intro x
    obtain ⟨V, hv, hf⟩ := LocallyFiniteSpace.out x
    refine ⟨interior V, isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hv), ?_⟩
    apply (hf.powerset.preimage (f := fun b : B ↦ b.val) Subtype.val_injective.injOn).subset
    intro b hb
    have hmin : Minimal (fun W ↦ IsOpen W ∧ W.Nonempty) b.val := b.property
    have hs : b.val ⊆ b.val ∩ interior V := hmin.2
      ⟨hmin.1.1.inter isOpen_interior, hb⟩
      inter_subset_left
    exact fun _ hy ↦ interior_subset (hs hy).2
  refine of_indexed (F := fun _ (b : B) ↦ b.val) (fun _ b ↦ b.property.1.1) (fun _ ↦ hl) ?_
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hf⟩ := LocallyFiniteSpace.out x
  let S := {W : Set X | IsOpen W ∧ W.Nonempty ∧ W ⊆ U ∩ V}
  have hsf : S.Finite := hf.powerset.subset fun _ hw ↦ hw.2.2.trans inter_subset_right
  have hsn : S.Nonempty := ⟨U ∩ interior V, hu.inter isOpen_interior,
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr hv⟩, inter_subset_inter_right U interior_subset⟩
  obtain ⟨W, ⟨ho, hn, hs⟩, hm⟩ := hsf.exists_minimal hsn
  have hw : W ∈ B := ⟨⟨ho, hn⟩, fun _ he ha ↦ hm ⟨he.1, he.2, ha.trans hs⟩ ha⟩
  exact ⟨0, ⟨W, hw⟩, hn, hs.trans inter_subset_left⟩

end TopologyByExample
