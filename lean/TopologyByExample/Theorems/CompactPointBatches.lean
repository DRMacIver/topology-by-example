/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointBlocks
public import Mathlib.Data.Set.Countable

/-!
# Closing a countable set of centres under compact responses

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type}

/-- The region covered by a family of assigned neighbourhoods. -/
def area (V : X → Set X) (D : Set X) := ⋃ x ∈ D, V x

theorem area_mono (V : X → Set X) : Monotone (area V) :=
  fun _ _ hs ↦ biUnion_subset_biUnion_left hs

variable [TopologicalSpace X] {V : X → Set X} {Y : Set X}

theorem area_open (ho : ∀ x, IsOpen (V x)) (D : Set X) : IsOpen (area V D) :=
  isOpen_biUnion fun x _ ↦ ho x

theorem cover_remainder (ho : ∀ x, IsOpen (V x)) (hm : ∀ x, x ∈ V x)
    (hy : IsClosed Y) {K : Set X} (hk : IsCompact K) :
    ∃ D ⊆ Y, D.Finite ∧ K ∩ Y ⊆ area V D := by
  obtain ⟨F, hf⟩ := (hk.inter_right hy).elim_finite_subcover (fun y : Y ↦ V y)
    (fun y ↦ ho y) fun x h ↦ mem_iUnion.mpr ⟨⟨x, h.2⟩, hm x⟩
  refine ⟨Subtype.val '' (F : Set Y), image_subset_iff.mpr (fun y _ ↦ y.property),
    F.finite_toSet.image _, ?_⟩
  intro x hx
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hf hx)
  exact mem_iUnion₂.mpr ⟨y.val, mem_image_of_mem _ hy, hm⟩

theorem Bounds.batch (B : Bounds X) (ho : ∀ x, IsOpen (V x)) (hm : ∀ x, x ∈ V x)
    (hy : IsClosed Y) (x : X) :
    ∃ D ⊆ Y, D.Countable ∧ (x ∈ Y → x ∈ D) ∧
      ∀ y ∈ D, ∀ i, B.atPoint i y ∩ Y ⊆ area V D := by
  choose F hs hf he using fun y i ↦ cover_remainder ho hm hy (B.compact i y)
  let A : ℕ → Set X := Nat.rec ({x} ∩ Y) (fun _ D ↦ ⋃ y ∈ D, ⋃ i, F y i)
  have sub (n) : A n ⊆ Y := by
    cases n with
    | zero => exact inter_subset_right
    | succ n =>
      exact iUnion₂_subset fun y _ ↦ iUnion_subset (hs y)
  have hc (n) : (A n).Countable := by
    induction n with
    | zero => exact (countable_singleton x).mono inter_subset_left
    | succ n ih => exact ih.biUnion fun y _ ↦ countable_iUnion fun i ↦ (hf y i).countable
  refine ⟨⋃ n, A n, iUnion_subset sub, countable_iUnion hc,
    fun hx ↦ mem_iUnion.mpr ⟨0, rfl, hx⟩, ?_⟩
  intro y h i
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  refine (he y i).trans (area_mono V ?_)
  intro z hz
  exact mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨y, hn, mem_iUnion.mpr ⟨i, hz⟩⟩⟩

end TopologyByExample.CompactPoint
