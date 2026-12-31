/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.MetricSpace.Isometry
import Mathlib.Topology.UniformSpace.CompactConvergence

/-!
# The complete metric of isotopies

Use the maximum of the two uniform distances, on evaluation and on inverse
evaluation. The start and inverse equations are closed conditions in the
product of the two spaces of continuous maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {X : Type*} [MetricSpace X]

local notation "P" => C(I × X, X) × C(I × X, X)

/-- Forward and inverse evaluation, as continuous maps. -/
@[expose] def evaluations (H : Isotopy X) : P :=
  (⟨_, H.continuous⟩, ⟨_, H.continuous_symm⟩)

theorem evaluations_injective : Function.Injective (evaluations (X := X)) := by
  rintro ⟨h, _, _, _⟩ ⟨g, _, _, _⟩ he
  have hg : h = g := funext fun t ↦ Homeomorph.ext fun x ↦
    congrArg (fun p : P ↦ p.1 (t, x)) he
  subst g
  rfl

private theorem range_evaluations :
    range (evaluations (X := X)) =
      (⋂ x, {p : P | p.1 (0, x) = x}) ∩
        ⋂ t, ⋂ x, {p : P | p.2 (t, p.1 (t, x)) = x} ∩
          {p : P | p.1 (t, p.2 (t, x)) = x} := by
  ext p
  simp only [mem_inter_iff, mem_iInter, mem_ofPred_eq]
  constructor
  · rintro ⟨H, rfl⟩
    exact ⟨H.start, fun t x ↦ ⟨(H.map t).symm_apply_apply x, (H.map t).apply_symm_apply x⟩⟩
  · rintro ⟨h₀, hi⟩
    let h (t : I) : X ≃ₜ X :=
      { toFun := fun x ↦ p.1 (t, x)
        invFun := fun x ↦ p.2 (t, x)
        left_inv := fun x ↦ (hi t x).1
        right_inv := fun x ↦ (hi t x).2
        continuous_toFun := p.1.continuous.comp (continuous_const.prodMk continuous_id)
        continuous_invFun := p.2.continuous.comp (continuous_const.prodMk continuous_id) }
    exact ⟨⟨h, h₀, p.1.continuous, p.2.continuous⟩, rfl⟩

variable [CompactSpace X]

instance : MetricSpace (Isotopy X) :=
  MetricSpace.induced evaluations evaluations_injective inferInstance

theorem isometry_evaluations : Isometry (evaluations (X := X)) :=
  fun _ _ ↦ rfl

instance : CompleteSpace (Isotopy X) := by
  apply isometry_evaluations.isUniformInducing.completeSpace
  rw [range_evaluations]
  apply IsClosed.isComplete
  refine IsClosed.inter (isClosed_iInter fun x ↦ ?_) (isClosed_iInter fun t ↦
    isClosed_iInter fun x ↦ IsClosed.inter ?_ ?_)
  · exact isClosed_eq (continuous_fst.eval_const _) continuous_const
  · exact isClosed_eq (continuous_snd.eval (continuous_const.prodMk
      (continuous_fst.eval_const _))) continuous_const
  · exact isClosed_eq (continuous_fst.eval (continuous_const.prodMk
      (continuous_snd.eval_const _))) continuous_const

theorem dist_lt_iff {F G : Isotopy X} {ε : ℝ} (hε : 0 < ε) :
    dist F G < ε ↔ (∀ t x, dist (F.map t x) (G.map t x) < ε) ∧
      (∀ t x, dist ((F.map t).symm x) ((G.map t).symm x) < ε) := by
  rw [← isometry_evaluations.dist_eq, Prod.dist_eq, max_lt_iff,
    ContinuousMap.dist_lt_iff hε, ContinuousMap.dist_lt_iff hε]
  simp only [Prod.forall]
  rfl

end TopologyByExample.FixedPointIndex.Isotopy
