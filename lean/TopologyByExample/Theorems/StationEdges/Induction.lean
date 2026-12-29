/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Disjoint compact induction

A local construction on a compact totally disconnected set can be
applied on finitely many disjoint compact pieces. Use ordinary compact
induction with an auxiliary clopen set controlling all of its clopen
subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FixedPointIndex.Stations

/-- A property stable under disjoint compact unions can be checked on
small compact subsets of a compact totally disconnected set. -/
theorem compact_induction {V : Type*} [TopologicalSpace V] [T2Space V]
    {C : Set V} (hc : IsCompact C) (ht : IsTotallyDisconnected C)
    (P : Set V → Prop) (he : P ∅)
    (hu : ∀ A B, IsCompact A → IsCompact B → Disjoint A B → P A → P B → P (A ∪ B))
    (hl : ∀ x ∈ C, ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ S ⊆ U, IsCompact S → S ⊆ C → P S) :
    P C := by
  let : CompactSpace C := isCompact_iff_compactSpace.mp hc
  let : TotallyDisconnectedSpace C := totallyDisconnectedSpace_subtype_iff.mpr ht
  let f : C → V := Subtype.val
  let Q (T : Set C) := ∃ A : Set C, IsClopen A ∧ T ⊆ A ∧
    ∀ S ⊆ A, IsClopen S → P (f '' S)
  have hk (A : Set C) (ha : IsClopen A) : IsCompact (f '' A) :=
    ha.1.isCompact.image continuous_subtypeVal
  have q : Q univ := by
    refine isCompact_univ.induction_on (p := Q) ?_ ?_ ?_ ?_
    · refine ⟨∅, isClopen_empty, Subset.rfl, fun S hs _ ↦ ?_⟩
      rwa [subset_empty_iff.mp hs, image_empty]
    · rintro S T hs ⟨A, ha, hT, h⟩
      exact ⟨A, ha, hs.trans hT, h⟩
    · rintro S T ⟨A, ha, hs, HA⟩ ⟨B, hb, ht, HB⟩
      refine ⟨A ∪ B, ha.union hb, union_subset_union hs ht, fun R hr hR ↦ ?_⟩
      have h₁ := hR.inter ha
      have h₂ := hR.inter ha.compl
      have hb' : R ∩ Aᶜ ⊆ B := fun _ hx ↦ (hr hx.1).resolve_left hx.2
      have hd : Disjoint (f '' (R ∩ A)) (f '' (R ∩ Aᶜ)) := by
        rw [disjoint_left]
        rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hyx⟩
        exact hy.2 ((show y = x from Subtype.ext hyx).symm ▸ hx.2)
      have h := hu _ _ (hk _ h₁) (hk _ h₂) hd (HA _ inter_subset_right h₁) (HB _ hb' h₂)
      rwa [← image_union, ← inter_union_distrib_left, union_compl_self, inter_univ] at h
    · intro x _
      obtain ⟨U, ho, hx, h⟩ := hl x x.property
      obtain ⟨A, ha, hA, hs⟩ :=
        exists_isClopen_mem_of_isOpen
          (ho.preimage (show Continuous f from continuous_subtypeVal)) hx
      refine ⟨A, mem_nhdsWithin_of_mem_nhds (ha.2.mem_nhds hA), A, ha, Subset.rfl,
        fun S hS h' ↦ h _ (image_subset_iff.mpr (hS.trans hs)) (hk S h') ?_⟩
      rintro _ ⟨z, _, rfl⟩
      exact z.property
  obtain ⟨A, -, hA, h⟩ := q
  simpa only [f, image_univ, Subtype.range_val] using h _ hA isClopen_univ

end TopologyByExample.FixedPointIndex.Stations
