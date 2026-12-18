/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.Category

/-!
# Isolated points after one-point compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Only a compact space acquires a new isolated point at infinity. -/
theorem hasIsolatedPoint_onePoint_iff :
    HasIsolatedPoint (OnePoint X) ↔ HasIsolatedPoint X ∨ CompactSpace X := by
  have he : IsOpen ({∞} : Set (OnePoint X)) ↔ CompactSpace X := by
    rw [isOpen_iff_of_mem (mem_singleton _), ← isCompact_univ_iff]
    simp
  constructor
  · rintro ⟨⟨a, ha⟩⟩
    induction a using OnePoint.rec with
    | infty => exact Or.inr (he.mp ha)
    | coe x =>
      exact Or.inl ⟨x, by
        rw [← image_singleton] at ha
        exact isOpen_image_coe.mp ha⟩
  rintro (⟨⟨x, ho⟩⟩ | h)
  · exact ⟨_, by simpa only [image_singleton] using isOpenEmbedding_coe.isOpenMap _ ho⟩
  exact ⟨_, he.mpr h⟩

end TopologyByExample
