/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceTags

/-!
# Incidence tags below a dense open space

Each point acquires a chain of two tags. For each strict comparison add
a point below the first tag of the smaller point and the second tag of
the larger point. Every added point has an original point above it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TightTags

/-- Strict comparisons in the index order. -/
abbrev Edge (X : Type) [LinearOrder X] := {z : X × X // z.1 < z.2}

/-- Two tag levels and comparison points beneath the original space. -/
inductive Point (X : Type) (o : LinearOrder X)
  /-- Original point. -/
  | old (x : X)
  /-- The upper tag. -/
  | a (x : X)
  /-- The lower tag. -/
  | b (x : X)
  /-- A strict comparison. -/
  | c (z : Edge X)

variable {X : Type} [o : LinearOrder X] [TopologicalSpace X]

local notation "P" => Point X o
local notation "ι" => Point.old (o := o)
local notation "a" => Point.a (o := o)
local notation "b" => Point.b (o := o)
local notation "c" => Point.c (o := o)

instance : TopologicalSpace P where
  IsOpen U := IsOpen (ι ⁻¹' U) ∧ (∀ x, a x ∈ U → ι x ∈ U) ∧
    (∀ x, b x ∈ U → a x ∈ U) ∧ ∀ z, c z ∈ U → a z.val.1 ∈ U ∧ b z.val.2 ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ _ ↦ trivial, fun _ _ ↦ ⟨trivial, trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨hu.1.inter hv.1, fun x h ↦ ⟨hu.2.1 x h.1, hv.2.1 x h.2⟩,
      fun x h ↦ ⟨hu.2.2.1 x h.1, hv.2.2.1 x h.2⟩, ?_⟩
    intro z h
    exact ⟨⟨(hu.2.2.2 z h.1).1, (hv.2.2.2 z h.2).1⟩,
      ⟨(hu.2.2.2 z h.1).2, (hv.2.2.2 z h.2).2⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s h ↦ (hs s h).1
    · rintro x ⟨U, hu, h⟩
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).2.1 x h⟩
    · rintro x ⟨U, hu, h⟩
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).2.2.1 x h⟩
    · rintro z ⟨U, hu, h⟩
      exact ⟨mem_sUnion.mpr ⟨U, hu, ((hs U hu).2.2.2 z h).1⟩,
        mem_sUnion.mpr ⟨U, hu, ((hs U hu).2.2.2 z h).2⟩⟩

/-- The original space is an open subspace. -/
theorem oldEmbedding : IsOpenEmbedding ι := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (show Continuous ι from continuous_def.mpr fun _ h ↦ h.1) (fun _ _ h ↦ Point.old.inj h) ?_
  intro s hs
  refine ⟨?_, by simp, by simp, by simp⟩
  rwa [preimage_image_eq _ (show Function.Injective ι from fun _ _ h ↦ Point.old.inj h)]

/-- The upper tag lies below its original point. -/
theorem old_a (x : X) : ι x ⤳ a x :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.1 x

/-- The two tags of a point are comparable. -/
theorem a_b (x : X) : a x ⤳ b x :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.2.1 x

/-- A comparison records its left argument at the upper level. -/
theorem left (z : Edge X) : a z.val.1 ⤳ c z :=
  specializes_iff_forall_open.mpr fun _ h hx ↦ (h.2.2.2 z hx).1

/-- A comparison records its right argument at the lower level. -/
theorem right (z : Edge X) : b z.val.2 ⤳ c z :=
  specializes_iff_forall_open.mpr fun _ h hx ↦ (h.2.2.2 z hx).2

end TopologyByExample.TightTags
