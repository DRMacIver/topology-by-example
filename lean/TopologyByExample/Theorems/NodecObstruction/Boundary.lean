/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecObstruction.Clopen

/-!
# Discarding the boundaries of a countable π-base

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecObstruction

open Cardinals SetTheory

variable {X : Type*} [TopologicalSpace X]

/-- The part of a set dense in an open subset of the ambient space. -/
def core (Y : Set X) := Y ∩ interior (closure Y)

theorem remainder (Y : Set X) : IsNowhereDense (Y \ core Y) := by
  have hd : IsNowhereDense (frontier (closure Y)) :=
    isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier isClosed_closure)
  apply hd.mono
  exact fun _ h ↦ ⟨subset_closure (subset_closure h.1), fun hy ↦ h.2 ⟨h.1, hy⟩⟩

theorem meets {Y U : Set X} (ho : IsOpen U) (hn : U.Nonempty)
    (hs : U ⊆ interior (closure Y)) : (U ∩ core Y).Nonempty := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, hy, h⟩ := mem_closure_iff.mp (interior_subset (hs hx)) U ho hx
  exact ⟨y, hy, h, hs hy⟩

/-- The restriction of an ambient nowhere dense set is nowhere dense in the core. -/
theorem restrict {Y M : Set X} (hm : IsNowhereDense M) :
    IsNowhereDense ((Subtype.val : core Y → X) ⁻¹' M) := by
  apply IsNowhereDense.mono (preimage_mono (subset_closure (s := M)))
  rw [(isClosed_closure.preimage continuous_subtypeVal).isNowhereDense_iff]
  apply not_nonempty_iff_eq_empty.mp
  rintro ⟨x, hx⟩
  obtain ⟨V, hxv, hv, hs⟩ := mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
  have hd := interior_eq_empty_iff_dense_compl.mp hm
  have ht := dense_iff_inter_open.mp hd _ (hu.inter isOpen_interior)
    ⟨x.val, hs, x.property.2⟩
  obtain ⟨z, ⟨⟨hz, -⟩, hn⟩, hy⟩ := meets
    ((hu.inter isOpen_interior).inter isClosed_closure.isOpen_compl) ht
    (fun _ h ↦ h.1.2)
  exact hn (hxv (show (⟨z, hy⟩ : core Y) ∈ Subtype.val ⁻¹' U from hz))

theorem no_singletons {Y : Set X} (hp : ∀ y ∈ Y, IsNowhereDense ({y} : Set X))
    (x : core Y) : IsNowhereDense ({x} : Set (core Y)) := by
  have h := restrict (Y := Y) (hp x.val x.property.1)
  exact h.mono (singleton_subset_iff.mpr rfl)

theorem clopen_trace {Y b : Set X} (hb : IsOpen b) (hY : ∀ y ∈ Y, y ∉ frontier b) :
    IsClopen ((Subtype.val : core Y → X) ⁻¹' b) := by
  have h : (Subtype.val : core Y → X) ⁻¹' b = Subtype.val ⁻¹' closure b := by
    refine Subset.antisymm (preimage_mono subset_closure) fun x hx ↦ ?_
    by_contra he
    apply hY _ x.property.1
    rw [hb.frontier_eq]
    exact ⟨hx, he⟩
  exact ⟨h.symm ▸ isClosed_closure.preimage continuous_subtypeVal,
    hb.preimage continuous_subtypeVal⟩

/-- The original π-base restricts to clopen tests on the core of
any set missing the boundaries. -/
def code {B : Set (Set X)} (hb : IsPiBase B) (hc : B.Countable)
    {Y : Set X} (hY : ∀ y ∈ Y, ∀ b ∈ B, y ∉ frontier b) : Code (core Y) where
  I := B
  countable := hc.to_subtype
  test i := ⟨_, clopen_trace (hb.1 _ i.property).1 fun y hy ↦ hY y hy _ i.property⟩
  refines := by
    rintro V hv ⟨x, hx⟩
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
    obtain ⟨b, h, hs⟩ := hb.2 _ (hu.inter isOpen_interior) ⟨x.val, hx, x.property.2⟩
    obtain ⟨y, hy, hm⟩ := meets (hb.1 b h).1 (hb.1 b h).2 (fun _ hz ↦ (hs hz).2)
    exact ⟨⟨b, h⟩, ⟨⟨y, hm⟩, hy⟩, fun _ hz ↦ (hs hz).1⟩

end TopologyByExample.NodecObstruction
