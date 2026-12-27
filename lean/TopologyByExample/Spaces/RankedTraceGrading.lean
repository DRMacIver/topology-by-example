/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceWords

/-!
# Graded traces on the Cantor space

Each grade admits all lower grades inside ordinary neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {I : Type}

/-- The Cantor space with open initial segments of the grading. -/
@[ext]
structure Graded (a : Branch → I) where
  /-- The branch supporting this point. -/
  val : Branch

namespace Graded

variable {a : Branch → I}

/-- Forget the grading. -/
def forget (a : Branch → I) : Graded a ≃ Branch :=
  ⟨Graded.val, Graded.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

variable [LinearOrder I]

instance : TopologicalSpace (Graded a) where
  IsOpen W := ∀ x ∈ W, ∃ U, IsOpen U ∧ x.val ∈ U ∧
    ∀ y : Graded a, y.val ∈ U → a y.val ≤ a x.val → y ∈ W
  isOpen_univ := fun _ _ ↦ ⟨_, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter W V hw hv := by
    rintro x ⟨h, k⟩
    obtain ⟨B, hb, hx, hs⟩ := hw x h
    obtain ⟨C, hc, hy, ht⟩ := hv x k
    exact ⟨B ∩ C, hb.inter hc, ⟨hx, hy⟩,
      fun y h hle ↦ ⟨hs y h.1 hle, ht y h.2 hle⟩⟩
  isOpen_sUnion A ha := by
    rintro x ⟨W, h, hx⟩
    obtain ⟨B, hb, hx, hs⟩ := ha W h x hx
    exact ⟨B, hb, hx, fun y hy hle ↦ subset_sUnion_of_mem h (hs y hy hle)⟩

theorem open_iff {W : Set (Graded a)} : IsOpen W ↔
    ∀ x ∈ W, ∃ U : Set Branch, IsOpen U ∧ x.val ∈ U ∧
      ∀ y : Graded a, y.val ∈ U → a y.val ≤ a x.val → y ∈ W :=
  Iff.rfl

theorem continuous (a : Branch → I) : Continuous (forget a) :=
  ⟨fun U hu ↦ open_iff.mpr fun _ hx ↦ ⟨U, hu, hx, fun _ hy _ ↦ hy⟩⟩

theorem initial (t : I) : IsOpen {x : Graded a | a x.val ≤ t} :=
  open_iff.mpr fun _ hx ↦ ⟨_, isOpen_univ, mem_univ _, fun _ _ h ↦ h.trans hx⟩

end Graded

end TopologyByExample.RankedTrace
