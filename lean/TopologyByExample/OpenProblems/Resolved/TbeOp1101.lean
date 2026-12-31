/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer064
public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpacesPart02
public import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer069
import Mathlib.Analysis.SpecialFunctions.Sigmoid
import TopologyByExample.Theorems.MarkedSheetsSections
import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.PolishSpacesCore

/-!
# Homeomorphisms of `C_p(C_p(X))` preserve cardinality

This resolves TBE-OP-1101 positively in ZFC. The infinite case, and the fact that `X` and `Y`
are finite together, come from the finite-witness method already formalised for TBE-OP-0843.
For finite spaces of sizes `a` and `b`, the homeomorphism is a `t`-equivalence of `ℝ^a` and
`ℝ^b`. Such equivalences preserve covering dimension (TBE-OP-0015). Here `ℝ^a` has dimension
at most `a`, while `ℝ^b` with `a < b` contains a cube of dimension `a + 1`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Topology Cardinal TopologicalSpace Function
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1101

/-- The function space on a finite discrete space is a finite power of the line. -/
private def cpFinite (X : Type) [TopologicalSpace X] [DiscreteTopology X] {a : ℕ}
    (f : Fin a ≃ X) : CpSpace X ≃ₜ (Fin a → ℝ) where
  toFun g i := g.val (f i)
  invFun v := ⟨fun x ↦ v (f.symm x), continuous_of_discreteTopology⟩
  left_inv g := Subtype.ext (funext fun x ↦ congrArg g.val (f.apply_symm_apply x))
  right_inv v := funext fun i ↦ congrArg v (f.symm_apply_apply i)
  continuous_toFun :=
    continuous_pi fun i ↦ (continuous_apply (f i)).comp continuous_subtypeVal
  continuous_invFun :=
    Continuous.subtype_mk (continuous_pi fun x ↦ continuous_apply (f.symm x)) _

/-- The Euclidean space of dimension `a` has covering dimension at most `a`. -/
private theorem dim_le (a : ℕ) : OpenProblems.CoveringDimLe a (Fin a → ℝ) := by
  apply Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
  refine MarkedSheets.coveringDimLe_cube (Y := Unit)
    (e := fun v ↦ (fun i ↦ unitInterval.sigmoid (v i), ())) ?_
  have h : IsEmbedding (fun (v : Fin a → ℝ) i ↦ unitInterval.sigmoid (v i)) :=
    IsEmbedding.piMap fun _ ↦ Topology.isEmbedding_sigmoid
  exact IsInducing.of_comp (h.continuous.prodMk continuous_const) continuous_fst h.isInducing

/-- A finite space cannot be smaller than another with the same second function space. -/
private theorem not_card_lt (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [T35Space X] [T35Space Y] [Finite X] [Finite Y]
    (e : CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) : ¬ Nat.card X < Nat.card Y := by
  intro hab
  have : T35Space (CpSpace X) := by unfold CpSpace; infer_instance
  have : T35Space (CpSpace Y) := by unfold CpSpace; infer_instance
  set a := Nat.card X with ha
  let hX := cpFinite X (Finite.equivFin X).symm
  let hY := cpFinite Y (Finite.equivFin Y).symm
  have : NormalSpace (CpSpace X) := hX.symm.normalSpace
  have hdX : CozeroCoveringDimLe a (CpSpace X) :=
    Solutions.TbeOp1972And2401.cozeroCoveringDimLe_of_normal_coveringDimLe
      ((Solutions.TbeOp1242.coveringDimLe_congr hX).mpr (dim_le a))
  have hdY : CozeroCoveringDimLe a (CpSpace Y) :=
    Solutions.TbeOp0015.proved (CpSpace X) (CpSpace Y) a inferInstance inferInstance ⟨e⟩ hdX
  have hle : a + 1 ≤ Nat.card Y := hab
  let j : (Fin (a + 1) → unitInterval) → (Fin (Nat.card Y) → ℝ) := fun t i ↦
    if h : i.val < a + 1 then (t ⟨i.val, h⟩ : ℝ) else 0
  have hj : Continuous j := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i.val < a + 1
    · simp only [j, dite_eq_left h]
      exact continuous_subtypeVal.comp (continuous_apply _)
    · simp only [j, dite_eq_right h]
      exact continuous_const
  have ji : Injective j := by
    intro s t h
    funext k
    have := congrFun h ⟨k.val, k.isLt.trans_le hle⟩
    simp only [j, dite_eq_left k.isLt] at this
    exact Subtype.ext this
  let g : (Fin (a + 1) → unitInterval) → StoneCech (CpSpace Y) :=
    stoneCechUnit ∘ hY.symm ∘ j
  have hg : IsClosedEmbedding g :=
    (continuous_stoneCechUnit.comp (hY.symm.continuous.comp hj)).isClosedEmbedding
      (isDenseEmbedding_stoneCechUnit.injective.comp (hY.symm.injective.comp ji))
  have hr : OpenProblems.CoveringDimLe a (range g) :=
    Solutions.TbeOp1242.coveringDimLe_subspace_of_isClosed hdY hg.isClosed_range
  exact DimensionGap.cube_not_le a
    ((Solutions.TbeOp1242.coveringDimLe_congr hg.isEmbedding.toHomeomorph).mpr hr)

/-- TBE-OP-1101. -/
theorem proved : TkachukCpOpenProblems.DoubleCpHomeoPreservesCardinality := by
  intro X Y _ _ _ _ ⟨e⟩
  rcases finite_or_infinite X with hX | hX
  · have : Finite Y := Solutions.TbeOp0843.finite_of_homeo e
    have h : Nat.card X = Nat.card Y :=
      le_antisymm (not_lt.mp (not_card_lt Y X e.symm)) (not_lt.mp (not_card_lt X Y e))
    exact Cardinal.mk_congr
      ((Finite.equivFin X).trans ((finCongr h).trans (Finite.equivFin Y).symm))
  · have : Infinite Y := by
      by_contra! hf
      exact (not_finite_iff_infinite.mpr hX) (Solutions.TbeOp0843.finite_of_homeo e.symm)
    exact Solutions.TbeOp0843.cardinality X Y #Y inferInstance inferInstance
      (aleph0_le_mk Y) ⟨e⟩ rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1101

end
