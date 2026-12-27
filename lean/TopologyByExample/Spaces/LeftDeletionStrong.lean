/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionChoquet
public import TopologyByExample.Spaces.LeftDeletionTopology
public import Mathlib.Topology.MetricSpace.ProperSpace.Real
public import Mathlib.Topology.Separation.GDelta

/-!
# The strong Choquet game on left deletion lines

Each basic open has Gδ image under the coordinate map since the
deleted set becomes closed on adjoining its one possible limit
outside that set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

variable {I : Rule}

theorem Hole.gdelta {x : ℝ} {F : Set ℝ} (hf : Hole I x F) : IsGδ Fᶜ := by
  have he : Fᶜ = (insert x F)ᶜ ∪ {x} := by
    ext y
    by_cases hy : y = x
    · simp [hy, hf.avoids]
    simp [hy]
  rw [he]
  exact hf.closed.isOpen_compl.isGδ.union isClosed_singleton.isGδ

theorem Line.strong (I : Rule) : StronglyChoquetSpace (Line I) := by
  apply GDeltaResponses.strongly_choquet continuous_val (coord I).injective
  intro x U hu
  obtain ⟨a, b, hm, F, hf, hs⟩ := around hu
  refine ⟨_, (basic isOpen_Ioo hf).mem_nhds
    (show x ∈ val ⁻¹' (Ioo a b \ F) from ⟨hm, hf.avoids⟩), hs, ?_⟩
  rw [image_preimage_eq _ (show Surjective (val : Line I → ℝ) from (coord I).surjective)]
  exact isOpen_Ioo.isGδ.inter hf.gdelta

end TopologyByExample.LeftDeletion
