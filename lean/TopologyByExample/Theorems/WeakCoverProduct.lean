/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Tactic.TypeStar

/-!
# Weak Lindelöfness and a compact factor

The tube lemma puts the product of an open neighbourhood with the
compact factor inside a finite union of cover members. Countably many
of these neighbourhoods suffice for density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A weakly Lindelöf space times a compact space is weakly Lindelöf. -/
theorem weaklyLindelofSpace_prod_compact [WeaklyLindelofSpace X] [CompactSpace Y] :
    WeaklyLindelofSpace (X × Y) := by
  constructor
  intro U ho hu
  have tube (x : X) : ∃ s : Set X, IsOpen s ∧ x ∈ s ∧
      ∃ V ⊆ U, V.Finite ∧ s ×ˢ (univ : Set Y) ⊆ ⋃₀ V := by
    have hk : IsCompact ({x} ×ˢ (univ : Set Y)) := isCompact_singleton.prod isCompact_univ
    obtain ⟨V, hv, hf, hcov⟩ := hk.elim_finite_subcover_image (c := id) ho
      (by simp only [id, ← sUnion_eq_biUnion, hu, subset_univ])
    simp only [id, ← sUnion_eq_biUnion] at hcov
    obtain ⟨s, t, hs, _, hx, ht, hst⟩ := generalized_tube_lemma isCompact_singleton
      isCompact_univ (isOpen_sUnion fun v h ↦ ho v (hv h)) hcov
    exact ⟨s, hs, hx rfl, V, hv, hf, fun p hp ↦ hst ⟨hp.1, ht hp.2⟩⟩
  choose s hs hx V hv hf hcov using tube
  obtain ⟨A, ha, hd⟩ := WeaklyLindelofSpace.elim s hs (fun x ↦ ⟨x, hx x⟩)
  refine ⟨⋃ x ∈ A, V x, iUnion₂_subset fun x _ ↦ hv x,
    ha.biUnion fun x _ ↦ (hf x).countable, (hd.prod dense_univ).mono ?_⟩
  intro p hp
  obtain ⟨x, hxa, hpx⟩ := mem_iUnion₂.mp hp.1
  obtain ⟨u, hu, hpu⟩ := mem_sUnion.mp (hcov x ⟨hpx, hp.2⟩)
  exact mem_sUnion.mpr ⟨u, mem_iUnion₂.mpr ⟨x, hxa, hu⟩, hpu⟩

/-- The same conclusion holds with a compact first factor. -/
theorem weaklyLindelofSpace_compact_prod [CompactSpace X] [WeaklyLindelofSpace Y] :
    WeaklyLindelofSpace (X × Y) :=
  (WeaklyLindelofSpace.invariant (Homeomorph.prodComm Y X)).mp weaklyLindelofSpace_prod_compact

end TopologyByExample
