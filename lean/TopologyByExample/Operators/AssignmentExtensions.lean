/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.DowkerTransfers
import Mathlib.Tactic.TypeStar

/-!
# Neighbourhood assignments on closed extensions

A closed embedding whose image generates the ambient space by upward closure
in the specialization order both preserves and reflects the D-space property.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pull back the assignment and push forward its closed discrete kernel.
An open set covering the image then covers the whole space. -/
theorem VanDouwenDSpace.iff_of_closedEmbedding {f : X → Y} (hf : IsClosedEmbedding f)
    (hs : ∀ y : Y, ∃ x : X, y ⤳ f x) : VanDouwenDSpace Y ↔ VanDouwenDSpace X := by
  refine ⟨fun h ↦ h.of_closedEmbedding hf, fun h N hn ↦ ?_⟩
  obtain ⟨D, hc, hd, hu⟩ := h (fun x ↦ f ⁻¹' N (f x)) fun x ↦
    ⟨(hn _).1, (hn _).2.preimage hf.continuous⟩
  refine ⟨f '' D, hf.isClosedMap _ hc, hd.image hf.isEmbedding.isInducing,
    eq_univ_of_forall fun y ↦ ?_⟩
  obtain ⟨x, hx⟩ := hs y
  obtain ⟨d, hd, hm⟩ := mem_iUnion₂.mp (hu.symm ▸ mem_univ x)
  exact mem_iUnion₂.mpr ⟨f d, mem_image_of_mem _ hd, hx.mem_open (hn _).2 hm⟩

namespace ClosedExtension

/-- A closed extension is a D-space exactly when its original space is. -/
theorem vanDouwenDSpace_iff : VanDouwenDSpace (ClosedExtension X) ↔ VanDouwenDSpace X := by
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x⟩⟩
  · refine ⟨fun h ↦ h.of_closedEmbedding isClosedEmbedding_some, fun _ N hn ↦ ?_⟩
    have he : ({point} : Set (ClosedExtension X)) = univ := by
      apply eq_univ_of_forall
      rintro (_ | y)
      · rfl
      exact isEmptyElim y
    refine ⟨{point}, he.symm ▸ isClosed_univ, Set.subsingleton_singleton.isDiscrete,
      eq_univ_of_forall fun y ↦ ?_⟩
    exact mem_iUnion₂.mpr ⟨y, he.symm ▸ mem_univ y, (hn y).1⟩
  apply VanDouwenDSpace.iff_of_closedEmbedding isClosedEmbedding_some
  rintro (_ | y)
  · exact ⟨x, point_specializes _⟩
  exact ⟨y, specializes_refl _⟩

end ClosedExtension

end TopologyByExample
