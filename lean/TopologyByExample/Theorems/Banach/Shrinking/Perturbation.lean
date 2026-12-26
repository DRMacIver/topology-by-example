/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Contracting
public import Mathlib.Analysis.Normed.Module.Basic
public import TopologyByExample.Theorems.Banach.Frechet.Tolerance

/-!
# Controlled changes of coordinates with parameters

A perturbation of the identity with Lipschitz constant less than one
is invertible, continuously in any additional parameters. In particular
one can carry one graph to a nearby graph by a small homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Topology Function Filter Set
open scoped NNReal

namespace TopologyByExample.Banach

/-- The fixed point of a family of contractions with a common constant
varies continuously, assuming continuity in the parameter at each point. -/
theorem continuous_fixedPoint {P X : Type*} [TopologicalSpace P] [MetricSpace X]
    [CompleteSpace X] [Nonempty X] {K : ℝ≥0} {f : P → X → X}
    (h : ∀ p, ContractingWith K (f p)) (hc : ∀ x, Continuous fun p ↦ f p x) :
    Continuous fun p ↦ ContractingWith.fixedPoint (f p) (h p) := by
  let a (p) := ContractingWith.fixedPoint (f p) (h p)
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  change Tendsto a (𝓝 p) (𝓝 (a p))
  rw [tendsto_iff_dist_tendsto_zero]
  have ht : Tendsto (fun q ↦ dist (a p) (f q (a p)) / (1 - K)) (𝓝 p) (𝓝 0) := by
    simpa only [(h p).fixedPoint_isFixedPt.eq, dist_self, zero_div, a] using
      (tendsto_const_nhds (x := a p) |>.dist ((hc (a p)).tendsto p)).div_const (1 - K)
  refine squeeze_zero (fun _ ↦ dist_nonneg) (fun q ↦ ?_) ht
  rw [dist_comm]
  exact (h q).dist_fixedPoint_le (a p)

variable {P E : Type*} [TopologicalSpace P]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

omit [NormedSpace ℝ E] in
/-- Perturbations by small Lipschitz maps give homeomorphisms of the
product with any parameter space. -/
theorem exists_perturbation {K : ℝ≥0} (hK : K < 1) {f : P → E → E}
    (hf : Continuous fun u : E × P ↦ f u.2 u.1) (hl : ∀ p, LipschitzWith K (f p)) :
    ∃ e : E × P ≃ₜ E × P, ∀ x p, e (x, p) = (x + f p x, p) := by
  let g (u : E × P) (x : E) := u.1 - f u.2 x
  have hg (u) : ContractingWith K (g u) := by
    refine ⟨hK, LipschitzWith.of_dist_le_mul fun x y ↦ ?_⟩
    unfold g
    rw [dist_sub_left]
    exact (hl _).dist_le_mul _ _
  let a (u) := ContractingWith.fixedPoint (g u) (hg u)
  have ha : Continuous a := continuous_fixedPoint hg
    (fun _ ↦ continuous_fst.sub (hf.comp (continuous_const.prodMk continuous_snd)))
  have he (u) : u.1 - f u.2 (a u) = a u := (hg u).fixedPoint_isFixedPt
  refine ⟨{ toFun := fun u ↦ (u.1 + f u.2 u.1, u.2)
            invFun := fun u ↦ (a u, u.2)
            left_inv := ?_
            right_inv := ?_
            continuous_toFun := (continuous_fst.add hf).prodMk continuous_snd
            continuous_invFun := ha.prodMk continuous_snd }, fun _ _ ↦ rfl⟩
  · intro u
    refine Prod.ext ?_ rfl
    exact ((hg (u.1 + f u.2 u.1, u.2)).fixedPoint_unique
      (show IsFixedPt _ u.1 from add_sub_cancel_right _ _)).symm
  · intro u
    exact Prod.ext (sub_eq_iff_eq_add.mp (he u)).symm rfl

end TopologyByExample.Banach
