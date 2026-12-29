/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Filters

/-!
# The Boolean operations on labels

The set of points accepting a code respects union, intersection and
difference. Two disjoint labels can therefore be recognized by testing
whether the intersection of their codes is null.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B T U : ZFSet.{u}}

/-- The set of ultrafilters that contain a given code. -/
def label (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) :=
  ZFSet.sep (fun U ↦ T ∈ U) (points V)

theorem Code.label_mem (ht : Code V T) : label V T ∈ V := by
  have hm := ht.mem
  exact sep_mem_of_definable (by zfdef) points_mem

theorem mem_label : U ∈ label V T ↔ U ∈ points V ∧ T ∈ U := ZFSet.mem_sep

theorem Code.empty (ht : Code V T) : label V T = ∅ ↔ Null T := by
  constructor
  · intro he
    by_contra hn
    obtain ⟨U, hu, h⟩ := ht.has_point hn
    have hm : U ∈ label V T := mem_label.mpr ⟨hu, h⟩
    exact ZFSet.notMem_empty _ (he ▸ hm)
  · intro hn
    refine ZFSet.ext fun U ↦ iff_of_false ?_ (ZFSet.notMem_empty _)
    intro hu
    obtain ⟨h, ht⟩ := mem_label.mp hu
    exact point_positive h ht hn

theorem Code.two (ht : Code V T) (hu : U ∈ points V) (ha : A ∈ U) (hb : B ∈ U)
    (h : ∀ s ∈ A, s ∈ B → s ∈ T) : T ∈ U := by
  refine (mem_points.mp hu).1.mem_of_finite ((Set.finite_singleton B).insert A)
    ?_ ht.mem ht.sub fun s _ hs ↦ h s (hs A (.inl rfl)) (hs B (.inr rfl))
  intro S hs
  rcases hs with rfl | h
  · exact ha
  exact (Set.mem_singleton_iff.mp h).symm ▸ hb

theorem Code.upward (ht : Code V T) (hu : U ∈ points V) (ha : A ∈ U) (h : A ⊆ T) : T ∈ U :=
  ht.two hu ha ha fun _ h' _ ↦ h h'

theorem label_top : label V rndBinSeqs = points V := by
  refine ZFSet.ext fun U ↦ mem_label.trans ⟨And.left, fun hu ↦ ⟨hu, ?_⟩⟩
  exact (mem_points.mp hu).1.mem_of_finite Set.finite_empty (by simp)
    rndBinSeqs_mem (fun _ h ↦ h) fun _ h _ ↦ h

theorem label_union (ha : Code V A) (hb : Code V B) :
    label V (A ∪ B) = label V A ∪ label V B := by
  refine ZFSet.ext fun U ↦ ?_
  rw [ZFSet.mem_union, mem_label, mem_label, mem_label]
  constructor
  · rintro ⟨hu, hh⟩
    rcases (mem_points.mp hu).1.decides _ ha.mem ha.sub with h | h
    · exact .inl ⟨hu, h⟩
    exact .inr ⟨hu, hb.two hu hh h fun _ hx hy ↦
      (ZFSet.mem_union.mp hx).resolve_left (ZFSet.mem_sdiff.mp hy).2⟩
  rintro (⟨hu, h⟩ | ⟨hu, h⟩)
  · exact ⟨hu, (ha.union hb).upward hu h fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩
  exact ⟨hu, (ha.union hb).upward hu h fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩

theorem label_inter (ha : Code V A) (hb : Code V B) :
    label V (A ∩ B) = label V A ∩ label V B := by
  refine ZFSet.ext fun U ↦ ?_
  rw [ZFSet.mem_inter, mem_label, mem_label, mem_label]
  constructor
  · rintro ⟨hu, h⟩
    exact ⟨⟨hu, ha.upward hu h fun _ hx ↦ (ZFSet.mem_inter.mp hx).1⟩,
      ⟨hu, hb.upward hu h fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩⟩
  rintro ⟨⟨hu, h⟩, _, h'⟩
  exact ⟨hu, (ha.inter hb).two hu h h' fun _ hx hy ↦ ZFSet.mem_inter.mpr ⟨hx, hy⟩⟩

theorem label_diff (ha : Code V A) (hb : Code V B) :
    label V (A \ B) = label V A \ label V B := by
  refine ZFSet.ext fun U ↦ ?_
  rw [ZFSet.mem_sdiff, mem_label, mem_label, mem_label]
  constructor
  · rintro ⟨hu, hh⟩
    refine ⟨⟨hu, ha.upward hu hh fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1⟩, fun h ↦ ?_⟩
    have he := (code_bot (V := V)).two hu hh h.2 fun _ hx hy ↦
      ((ZFSet.mem_sdiff.mp hx).2 hy).elim
    exact point_positive hu he null_empty
  rintro ⟨⟨hu, hh⟩, hn⟩
  have h := ((mem_points.mp hu).1.decides _ hb.mem hb.sub).resolve_left fun h ↦ hn ⟨hu, h⟩
  exact ⟨hu, (ha.diff hb).two hu hh h fun _ hx hy ↦
    ZFSet.mem_sdiff.mpr ⟨hx, (ZFSet.mem_sdiff.mp hy).2⟩⟩

end TopologyByExample.Forcing.LabelCovers.Build
