/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Closeds
public import TopologyByExample.OpenProblems.Definitions

/-!
# Vietoris hyperspaces of compact Hausdorff spaces

Identifying closed and compact subsets identifies the catalogue's hyperspace with
the space of nonempty compact sets, carrying the Hausdorff metric in the metric case.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

/-- The Vietoris hyperspace of a compact Hausdorff space as nonempty compact sets. -/
noncomputable def vietoris (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X] :
    VietorisHyperspace X ≃ₜ NonemptyCompacts X where
  toFun A := ⟨⟨A.val, A.property.1.isCompact⟩, A.property.2⟩
  invFun A := ⟨A, A.isCompact.isClosed, A.nonempty⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    apply continuous_induced_rng.mpr
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact GenerateOpen.basic _ (.inl ⟨U, hU, rfl⟩)
    · exact GenerateOpen.basic _ (.inr ⟨U, hU, rfl⟩)
  continuous_invFun := by
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact NonemptyCompacts.isOpen_subsets_of_isOpen hU
    · exact NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU

/-- Transfer the fixed-point property back along a homeomorphism. -/
theorem fixedPoint_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : HasFixedPointProperty Y) : HasFixedPointProperty X := by
  intro f hf
  obtain ⟨y, hy⟩ := h (e ∘ f ∘ e.symm) (e.continuous.comp (hf.comp e.symm.continuous))
  exact ⟨e.symm y, e.injective (hy.trans (e.apply_symm_apply y).symm)⟩

/-- Approximate fixed points suffice on a compact metric space. -/
theorem fixedPoint_of_approx {X : Type} [MetricSpace X] [CompactSpace X]
    {f : X → X} (hf : Continuous f) (h : ∀ ε : ℝ, 0 < ε → ∃ x, dist x (f x) ≤ ε) :
    ∃ x, f x = x := by
  obtain ⟨x, _⟩ := h 1 one_pos
  obtain ⟨y, _, hm⟩ := isCompact_univ.exists_isMinOn ⟨x, mem_univ _⟩
    (continuous_id.dist hf).continuousOn
  refine ⟨y, (dist_eq_zero.mp ?_).symm⟩
  by_contra hne
  have hp := lt_of_le_of_ne dist_nonneg (Ne.symm hne)
  obtain ⟨z, hz⟩ := h _ (half_pos hp)
  exact (not_le.mpr (half_lt_self hp)) ((hm (mem_univ z)).trans hz)

end TopologyByExample.OpenProblems.Solutions.TbeOp0508
