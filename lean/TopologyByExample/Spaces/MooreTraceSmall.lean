/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Choosing a small part of a prescribed base

Choose an intermediate member, when possible, for each pair of elements
of a fixed small base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace

variable {X : Type} [TopologicalSpace X] {κ : Cardinal} {B D : Set (Set X)}

theorem small_subfamily (hb : IsTopologicalBasis B) (hs : #B ≤ κ) (hk : ℵ₀ ≤ κ)
    (hd : IsTopologicalBasis D) :
    ∃ E ⊆ D, IsTopologicalBasis E ∧ #E ≤ κ := by
  let P := {p : B × B // ∃ V ∈ D, p.1.val ⊆ V ∧ V ⊆ p.2.val}
  choose V hv hl hr using fun p : P ↦ p.property
  have he : range V ⊆ D := range_subset_iff.mpr hv
  refine ⟨range V, he, ?_, mk_range_le.trans ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ hd.isOpen (he h)) ?_
    intro x U hx hu
    obtain ⟨W, hw, hp, hW⟩ := hb.exists_subset_of_mem_open hx hu
    obtain ⟨S, hs, hq, hS⟩ := hd.exists_subset_of_mem_open hp (hb.isOpen hw)
    obtain ⟨T, ht, hx', hT⟩ := hb.exists_subset_of_mem_open hq (hd.isOpen hs)
    let p : P := ⟨(⟨T, ht⟩, ⟨W, hw⟩), S, hs, hT, hS⟩
    exact ⟨_, mem_range_self p, hl p hx', (hr p).trans hW⟩
  refine (mk_le_of_injective (f := fun p : P ↦ p.val) Subtype.val_injective).trans ?_
  rw [mk_prod, lift_id]
  exact mul_le_of_le hk hs hs

end TopologyByExample.MooreTraces
