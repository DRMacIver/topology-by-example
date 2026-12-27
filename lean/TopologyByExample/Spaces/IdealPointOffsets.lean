/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointIndicators
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Pointwise coordinates relative to the value at the ideal point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y]
    (I : System D)

/-- Record the value at the ideal point and the difference from that
value at each isolated point. -/
def offset (x : I.Functions Y) : I.Domain → Y
  | none => x.val I.star
  | some d => x.val (I.point d) - x.val I.star

/-- Restore a function from its value and its differences. -/
def restore (y : I.Domain → Y) : I.Domain → Y
  | none => y I.star
  | some d => y (I.point d) + y I.star

omit [IsTopologicalAddGroup Y] in
theorem restore_offset (x : I.Functions Y) : I.restore (I.offset x) = x.val := by
  funext d
  cases d with
  | none => rfl
  | some i => exact sub_add_cancel _ _

/-- The difference coordinates induce the pointwise topology. -/
theorem embedding_offset : IsEmbedding (I.offset (Y := Y)) := by
  have hc : Continuous (I.offset (Y := Y)) := by
    apply continuous_pi
    rintro (_ | d)
    · exact I.continuous_eval I.star
    exact (I.continuous_eval (I.point d)).sub (I.continuous_eval I.star)
  have hr : Continuous (I.restore (Y := Y)) := by
    apply continuous_pi
    rintro (_ | d)
    · exact continuous_apply I.star
    exact (continuous_apply (I.point d)).add (continuous_apply I.star)
  refine IsEmbedding.of_comp hc hr ?_
  rw [show I.restore ∘ I.offset (Y := Y) = Subtype.val from funext I.restore_offset]
  exact IsEmbedding.subtypeVal

/-- A function is continuous exactly when its differences tend to zero
along the dual filter. -/
theorem offset_mem (y : I.Domain → Y) :
    y ∈ range I.offset ↔ ∀ V : Set Y, IsOpen V → 0 ∈ V →
      I.Small {d | y (I.point d) ∉ V} := by
  constructor
  · rintro ⟨x, rfl⟩ V ho hv
    have h : IsOpen {z | z - x.val I.star ∈ V} :=
      ho.preimage (continuous_id.sub continuous_const)
    exact I.continuous_iff.mp x.property _ h (by simpa)
  intro h
  have hc : Continuous (I.restore y) := by
    apply I.continuous_iff.mpr
    intro V ho hv
    have ht : IsOpen {z | z + y I.star ∈ V} :=
      ho.preimage (continuous_id.add continuous_const)
    exact h _ ht (by simpa using (show y I.star ∈ V from hv))
  refine ⟨⟨I.restore y, hc⟩, ?_⟩
  funext d
  cases d with
  | none => rfl
  | some i => exact add_sub_cancel_right _ _

end System

end TopologyByExample.IdealPoint
