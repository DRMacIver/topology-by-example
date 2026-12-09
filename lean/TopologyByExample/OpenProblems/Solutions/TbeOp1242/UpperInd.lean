/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.UpperLocal
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Separation

/-!
# Upper bounds for the inductive dimensions of Charalambous's space

Let `Y` be any subset of `ℂ`, with the subspace topology of one of the topologies `tauJ data J`
of Charalambous's construction (M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*,
Fund. Math. 192 (2006) 67–76). We prove `Ind Y ≤ 2` and `ind Y ≤ 2`; for `Y = A` and
`J = univ` this is the upper half of the paper's statement `ind X = Ind X = 2`.

The argument follows the outline of the paper's proof, organized through a separation lemma
instead of the Urysohn inequality: the space is cosmic, hence completely normal and
hereditarily Lindelöf. Its part off the union `P` of the rational circles carries the euclidean
topology and is zero-dimensional, so by the inductive step it suffices that every closed
`F ⊆ P` has `Ind F ≤ 1`. In such an `F` the countable set `F ∩ Q` is zero-dimensional, and every
closed `F' ⊆ F \ Q` is zero-dimensional by the countable sum theorem: its pieces on the rational
circles are closed, carry the euclidean topology, and lie in the zero-dimensional sets
`ratCircle c \ Q`. Lindelöf zero-dimensional spaces have `Ind ≤ 0`, and `ind ≤ Ind` in `T₁`
spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper

variable {ι : Type} {K : ι → Set ℂ} {C : Set ℂ} {a : ι → ℕ → ℕ}

/-- **`Ind ≤ 2`.** Every subspace of `(ℂ, tauJ data J)` has large inductive dimension at most
`2`. -/
theorem largeInductiveDimLe_two_subspace (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι)
    (Y : Set ℂ) :
    @LargeInductiveDimLe 2 Y (@instTopologicalSpaceSubtype ℂ (· ∈ Y) (tauJ data J)) := by
  let _ : TopologicalSpace Y := @instTopologicalSpaceSubtype ℂ (· ∈ Y) (tauJ data J)
  have hcos : IsCosmicSpace Y := @isCosmicSpace_subspace ℂ (tauJ data J)
    (isCosmicSpace_tauJ data J) Y
  have := hcos.1
  have := hcos.2.1
  have := hereditarilyLindelofSpace_of_isCosmicSpace hcos
  have := completelyNormalSpace_of_isCosmicSpace hcos
  have hY : @IsInducing Y ℂ _ (tauJ data J) Subtype.val :=
    @IsInducing.mk Y ℂ _ (tauJ data J) Subtype.val rfl
  -- the part off `P`
  let Z : Set Y := {y | y.val ∉ P}
  have : ZeroDimensionalSpace Z := by
    have := zeroDimensionalSpace_compl_P
    exact zeroDimensionalSpace_of_isInducing (isInducing_comp_of hY IsInducing.subtypeVal)
      (W := Pᶜ) (fun z ↦ z.property) (nhds_tauJ_compl_P data J) this
  refine largeInductiveDimLe_succ_of_closed_disjoint (n := 1) Z fun F hF hFZ ↦ ?_
  have hFP : ∀ y : F, y.val.val ∈ P := fun y ↦ by
    by_contra h
    exact disjoint_left.1 hFZ y.property h
  have := completelyNormalSpace_of_isCosmicSpace (isCosmicSpace_subspace hcos F)
  -- the crossing points in `F`
  let Z' : Set F := {y | y.val.val ∈ Q}
  have hZ'c : Z'.Countable :=
    Q_countable.preimage (Subtype.val_injective.comp Subtype.val_injective)
  have : ZeroDimensionalSpace Z' := zeroDimensionalSpace_of_countable_set hZ'c
  refine largeInductiveDimLe_succ_of_closed_disjoint (n := 0) Z' fun F' hF' hF'Z' ↦ ?_
  refine @largeInductiveDimLe_zero_of_lindelof F' _ _ ?_
  -- the closed pieces of `F'` on the rational circles
  let e : F' → ℂ := fun y ↦ y.val.val.val
  have he : @IsInducing F' ℂ _ (tauJ data J) e :=
    isInducing_comp_of hY (IsInducing.subtypeVal.comp IsInducing.subtypeVal)
  let G : RatCircleIdx → Set F' := fun c ↦ e ⁻¹' ratCircle c
  have hGc : ∀ c, IsClosed (G c) := fun c ↦
    isClosed_preimage_of_le (tauJ_le data J) he Metric.isClosed_sphere
  have hGcov : (⋃ c, G c) = univ := eq_univ_of_forall fun y ↦ by
    obtain ⟨c, hc⟩ := mem_iUnion.1 (hFP y.val)
    exact mem_iUnion.2 ⟨c, hc⟩
  refine zeroDimensionalSpace_of_iUnion_closed_countable G hGc hGcov fun c ↦ ?_
  have := zeroDimensionalSpace_ratCircle_diff_Q c
  refine zeroDimensionalSpace_of_isInducing (isInducing_comp_of he IsInducing.subtypeVal)
    (W := ratCircle c \ Q) (fun y ↦ ⟨y.property, fun hQ ↦ ?_⟩)
    (nhds_tauJ_ratCircle_diff_Q data J c) this
  exact disjoint_left.1 hF'Z' y.val.property hQ

/-- **`ind ≤ 2`.** Every subspace of `(ℂ, tauJ data J)` has small inductive dimension at most
`2`. -/
theorem smallInductiveDimLe_two_subspace (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι)
    (Y : Set ℂ) :
    @SmallInductiveDimLe 2 Y (@instTopologicalSpaceSubtype ℂ (· ∈ Y) (tauJ data J)) := by
  let _ : TopologicalSpace Y := @instTopologicalSpaceSubtype ℂ (· ∈ Y) (tauJ data J)
  have : T1Space Y := (@isCosmicSpace_subspace ℂ (tauJ data J) (isCosmicSpace_tauJ data J) Y).2.1
  exact smallInductiveDimLe_of_largeInductiveDimLe (largeInductiveDimLe_two_subspace data J Y)

/-- **U1.** Charalambous's space `A` (with the topology `tauJ data univ`) has `Ind ≤ 2`. -/
theorem largeInductiveDimLe_two (data : ∀ α, ThmOneData (K α) Cgrid (a α)) :
    @LargeInductiveDimLe 2 {z : ℂ // z ∈ A}
      (@instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data univ)) :=
  largeInductiveDimLe_two_subspace data univ A

/-- **U2.** Charalambous's space `A` (with the topology `tauJ data univ`) has `ind ≤ 2`. -/
theorem smallInductiveDimLe_two (data : ∀ α, ThmOneData (K α) Cgrid (a α)) :
    @SmallInductiveDimLe 2 {z : ℂ // z ∈ A}
      (@instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data univ)) :=
  smallInductiveDimLe_two_subspace data univ A

end TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper
