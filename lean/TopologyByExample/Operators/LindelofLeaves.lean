/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofLeafGraph
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.FiniteLeafExtension
import all TopologyByExample.Operators.DuplicateTransfers

/-!
# Covering conditions of duplicates and private sequences

In both spaces at most finitely many leaves are omitted over a suitably
small neighbourhood of each original point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace AlexandroffDuplicate

/-- The duplicate preserves and reflects all four covering conditions. -/
theorem productAgreement : LindelofProductAgreement (AlexandroffDuplicate X) X := by
  refine LindelofProductAgreement.of_leaf_extension closedInnerEmbedding outer id ?_ ?_
  · intro y
    induction y using induction with
    | inner x => exact Or.inl (mem_range_self x)
    | outer x => exact Or.inr (mem_range_self x)
  intro U ho x hx
  obtain ⟨V, F, hv, hxv, hf, hb⟩ := exists_block ho hx
  refine ⟨V, F, hv, hxv, hf, fun y hy ↦ hb ⟨hy, by simp⟩, fun d hd hn ↦ hb ⟨hd, ?_⟩⟩
  rintro ⟨z, hz, he⟩
  exact hn ((show z = d from congrArg fst he) ▸ hz)

end AlexandroffDuplicate

namespace FiniteLeafExtension

/-- The extension by private sequences preserves and reflects all four conditions. -/
theorem productAgreement : LindelofProductAgreement (FiniteLeafExtension X) X := by
  refine LindelofProductAgreement.of_leaf_extension embedding leaf Prod.fst ?_ ?_
  · rintro (x | p)
    · exact Or.inl (mem_range_self x)
    · exact Or.inr (mem_range_self p)
  intro U ho x hx
  obtain ⟨V, F, hv, hxv, hf, hb⟩ := ho x hx
  exact ⟨V, F, hv, hxv, hf, fun _ hy ↦ hb (base_mem.mpr hy),
    fun _ hd hn ↦ hb (leaf_mem.mpr ⟨hd, hn⟩)⟩

end FiniteLeafExtension

end TopologyByExample
