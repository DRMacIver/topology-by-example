/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Sequences in a wedge sum

Both summands embed into a wedge and are continuous retracts of it.
Thus a nontrivial convergent sequence in one summand and failure of
sequential compactness in the other can coexist in a connected space
when the summands are connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Function Topology

namespace TopologyByExample.WedgeAt

variable {X Y : Type*} {x : X} {y : Y}

/-- The canonical map from the disjoint sum onto the wedge is surjective. -/
public theorem surjective_sumElim : Surjective (Sum.elim inl inr : X ⊕ Y → WedgeAt X Y x y) := by
  intro z
  cases z with
  | glue => exact ⟨Sum.inl x, inl_base⟩
  | left a => exact ⟨Sum.inl a.val, inl_of_ne a.property⟩
  | right b => exact ⟨Sum.inr b.val, inr_of_ne b.property⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Sequential compactness of a wedge implies sequential compactness of
its first summand. -/
public theorem seqCompactSpace_left [SeqCompactSpace (WedgeAt X Y x y)] : SeqCompactSpace X := by
  have hs : Surjective (retractLeft : WedgeAt X Y x y → X) :=
    fun a ↦ ⟨inl a, retractLeft_inl a⟩
  rw [← isSeqCompact_univ_iff, ← hs.range_eq, ← image_univ]
  exact isSeqCompact_univ.image continuous_retractLeft.seqContinuous

/-- A nontrivial convergent sequence in the second summand remains one
in the wedge. -/
public theorem hasNontrivialConvergentSequence_of_right [HasNontrivialConvergentSequence Y] :
    HasNontrivialConvergentSequence (WedgeAt X Y x y) := by
  obtain ⟨u, a, hi, ht⟩ := HasNontrivialConvergentSequence.out (X := Y)
  exact ⟨⟨inr ∘ u, inr a, inr_injective.comp hi, (continuous_inr.tendsto a).comp ht⟩⟩

end TopologyByExample.WedgeAt
