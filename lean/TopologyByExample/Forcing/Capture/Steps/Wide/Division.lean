/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Product.Filters
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Projection

/-!
# Splitting the preparation into two independent factors

The assignment of a preparation condition may meet both sides of a cut.
Its restrictions determine the compatibility constraints separately, so
the two projected filters are mutually generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E F X Y B a b c s t r p q j i f : ZFSet.{u}}

/-- A partition of an internal set into two internal pieces. -/
structure Division (V : Set ZFSet.{u}) (D E F : ZFSet.{u}) : Prop where
  /-- The whole set. -/
  whole : D ∈ V
  /-- The first piece. -/
  left : E ∈ V
  /-- The second piece. -/
  right : F ∈ V
  /-- The pieces cover the whole. -/
  eq : D = E ∪ F
  /-- They are disjoint. -/
  apart : ∀ i ∈ E, i ∉ F

namespace Division

variable (d : Division V D E F) {G : Set ZFSet.{u}}
include d

omit [TransitiveModel V] in
/-- Inclusion of the first piece. -/
theorem sub_left : E ⊆ D := fun _ h ↦ d.eq ▸ ZFSet.mem_union.mpr (.inl h)

omit [TransitiveModel V] in
/-- Inclusion of the second piece. -/
theorem sub_right : F ⊆ D := fun _ h ↦ d.eq ▸ ZFSet.mem_union.mpr (.inr h)

omit d [TransitiveModel V] in
/-- Partition at an arbitrary internal subset. -/
theorem cut (hD : D ∈ V) (hE : E ∈ V) (h : E ⊆ D) [TransitiveModel V] :
    Division V D E (D \ E) where
  whole := hD
  left := hE
  right := sdiff_mem hD hE
  eq := by
    ext i
    rw [ZFSet.mem_union, ZFSet.mem_sdiff]
    exact ⟨fun hi ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hi, hn⟩, fun he ↦ he.elim
      (fun h' ↦ h h') And.left⟩
  apart _ hi hh := (ZFSet.mem_sdiff.mp hh).2 hi

/-- Preparation conditions from the two sides are compatible. -/
theorem cross (hb : b ∈ (prep d.left true).P) (hc : c ∈ (prep d.right true).P) :
    (prep d.whole true).Compat b c := by
  refine (prep_compat (prep_mono d.whole d.sub_left hb)
    (prep_mono d.whole d.sub_right hc)).mpr ?_
  intro s hs t ht
  apply Agree.coherent
  intro i x y hi hj
  exact (d.apart i (dom_sub d.left ((mem_prep.mp hb).2.1 hs) (mem_dom.mpr ⟨x, hi⟩))
    (dom_sub d.right ((mem_prep.mp hc).2.1 ht) (mem_dom.mpr ⟨y, hj⟩))).elim

/-- The two projections can be strengthened independently. -/
theorem amalgamate (ha : a ∈ (prep d.whole true).P)
    (hb : (prep d.left true).Le b (trim V a E true))
    (hc : (prep d.right true).Le c (trim V a F true)) :
    ∃ x, (prep d.whole true).Le x a ∧ b ⊆ x ∧ c ⊆ x := by
  have hb' := prep_mono d.whole d.sub_left hb.mem_left
  have hc' := prep_mono d.whole d.sub_right hc.mem_left
  have hbc := union_prep hb' hc' ((prep_compat hb' hc').mp (d.cross hb.mem_left hc.mem_left))
  have hx : b ∪ c ∪ a ∈ (prep d.whole true).P := by
    refine union_prep hbc ha ?_
    intro s hs
    rcases ZFSet.mem_union.mp hs with h | h
    · exact (prep_compat hb' ha).mp (trim_compat ha d.sub_left hb) s h
    exact (prep_compat hc' ha).mp (trim_compat ha d.sub_right hc) s h
  exact ⟨_, prep_le.mpr ⟨hx, ha, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h))),
    fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))⟩

/-- The projection on the first side. -/
theorem first (hG : IsGeneric (prep d.whole true) G) :
    IsGeneric (prep d.left true) (prep_project d.left G true) :=
  prep_project_generic hG d.left d.sub_left

/-- The projection on the second side. -/
theorem snd (hG : IsGeneric (prep d.whole true) G) :
    IsGeneric (prep d.right true) (prep_project d.right G true) :=
  prep_project_generic hG d.right d.sub_right

/-- The two projected generics are mutually generic. -/
theorem product (hG : IsGeneric (prep d.whole true) G) :
    IsGeneric (prodPoset (prep d.left true) (prep d.right true))
      (joint (prep_project d.left G true) (prep_project d.right G true)) := by
  refine ⟨joint_filter (d.first hG).toIsFilter (d.snd hG).toIsFilter, ?_⟩
  intro A hA hd
  have hE := (prep d.left true).P_mem
  have hF := (prep d.right true).P_mem
  have hd' : Definable1 V fun x ↦ ∃ b ∈ (prep d.left true).P, ∃ c ∈ (prep d.right true).P,
      b ⊆ x ∧ c ⊆ x ∧ ZFSet.pair b c ∈ A := by zfdef
  obtain ⟨x, hx, ⟨b, hb, c, hc, hbx, hcx, hbc⟩, -⟩ :=
    hG.meets_definable_denseBelow hG.one_mem hd' (by
      intro a ha _
      obtain ⟨z, hz, hl⟩ := hd _ (ZFSet.pair_mem_prod.mpr ⟨trim_prep ha d.left,
        trim_prep ha d.right⟩)
      obtain ⟨b, hb, c, hc, rfl⟩ := ZFSet.mem_prod.mp hl.mem_left
      obtain ⟨h₁, h₂⟩ := prodPoset_le_iff.mp hl
      obtain ⟨x, hx, hb', hc'⟩ := d.amalgamate ha h₁ h₂
      exact ⟨x, hx.mem_left, hx, b, hb, c, hc, hb', hc', hz⟩)
  have hb' := prep_mono d.whole d.sub_left hb
  have hc' := prep_mono d.whole d.sub_right hc
  exact ⟨ZFSet.pair b c, mem_joint.mpr
    ⟨⟨hb, hG.upward hx hb' (prep_le.mpr ⟨hG.subset hx, hb', hbx⟩)⟩,
      ⟨hc, hG.upward hx hc' (prep_le.mpr ⟨hG.subset hx, hc', hcx⟩)⟩⟩, hbc⟩

end Division

end TopologyByExample.Forcing.CaptureWide
