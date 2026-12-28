/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionIndices
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
import TopologyByExample.Theorems.CpBoolMetrizable

/-!
# Metacompactness on closed ordinals

The finite jump and step approximation criteria for complete
well orders apply at every infinite initial ordinal. A closed
target embedding transfers metacompactness to separable discrete targets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal CpOrdinal

variable (α : Ordinal.{0})

/-- The ordinal with its point at infinity is the order with an added top. -/
def orderModel : Domain α ≃ₜ WithTop (Index α) := by
  have : CompactSpace (WithTop (Index α)) := compactSpace_withTop_of_wellFoundedLT
  exact onePointHomeomorphWithTop _

private theorem sigma_cover_aux (S : Set {f : Domain α → ℝ // Continuous f}) :
    SigmaMetacompact S := by
  let : ConditionallyCompleteLinearOrderBot (Index α) :=
    WellFoundedLT.conditionallyCompleteLinearOrderBot _
  let : SuccOrder (WithTop (Index α)) := SuccOrder.ofLinearWellFoundedLT _
  let e := orderModel α
  refine isSigmaMetacompact_of_approx (e.symm ∘ Order.succ) e.symm
    (fun F q ↦ stepFn F q ∘ e) (fun f hf ↦ ?_) (fun f hf δ hδ ↦ ?_) S
  · exact finite_jumps (f ∘ e.symm) (hf.comp e.symm.continuous)
  obtain ⟨F, q, hj, ha⟩ := exists_step_approx _ (hf.comp e.symm.continuous) δ hδ
  exact ⟨F, q, hj, fun x ↦ by simpa using ha (e x)⟩

/-- Every subspace of the real-valued function space is σ-metacompact. -/
theorem sigma_cover (S : Set (Space α ℝ)) : SigmaMetacompact S :=
  isSigmaMetacompact_of_homeomorph
    (sigma_cover_aux α (PointwiseFunctionSpace.homeomorphSubtype '' S))
    (PointwiseFunctionSpace.homeomorphSubtype.image S).symm

/-- The complete ordinal order lets us upgrade the cover property. -/
theorem metacompact : MetacompactSpace (Space α ℝ) := by
  let : ConditionallyCompleteLinearOrderBot (Index α) :=
    WellFoundedLT.conditionallyCompleteLinearOrderBot _
  let : SuccOrder (WithTop (Index α)) := SuccOrder.ofLinearWellFoundedLT _
  exact (Homeomorph.metacompactSpace_iff PointwiseFunctionSpace.homeomorphSubtype).mpr
    (metacompact_of_sigma (orderModel α).symm
      (isSigmaMetacompact_of_homeomorph (sigma_cover_aux α Set.univ) (Homeomorph.Set.univ _)))

/-- A target homeomorphic to a closed subspace of the real line. -/
def RealTarget (G : Type) [TopologicalSpace G] : Prop :=
  ∃ j : C(G, ℝ), IsClosedEmbedding j

theorem real_target : RealTarget ℝ := ⟨ContinuousMap.id _, IsClosedEmbedding.id⟩

/-- Separable discrete targets embed as closed subspaces of the real line. -/
theorem discrete_target (G : Type) [TopologicalSpace G] [DiscreteTopology G] [SeparableSpace G] :
    RealTarget G := by
  have : Countable G := separableSpace_iff_countable.mp inferInstance
  obtain ⟨e, he⟩ := Countable.exists_injective_nat G
  refine ⟨⟨fun x ↦ (e x : ℝ), continuous_of_discreteTopology⟩,
    Metric.isClosedEmbedding_of_pairwise_le_dist zero_lt_one ?_⟩
  have hdist (m n : ℕ) (h : m < n) : 1 ≤ dist (m : ℝ) n := by
    rw [Real.dist_eq, abs_sub_comm]
    exact le_abs.mpr (.inl (le_sub_iff_add_le'.mpr (by exact_mod_cast Nat.succ_le_of_lt h)))
  intro x y hxy
  rcases (he.ne hxy).lt_or_gt with h | h
  · exact hdist _ _ h
  rw [dist_comm]
  exact hdist _ _ h

theorem target_metacompact (G : Type) [TopologicalSpace G] (h : RealTarget G) :
    MetacompactSpace (Space α G) := by
  obtain ⟨j, hj⟩ := h
  have := metacompact α
  exact (PointwiseFunctionSpace.isClosedEmbedding_postcomp j hj).metacompactSpace

end TopologyByExample.OrdinalFunction
