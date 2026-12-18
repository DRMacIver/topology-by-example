/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import Mathlib.Topology.Instances.Rat
import Mathlib.Tactic.TypeStar

/-!
# Attachment along right half intervals of the rationals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section
open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Attach a second rational line and a common isolated point. -/
inductive RightAttachment (X : Type*)
  | tip
  | shadow (q : ℚ)
  | plain (z : ℚ × X)

namespace RightAttachment

variable {X : Type*} [TopologicalSpace X]

instance : TopologicalSpace (RightAttachment X) where
  IsOpen U := IsOpen (plain ⁻¹' U) ∧ ∀ q, shadow q ∈ U → tip ∈ U ∧
    ∃ r > q, (∀ t ∈ Ico q r, shadow t ∈ U) ∧
      ∀ z : ℚ × X, z.1 ∈ Ioo q r → plain z ∈ U
  isOpen_univ := ⟨isOpen_univ, fun q _ ↦
    ⟨trivial, q+1, lt_add_one _, fun _ _ ↦ trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ h k := by
    refine ⟨h.1.inter k.1, fun q hq ↦ ?_⟩
    obtain ⟨ha, r, hr, hs, hp⟩ := h.2 q hq.1
    obtain ⟨hb, t, ht, hu, hv⟩ := k.2 q hq.2
    refine ⟨⟨ha, hb⟩, min r t, lt_min hr ht, fun s h ↦ ?_, fun z h ↦ ?_⟩
    · exact ⟨hs s ⟨h.1, (lt_min_iff.mp h.2).1⟩, hu s ⟨h.1, (lt_min_iff.mp h.2).2⟩⟩
    exact ⟨hp z ⟨h.1, (lt_min_iff.mp h.2).1⟩, hv z ⟨h.1, (lt_min_iff.mp h.2).2⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro q ⟨U, hu, hq⟩
    obtain ⟨ha, r, hr, hs, hp⟩ := (h U hu).2 q hq
    exact ⟨⟨U, hu, ha⟩, r, hr, fun s h ↦ ⟨U, hu, hs s h⟩, fun z h ↦ ⟨U, hu, hp z h⟩⟩

/-- The basic neighbourhood of the shadow over the left endpoint. -/
def wedge (q r : ℚ) : Set (RightAttachment X) :=
  {tip} ∪ shadow '' Ico q r ∪ plain '' (Prod.fst ⁻¹' Ioo q r)

omit [TopologicalSpace X] in
@[simp] theorem plain_mem {q r : ℚ} {z : ℚ × X} : plain z ∈ wedge q r ↔ z.1 ∈ Ioo q r := by
  simp [wedge]

omit [TopologicalSpace X] in
@[simp] theorem shadow_mem {q r s : ℚ} :
    shadow s ∈ wedge (X := X) q r ↔ s ∈ Ico q r := by simp [wedge]

omit [TopologicalSpace X] in
@[simp] theorem tip_mem (q r : ℚ) : tip ∈ wedge (X := X) q r := by simp [wedge]

theorem open_tip : IsOpen ({tip} : Set (RightAttachment X)) := by
  constructor
  · convert isOpen_empty (X := ℚ × X) using 1
    ext
    simp
  simp

theorem open_shadow (q r : ℚ) (_h : q < r) : IsOpen (wedge (X := X) q r) := by
  constructor
  · convert (show IsOpen (Ioo q r) from isOpen_Ioo).preimage
      (continuous_fst (X := ℚ) (Y := X)) using 1
    ext
    simp
  intro s hs
  obtain ⟨hq, hr⟩ := shadow_mem.mp hs
  exact ⟨tip_mem _ _, r, hr, fun t h ↦ shadow_mem.mpr ⟨hq.trans h.1, h.2⟩,
    fun z h ↦ plain_mem.mpr ⟨hq.trans_lt h.1, h.2⟩⟩

theorem isOpenEmbedding_plain : IsOpenEmbedding (plain : ℚ × X → RightAttachment X) := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_def.mpr fun _ h ↦ h.1, fun _ _ h ↦ plain.inj h, ?_⟩
  intro U hu
  refine ⟨?_, by simp⟩
  rwa [preimage_image_eq _ (show Function.Injective (plain : ℚ × X → RightAttachment X)
    from fun _ _ h ↦ plain.inj h)]

end RightAttachment
end TopologyByExample
