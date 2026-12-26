/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Analysis.Normed.Operator.Basic

/-!
# Pointwise isometric representations

A strongly continuous isometric representation of an additive group A on E
induces one of C(K,A) on C(K,E) for K compact. If a single orbit
embeds A, then the orbit of the corresponding constant function embeds C(K,A)
in the supremum norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Function

namespace TopologyByExample.Banach

/-- A strongly continuous action of an additive group by real linear isometries. -/
structure IsometricRepresentation (A E : Type*) [AddGroup A] [TopologicalSpace A]
    [NormedAddCommGroup E] [NormedSpace ℝ E] where
  /-- The operators of the representation. -/
  act : A → E →L[ℝ] E
  /-- Each operator preserves norms. -/
  norm_act : ∀ t x, ‖act t x‖ = ‖x‖
  /-- The identity acts trivially. -/
  zero_act : ∀ x, act 0 x = x
  /-- Addition corresponds to composition. -/
  add_act : ∀ s t x, act (s + t) x = act s (act t x)
  /-- Every orbit map is continuous. -/
  continuous_act : ∀ x, Continuous (fun t ↦ act t x)

namespace IsometricRepresentation

variable {A E : Type*} [AddGroup A] [TopologicalSpace A] [NormedAddCommGroup E]
  [NormedSpace ℝ E] (R : IsometricRepresentation A E)

/-- Each operator is bijective, with inverse given by the opposite group element. -/
theorem bijective (t : A) : Bijective (R.act t) := by
  have h (a : A) : LeftInverse (R.act (-a)) (R.act a) := by
    intro x
    rw [← R.add_act, neg_add_cancel, R.zero_act]
  exact ⟨(h t).injective, by simpa only [neg_neg] using (h (-t)).surjective⟩

/-- An isometric action with continuous orbit maps is jointly continuous. -/
theorem continuous_joint : Continuous (fun p : A × E ↦ R.act p.1 p.2) := by
  refine continuous_iff_continuousAt.mpr fun p ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have ht := ((R.continuous_act p.2).comp (continuous_fst (Y := E))).tendsto p
  have hx := continuous_snd.tendsto p
  filter_upwards [Metric.tendsto_nhds.mp ht _ (half_pos hε),
    Metric.tendsto_nhds.mp hx _ (half_pos hε)] with y hy hy'
  refine (dist_triangle _ (R.act y.1 p.2) _).trans_lt ?_
  rw [dist_eq_norm, ← map_sub, R.norm_act, ← dist_eq_norm]
  exact add_halves ε ▸ add_lt_add hy' hy

/-- A single embedded orbit suffices for a topological embedding in the strong
operator topology. -/
theorem isEmbedding_of_orbit {v : E} (hv : IsEmbedding fun t ↦ R.act t v) :
    IsEmbedding (fun t ↦ (R.act t : E → E)) :=
  IsEmbedding.of_comp (continuous_pi R.continuous_act) (continuous_apply v) hv

variable (K : Type*) [TopologicalSpace K] [CompactSpace K]

/-- The pointwise action by a continuous group-valued map on continuous vector-valued maps. -/
def pointwiseOp (g : C(K, A)) : C(K, E) →L[ℝ] C(K, E) :=
  LinearMap.mkContinuous
    { toFun := fun x ↦ ⟨fun k ↦ R.act (g k) (x k),
        R.continuous_joint.comp (g.continuous.prodMk x.continuous)⟩
      map_add' := fun x y ↦ ContinuousMap.ext fun k ↦ map_add (R.act (g k)) (x k) (y k)
      map_smul' := fun c x ↦ ContinuousMap.ext fun k ↦ map_smul (R.act (g k)) c (x k) }
    1 fun x ↦ by
      rw [one_mul]
      exact (ContinuousMap.norm_le _ (norm_nonneg x)).mpr fun k ↦
        (R.norm_act (g k) (x k)).trans_le (x.norm_coe_le_norm k)

/-- Evaluation of the pointwise action. -/
theorem pointwiseOp_apply (g : C(K, A)) (x : C(K, E)) (k : K) :
    R.pointwiseOp K g x k = R.act (g k) (x k) := rfl

variable [IsTopologicalAddGroup A]

/-- The pointwise representation on continuous maps. -/
def pointwise : IsometricRepresentation C(K, A) C(K, E) where
  act := R.pointwiseOp K
  norm_act g x := by
    apply le_antisymm
    · exact (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun k ↦
        (R.norm_act (g k) (x k)).trans_le (x.norm_coe_le_norm k)
    · exact (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun k ↦
        (R.norm_act (g k) (x k)).symm.trans_le ((R.pointwiseOp K g x).norm_coe_le_norm k)
  zero_act x := ContinuousMap.ext fun k ↦ R.zero_act (x k)
  add_act g h x := ContinuousMap.ext fun k ↦ R.add_act (g k) (h k) (x k)
  continuous_act x := ContinuousMap.continuous_of_continuous_uncurry _ <|
    R.continuous_joint.comp (continuous_eval.prodMk (x.continuous.comp continuous_snd))

/-- A topologically embedded orbit gives a topologically embedded orbit of the
pointwise action, witnessed by a constant map. -/
theorem isEmbedding_pointwise_orbit {v : E} (hv : IsEmbedding fun t ↦ R.act t v) :
    IsEmbedding (fun g : C(K, A) ↦ (R.pointwise K).act g (ContinuousMap.const K v)) :=
  ContinuousMap.isEmbedding_postcomp (X := K) ⟨_, R.continuous_act v⟩ hv

end IsometricRepresentation

end TopologyByExample.Banach
