/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Square
public import TopologyByExample.Theorems.BoundaryGerms.Avoid
public import TopologyByExample.Theorems.BoundaryGerms.Reflection
import Mathlib.Analysis.Convex.Contractible

/-!
# Pushing the square off the lower edge

Raise the minimum height to the time parameter. This avoids
all duplications at every positive time and gives a homotopy
equivalence onto the closed square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped unitInterval

/-- Raise the height of a point of the square to at least the time parameter. -/
def push (z : I × Base) : Base := (z.2.1, max z.2.2 z.1)

theorem continuous_push : Continuous push := by unfold push; fun_prop

theorem push_zero (m : Base) : push (0, m) = m :=
  Prod.ext rfl (max_eq_left m.2.property.1)

theorem push_avoids (t : I) (ht : t ≠ 0) (m : Base) :
    push (t, m) ∉ range square.place := by
  refine above (lt_of_lt_of_le ?_ (show t.val ≤ (push (t, m)).2.val from le_max_right _ _))
  exact lt_of_le_of_ne t.property.1 (fun h ↦ ht (Subtype.ext h.symm))

theorem dense_complement : Dense (range square.place)ᶜ :=
  square.dense_complement continuous_push push_zero push_avoids

theorem old_dense : DenseRange square.old := square.old_dense dense_complement

theorem contractible : ContractibleSpace Square := by
  have : ContractibleSpace I :=
    (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  exact square.contractible continuous_push push_zero push_avoids

theorem not_semi : ¬ SemiHausdorffSpace Square :=
  square.not_semi dense_complement

theorem not_closed_retracts : ¬ ClosedRetracts Square :=
  square.not_closed_retracts dense_complement

universe u

theorem reflection {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    {f : Square → Z} (hf : Continuous f) :
    ∃! g : Base → Z, Continuous g ∧ f = g ∘ square.project :=
  square.factor dense_complement hf

end TopologyByExample.BoundaryGerms
