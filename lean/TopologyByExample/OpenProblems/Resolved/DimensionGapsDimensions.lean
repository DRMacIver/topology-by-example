/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsEmbed
public import TopologyByExample.OpenProblems.Resolved.DimensionGapsRound
public import TopologyByExample.OpenProblems.Resolved.DimensionGapsGap
public import TopologyByExample.OpenProblems.ContinuaAndDimension
import Mathlib.Tactic

/-!
# A metrizable topological group with unequal inductive dimensions

O. V. Sipacheva, *Nonequality of dimensions for metric groups*,
arXiv:math/0606146, gives the result and the strategy of embedding a space
with a clopen entourage basis. Here the space uses two rows of labels and
the section method of Lucas Wiman. For the closed embedding we use greedy
pairings on the free Boolean group.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Pairing


open FreeBoolean TopologicalSpace Solutions.TbeOp1242

private theorem pullback {X G : Type} [TopologicalSpace X] [TopologicalSpace G]
    {i : X → G} (hi : IsClosedEmbedding i) (h : LargeInductiveDimLe 0 G) :
    LargeInductiveDimLe 0 X := by
  refine largeInductiveDimLe_zero_iff.mpr fun A B ha hb hd ↦ ?_
  obtain ⟨C, hc, h₁, h₂⟩ := largeInductiveDimLe_zero_iff.mp h (i '' A) (i '' B)
    (hi.isClosedMap _ ha) (hi.isClosedMap _ hb) (disjoint_image_of_injective hi.injective hd)
  exact ⟨i ⁻¹' C, hc.preimage hi.continuous, fun x hx ↦ h₁ ⟨x, hx, rfl⟩,
    disjoint_left.mpr fun x hx hy ↦ disjoint_left.mp h₂ hx ⟨x, hy, rfl⟩⟩

/-- A metrizable Boolean group has small inductive dimension zero and
positive large inductive dimension. -/
theorem op0119 : ContinuaAndDimension.MetrizableTopologicalGroupIndLtLargeInd := by
  obtain ⟨X, m, hu, hd⟩ := Tagged.exists_gap
  obtain ⟨D, hf⟩ := gauge_exists hu
  let _ : TopologicalSpace (FreeBoolean X) := D.basis.topology
  exact ⟨FreeBoolean X, inferInstance, D.basis.topology, D.basis.isTopologicalGroup,
    D.metrizable, 0, smallInductiveDimLe_zero_iff.mpr D.zeroDim,
    fun h ↦ hd (pullback (Gauge.embedding hf) h)⟩

end TopologyByExample.OpenProblems.Resolved.Pairing
