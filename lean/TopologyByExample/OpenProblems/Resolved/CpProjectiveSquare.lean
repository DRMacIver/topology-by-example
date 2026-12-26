/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpProjectiveProjection
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Doubling the coordinate set

Countable projections of the square split into two countable projections
of the original subspace.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CpProjective

/-- A full subspace of a real product has a full square. -/
public theorem square {X I : Type} [TopologicalSpace X] {e : X → I → ℝ}
    (he : IsInducing e) (h : Full e) :
    ∃ g : X × X → I ⊕ I → ℝ, IsInducing g ∧ Full g := by
  let H : (I ⊕ I → ℝ) ≃ₜ (I → ℝ) × (I → ℝ) := Homeomorph.sumArrowHomeomorphProdArrow
  refine ⟨H.symm ∘ Prod.map e e, H.symm.isInducing.comp (he.prodMap he), fun A ha v ↦ ?_⟩
  let L := Sum.inl ⁻¹' A
  let R := Sum.inr ⁻¹' A
  obtain ⟨x, hx⟩ := h L (ha.preimage Sum.inl_injective)
    (fun i ↦ v ⟨Sum.inl i.val, i.property⟩)
  obtain ⟨y, hy⟩ := h R (ha.preimage Sum.inr_injective)
    (fun i ↦ v ⟨Sum.inr i.val, i.property⟩)
  refine ⟨(x, y), funext fun i ↦ ?_⟩
  rcases i with ⟨i | i, hi⟩
  · exact congrFun hx ⟨i, hi⟩
  · exact congrFun hy ⟨i, hi⟩

end TopologyByExample.OpenProblems.Resolved.CpProjective
