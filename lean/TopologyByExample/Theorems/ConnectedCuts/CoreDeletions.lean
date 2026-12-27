/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CoreTransfer

/-!
# Comparing the components surviving two deletions

A closed countable subset of an ambient space restricts to a closed
countable subset of a subspace. If the omitted set is also closed and
countable, a relative deletion can instead be enlarged by all omitted
points. The latter operation identifies both remaining subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Kernels

open Conj5Restoration Conj5ClosedCoreObstruction

variable {X : Type*} [TopologicalSpace X] {Y : Set X}

/-- The trace of an ambient closed countable deletion. -/
def trace (Y : Set X) (S : ClosedCountable X) : ClosedCountable Y :=
  ⟨Subtype.val ⁻¹' S.val, S.property.1.preimage continuous_subtypeVal,
    S.property.2.preimage Subtype.val_injective⟩

/-- Enlarge a deletion in a subspace by all omitted points. -/
def augment (h : IsClosed Yᶜ) (hc : Yᶜ.Countable) (T : ClosedCountable Y) :
    ClosedCountable X := by
  refine ⟨Yᶜ ∪ Subtype.val '' T.val, ?_, hc.union (T.property.2.image _)⟩
  obtain ⟨F, hf, he⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range T.property.1
  rw [he, Subtype.range_coe, union_inter_distrib_left, compl_union_self, inter_univ]
  exact h.union hf

theorem augment_compl (h : IsClosed Yᶜ) (hc : Yᶜ.Countable) (T : ClosedCountable Y) :
    (augment h hc T).valᶜ = Subtype.val '' T.valᶜ := by
  ext x
  constructor
  · intro hx
    have hy : x ∈ Y := Classical.byContradiction fun hn ↦ hx (.inl hn)
    exact ⟨⟨x, hy⟩, fun ht ↦ hx (.inr ⟨_, ht, rfl⟩), rfl⟩
  rintro ⟨y, hy, rfl⟩ (hn | ⟨u, hu, he⟩)
  · exact hn y.property
  exact hy (Subtype.val_injective he ▸ hu)

variable [PolishSpace X] [BiconnectedSpace X]
  (hX : Good (univ : Set X)) (hn : NoCore X)
  [PolishSpace Y] [BiconnectedSpace Y] (hY : Good Y)

theorem survivor_image_subset (S : ClosedCountable X) (T : ClosedCountable Y)
    (hst : Subtype.val '' T.valᶜ ⊆ S.valᶜ) :
    Subtype.val '' survivingComponent (good_univ hY) (hn.subspace hY) T ⊆
      survivingComponent hX hn S := by
  apply survivingComponent_max hX hn S
  · exact (image_mono (survivingComponent_subset _ _ T)).trans hst
  · exact (survivingComponent_isPreconnected _ _ T).image _ continuous_subtypeVal.continuousOn
  exact (survivingComponent_nontrivial _ _ T).image Subtype.val_injective

theorem survivor_image_eq (S : ClosedCountable X) (T : ClosedCountable Y)
    (hst : Subtype.val '' T.valᶜ = S.valᶜ) :
    Subtype.val '' survivingComponent (good_univ hY) (hn.subspace hY) T =
      survivingComponent hX hn S := by
  apply Subset.antisymm (survivor_image_subset hX hn hY S T hst.subset)
  let C := survivingComponent hX hn S
  have hs : C ⊆ Subtype.val '' T.valᶜ := hst.symm ▸ survivingComponent_subset hX hn S
  have hy : C ⊆ Y := by
    intro x hx
    obtain ⟨y, _, rfl⟩ := hs hx
    exact y.property
  let E : Set Y := Subtype.val ⁻¹' C
  have he : Subtype.val '' E = C := by
    rw [show E = Subtype.val ⁻¹' C from rfl, Subtype.image_preimage_coe, inter_eq_right.mpr hy]
  have hp : IsPreconnected E := by
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [he]
    exact survivingComponent_isPreconnected hX hn S
  have ht : E ⊆ T.valᶜ := by
    intro y hy
    obtain ⟨z, hz, hz'⟩ := hs hy
    exact Subtype.val_injective hz' ▸ hz
  have hne : E.Nontrivial := by
    obtain ⟨x, hx, y, hy', hxy⟩ := survivingComponent_nontrivial hX hn S
    exact ⟨⟨x, hy hx⟩, hx, ⟨y, hy hy'⟩, hy', fun e ↦ hxy (congrArg Subtype.val e)⟩
  exact he.symm.subset.trans (image_mono
    (survivingComponent_max (good_univ hY) (hn.subspace hY) T ht hp hne))

end Kernels

end TopologyByExample.ConnectedCuts
