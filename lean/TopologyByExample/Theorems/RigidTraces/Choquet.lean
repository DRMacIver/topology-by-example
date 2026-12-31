/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Diagonal
public import TopologyByExample.Theorems.ChoquetGDelta
public import TopologyByExample.Theorems.DenseSets

/-!
# Strongly Choquet subspaces of nodec spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

variable {X : Type*} [TopologicalSpace X]

/-- Every meagre set in a nodec space is Fσ. -/
theorem meagre_compl_gdelta (hn : NodecSpace X) {M : Set X} (h : IsMeagre M) :
    IsGδ Mᶜ := by
  obtain ⟨T, ht, hc, rfl⟩ := isMeagre_iff_eq_countable_union_isNowhereDense.mp h
  rw [compl_sUnion]
  refine ⟨_, ?_, hc.image _, rfl⟩
  rintro _ ⟨t, hm, rfl⟩
  exact (hn t (ht _ hm)).isOpen_compl

/-- A strongly Choquet subspace of a nodec space where the diagonal
and every closed set are Gδ is Gδ itself. -/
theorem gdelta_of_strong [GDeltaSpace X] (hn : NodecSpace X) (hg : IsGδ (diagonal X))
    {S : Set X} [StronglyChoquetSpace S] : IsGδ S := by
  obtain ⟨D, hd, hs⟩ := MeasureInterval.dense_tests (IsInducing.subtypeVal (t := S)) hg
  rw [Subtype.range_val] at hs
  have hm : IsMeagre (closure S \ S) := by
    filter_upwards [countable_iInter_mem.mpr
      (fun n ↦ residual_of_dense_open (hd n).1 (hd n).2)] with x hx
    exact fun h ↦ h.2 (hs ⟨h.1, hx⟩)
  have he : S = closure S ∩ (closure S \ S)ᶜ := by
    have h : S ⊆ closure S := subset_closure
    grind
  rw [he]
  exact (GDeltaSpace.out isClosed_closure).inter (meagre_compl_gdelta hn hm)

/-- In particular the strongly Choquet subspaces are exactly the Gδ
subspaces when the whole space is strongly Choquet as well. -/
theorem strong_gdelta [GDeltaSpace X] [StronglyChoquetSpace X]
    (hn : NodecSpace X) (hg : IsGδ (diagonal X)) (S : Set X) :
    StronglyChoquetSpace S ↔ IsGδ S :=
  ⟨fun _ ↦ gdelta_of_strong hn hg, LuzinResolution.Choquet.subspace⟩

end TopologyByExample.RigidTraces
