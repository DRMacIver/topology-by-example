/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipOverlap
public import TopologyByExample.Theorems.ArtinianTipMotion
public import TopologyByExample.Theorems.ArtinianCrownModels

/-!
# The common part of a paired extension

In the paired extension with added initial chains, only the links
and the tips fail to lie below all tips. The common part is
ultraconnected if the original space is, and the link of each
tip has a greatest predecessor in this part.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipPair

universe u

open MinChains (Marks)
open TipProduct (Base common base_spec)
open ChainAttachment (old_spec project continuous_project spec_project)

variable {X : Type u} [TopologicalSpace X] [Nontrivial (Marks X)] {k : ℕ}

/-- The tips exhaust the closed points even after adding initial chains. -/
noncomputable def endpoints (k : ℕ) : Marks X ≃ closedPoints (Model X k) := by
  let f : Marks X → closedPoints (Model X k) := fun i ↦
    ⟨ChainAttachment.old (tip i), ChainAttachment.old_isClosed.mpr (closed_tip i)⟩
  refine Equiv.ofBijective f ⟨fun i j h ↦ tip.inj (ChainAttachment.old.inj
    (congrArg Subtype.val h)), ?_⟩
  rintro ⟨z | ⟨i, j⟩, hz⟩
  · obtain ⟨l, rfl⟩ := (closed_iff _).mp (ChainAttachment.old_isClosed.mp hz)
    exact ⟨l, rfl⟩
  exact ((ChainAttachment.arm_isClosed.mp hz).2.false).elim

private def fromX (k : ℕ) (x : X) : Base (Model X k) :=
  ⟨ChainAttachment.old (old x), fun h ↦ by
    obtain ⟨i, hi⟩ := (closed_iff _).mp (ChainAttachment.old_isClosed.mp h)
    contradiction⟩

private def wire (k : ℕ) (i : Marks X) : Base (Model X k) :=
  ⟨ChainAttachment.old (link i), fun h ↦ by
    obtain ⟨j, hj⟩ := (closed_iff _).mp (ChainAttachment.old_isClosed.mp h)
    contradiction⟩

private theorem wired (i : Marks X) : (wire k i).val ⤳ (endpoints k i).val :=
  old_spec.mpr (to_tip i)

/-- The link gives a nonclosed point below each tip and no other. -/
theorem linked : TipProduct.Linked (Model X k) := by
  intro t
  obtain ⟨i, rfl⟩ := (endpoints k).surjective t
  refine ⟨wire k i, wired i, fun s hs ↦ ?_⟩
  obtain ⟨j, rfl⟩ := (endpoints k).surjective s
  exact congrArg (endpoints k) (link_tip (old_spec.mp hs)).symm

private theorem fromX_mem (x : X) : fromX k x ∈ common (Model X k) := by
  intro t
  obtain ⟨i, rfl⟩ := (endpoints k).surjective t
  exact old_spec.mpr (across x i)

private theorem image_common (c : common (Model X k)) :
    ∃ x : X, project c.val.val = old x := by
  have h (j : Marks X) : project c.val.val ⤳ tip j :=
    (c.property (endpoints k j)).map continuous_project
  cases he : project c.val.val with
  | old x => exact ⟨x, rfl⟩
  | link i =>
    obtain ⟨j, hj⟩ := exists_ne i
    exact (hj (link_tip (he ▸ h j)).symm).elim
  | tip i =>
    obtain ⟨j, hj⟩ := exists_ne i
    have hs : tip i ⤳ tip j := he ▸ h j
    exact (hj (tip.inj (hs.mem_closed (closed_tip i) (mem_singleton _)))).elim

/-- The original space supplies common points below every tip. -/
theorem has_common [Nonempty X] : Nonempty (common (Model X k)) :=
  ⟨⟨_, fromX_mem (Classical.arbitrary X)⟩⟩

/-- The common part is ultraconnected whenever the original space is. -/
theorem ultra_common [UltraconnectedSpace X] : UltraconnectedSpace (common (Model X k)) := by
  rw [ultraconnectedSpace_iff_exists_specializes]
  intro c d
  obtain ⟨x, hx⟩ := image_common c
  obtain ⟨y, hy⟩ := image_common d
  obtain ⟨z, hz, hz'⟩ := ultraconnectedSpace_iff_exists_specializes.mp
    (inferInstance : UltraconnectedSpace X) x y
  refine ⟨⟨_, fromX_mem z⟩, IsInducing.subtypeVal.specializes_iff.mp (base_spec.mpr ?_),
    IsInducing.subtypeVal.specializes_iff.mp (base_spec.mpr ?_)⟩
  · refine (spec_project rfl c.val.val).trans ?_
    rw [hx]
    exact old_spec.mpr (hz.map old_open.continuous)
  refine (spec_project rfl d.val.val).trans ?_
  rw [hy]
  exact old_spec.mpr (hz'.map old_open.continuous)

omit [Nontrivial (Marks X)] in
private theorem mark_original (i : Marks (TipPair X)) : ∃ x : X, i.val = old x := by
  rcases i with ⟨x | j | j, hi⟩
  · exact ⟨x, rfl⟩
  · have := (to_link j).mem_open hi (mem_singleton _)
    contradiction
  have := (to_tip j).mem_open hi (mem_singleton _)
  contradiction

private theorem common_or_wire (d : Base (Model X k)) :
    d ∈ common (Model X k) ∨ ∃ i, d = wire k i := by
  rcases d with ⟨(x | i | i) | ⟨j, l⟩, hd⟩
  · exact Or.inl (fromX_mem x)
  · exact Or.inr ⟨i, rfl⟩
  · exact (hd (ChainAttachment.old_isClosed.mpr (closed_tip i))).elim
  left
  intro t
  obtain ⟨i, rfl⟩ := (endpoints k).surjective t
  obtain ⟨x, hx⟩ := mark_original j
  exact ChainAttachment.across.mpr ⟨le_top, hx.symm ▸ across x i⟩

/-- Lowering each link to the associated mark gives a greatest common predecessor. -/
theorem lower_links : TipProduct.HasProjection (Model X k) := by
  intro d
  rcases common_or_wire d with h | ⟨i, rfl⟩
  · exact ⟨⟨d, h⟩, specializes_rfl, fun _ ↦ id⟩
  refine ⟨⟨_, fromX_mem i.val⟩, base_spec.mpr (old_spec.mpr (to_link i)), fun c hc ↦ ?_⟩
  obtain ⟨x, hx⟩ := image_common c
  have h : project c.val.val ⤳ link i := (base_spec.mp hc).map continuous_project
  rw [hx] at h
  rw [below_link h] at hx
  have he := spec_project rfl c.val.val
  rw [hx] at he
  exact base_spec.mpr he

end TopologyByExample.TipPair
