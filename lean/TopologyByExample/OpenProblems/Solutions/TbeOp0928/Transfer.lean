/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Tree
public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Hyp
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Hyper

/-!
# Passing to the two presentations of the hyperspace of subcontinua

The Vietoris topologies agree under the identity on underlying sets. For a compact
Hausdorff space the closed subsets are compact, so both conventions give the same
space of subcontinua.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

private def asClosed (a : A) : VietorisHyperspace X :=
  ⟨a.val, a.val.isCompact.isClosed, a.val.nonempty⟩

private theorem asClosed_cont : Continuous asClosed := by
  apply continuous_generateFrom_iff.2
  rintro _ (⟨U, ho, rfl⟩ | ⟨U, ho, rfl⟩)
  · exact (NonemptyCompacts.isOpen_subsets_of_isOpen ho).preimage continuous_subtypeVal
  · exact (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen ho).preimage continuous_subtypeVal

private def firstView : A ≃ₜ SubcontinuaHyperspace X where
  toFun a := ⟨asClosed a, a.val.isCompact, a.property⟩
  invFun a := ⟨IllanesContinuum.toNC ⟨a.val, a.property.2⟩, a.property.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := asClosed_cont.subtype_mk _
  continuous_invFun := by
    have hc : Continuous (fun a : SubcontinuaHyperspace X ↦
        (⟨a.val, a.property.2⟩ : SubcontinuumHyperspace X)) :=
      continuous_subtypeVal.subtype_mk _
    exact (IllanesContinuum.continuous_toNC.comp hc).subtype_mk _

private def secondView : A ≃ₜ SubcontinuumHyperspace X where
  toFun a := ⟨asClosed a, a.property⟩
  invFun a := ⟨IllanesContinuum.toNC a, a.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := asClosed_cont.subtype_mk _
  continuous_invFun := IllanesContinuum.continuous_toNC.subtype_mk _

private theorem fixed_point_pullback {Y : Type} [TopologicalSpace Y] (e : A ≃ₜ Y)
    (h : HasFixedPointProperty Y) : HasFixedPointProperty A := by
  intro f hf
  obtain ⟨y, hy⟩ := h (e ∘ f ∘ e.symm) (e.continuous.comp (hf.comp e.symm.continuous))
  exact ⟨e.symm y, e.injective (hy.trans (e.apply_symm_apply y).symm)⟩

/-- The ray and a fixed-point-free map on its connected hyperspace refute Rogers's assertion. -/
theorem disproved0928_of_not_fixed_point (h : ¬ HasFixedPointProperty A) :
    ¬ Opit1GeneralContinuaAlgCp.RogersTreeLikeSubcontinuaHyperspaceFPP :=
  fun hp ↦ h (fixed_point_pullback firstView (hp X tree_like))

/-- The same example refutes the second formulation with the compactness proof implicit. -/
theorem disproved1655_of_not_fixed_point (h : ¬ HasFixedPointProperty A) :
    ¬ PearlTopologyProceedings2.Lewis109RogersTreeLikeSubcontinuaHyperspaceFpp :=
  fun hp ↦ h (fixed_point_pullback secondView (hp X tree_like))

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
