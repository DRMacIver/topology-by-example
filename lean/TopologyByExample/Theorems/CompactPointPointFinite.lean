/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointCompactFinite
public import TopologyByExample.Theorems.CompactPointShrink
public import Mathlib.SetTheory.Cardinal.Order

/-!
# Combining the thinned batches for a single compact response map

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X] [T2Space X] {B : Bounds X} {V : X → Set X}

theorem Bounds.point_finite (hl : B.Late)
    (ho : ∀ x, IsOpen (V x)) (hm : ∀ x, x ∈ V x) (hs : ∀ x, V x ⊆ B.atPoint 0 x)
    (ha : ∀ x, ∀ y ∈ V x, x ∈ B.atPoint 0 y) :
    ∃ F : Set (Set X), (∀ U ∈ F, IsOpen U ∧ ∃ x, U ⊆ V x) ∧
      ⋃₀ F = univ ∧ ∀ y, {U ∈ F | y ∈ U}.Finite := by
  classical
  let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
  have : WellFoundedLT X := IsWellOrder.wf (r := WellOrderingRel)
  obtain ⟨D, hd⟩ := B.order ho hm
  let O (i : X) := ⋃ j < i, area V (D j)
  have hopen (i) : IsOpen (O i) :=
    isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ area_open ho (D j)
  choose W hw he hf using fun i ↦ shrink_batch (hd.countable i) (hopen i)
    ho (B.compact 0) hs (fun x hx ↦ hd.protect i x hx 0)
  refine ⟨⋃ i, W i '' D i, ?_, ?_, ?_⟩
  · intro U hu
    obtain ⟨i, hi⟩ := mem_iUnion.mp hu
    obtain ⟨x, -, rfl⟩ := hi
    exact ⟨(hw i x).1, x, (hw i x).2⟩
  · refine eq_univ_of_forall fun y ↦ ?_
    let J := {i | y ∈ area V (D i)}
    have hj : J.Nonempty := hd.cover y
    let i := wellFounded_lt.min J hj
    have hi : y ∈ area V (D i) := wellFounded_lt.min_mem J hj
    have hn : y ∉ O i := by
      intro h
      obtain ⟨j, hji, hy⟩ := mem_iUnion₂.mp h
      exact wellFounded_lt.not_lt_min J hy hji
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp ((he i hi).resolve_left hn)
    exact mem_sUnion.mpr ⟨W i x, mem_iUnion.mpr ⟨i, mem_image_of_mem _ hx⟩, hxy⟩
  intro y
  have ht := hd.compact_finite hl (B.compact 0 y)
  refine (ht.biUnion fun i _ ↦ (hf i y).image (W i)).subset ?_
  intro U hu
  obtain ⟨i, hi⟩ := mem_iUnion.mp hu.1
  obtain ⟨x, hx, rfl⟩ := hi
  have hx' := ha x y ((hw i x).2 hu.2)
  exact mem_iUnion₂.mpr ⟨i, ⟨x, hx, hx'⟩, x, ⟨hx, hu.2⟩, rfl⟩

end TopologyByExample.CompactPoint
