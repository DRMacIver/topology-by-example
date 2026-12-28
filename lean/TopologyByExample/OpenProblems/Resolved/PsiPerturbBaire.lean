/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.LinearCombination

/-!
# Avoiding countably many equalities of differences

The bounded continuous functions which are constant on each of a prescribed
collection of pairs form a closed subspace for the uniform norm. A direction
distinguishing two differences makes the corresponding inequality dense in
this subspace, even after adding an arbitrary fixed function. Baire's theorem
then gives a uniformly small perturbation satisfying all the inequalities.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.PsiLabels

variable {X I K : Type} [TopologicalSpace X]

/-- Simultaneously avoid countably many equalities of differences while
keeping a given set of pairs fixed and the perturbation uniformly small. -/
public theorem perturb_baire [Countable K] (p q : I → X) (J : Set I)
    (a b c d : K → X) (sep : ∀ k, ∃ v : X →ᵇ ℝ,
      (∀ j, j ∉ J → v (p j) = v (q j)) ∧ v (a k) - v (b k) ≠ v (c k) - v (d k))
    (f : X → ℝ) (ε : ℝ) (hε : 0 < ε) :
    ∃ g : X →ᵇ ℝ, (∀ j, j ∉ J → g (p j) = g (q j)) ∧ (∀ x, |g x| < ε) ∧
      ∀ k, (f (a k) + g (a k)) - (f (b k) + g (b k)) ≠
        (f (c k) + g (c k)) - (f (d k) + g (d k)) := by
  let E : Set (X →ᵇ ℝ) := {g | ∀ j, j ∉ J → g (p j) = g (q j)}
  have hclosed : IsClosed E := by
    rw [show E = ⋂ j ∈ Jᶜ, {g : X →ᵇ ℝ | g (p j) = g (q j)} by ext; simp [E]]
    exact isClosed_biInter fun j _ ↦ isClosed_eq (continuous_eval_const _) (continuous_eval_const _)
  have : CompleteSpace E := hclosed.isComplete.completeSpace_coe
  let F (x : X) (u : E) := f x + u.val x
  have hF (x) : Continuous (F x) := continuous_const.add (continuous_subtypeVal.eval_const x)
  let W (k : K) := {u : E | F (a k) u - F (b k) u ≠ F (c k) u - F (d k) u}
  have ho (k) : IsOpen (W k) := isOpen_ne_fun
    ((hF (a k)).sub (hF (b k))) ((hF (c k)).sub (hF (d k)))
  have hd (k) : Dense (W k) := by
    intro u
    apply mem_closure_iff.mpr
    intro U hU hu
    by_cases h : F (a k) u - F (b k) u = F (c k) u - F (d k) u
    · obtain ⟨v, hv, hvk⟩ := sep k
      let L (r : ℝ) : E := ⟨u.val + r • v, by
        intro j hj
        change u.val (p j) + r * v (p j) = u.val (q j) + r * v (q j)
        rw [u.property j hj, hv j hj]⟩
      have hL : Continuous L :=
        (continuous_const.add (continuous_id.smul continuous_const)).subtype_mk _
      have hzero : L 0 = u := Subtype.ext (by change u.val + (0 : ℝ) • v = u.val; simp)
      have hmem : L ⁻¹' U ∈ 𝓝 (0 : ℝ) := (hU.preimage hL).mem_nhds (show L 0 ∈ U by rwa [hzero])
      obtain ⟨l, r, ⟨hl, hr⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hmem
      obtain ⟨s, hs, hsr⟩ := exists_between hr
      refine ⟨L s, hsub ⟨hl.trans hs, hsr⟩, ?_⟩
      intro e
      have eq (x : X) : F x (L s) = F x u + s * v x := by
        change f x + (u.val x + s * v x) = (f x + u.val x) + s * v x
        exact (add_assoc _ _ _).symm
      change F (a k) (L s) - F (b k) (L s) = F (c k) (L s) - F (d k) (L s) at e
      rw [eq, eq, eq, eq] at e
      apply mul_ne_zero hs.ne' (sub_ne_zero.mpr hvk)
      linear_combination e - h
    exact ⟨u, hu, h⟩
  let z : E := ⟨0, fun _ _ ↦ rfl⟩
  obtain ⟨u, hu, hw⟩ := (dense_iInter_of_isOpen ho hd).inter_open_nonempty
    (Metric.ball z ε) Metric.isOpen_ball ⟨z, Metric.mem_ball_self hε⟩
  refine ⟨u.val, u.property, ?_, mem_iInter.mp hw⟩
  intro x
  have hn : ‖u.val‖ < ε := by
    rw [← dist_zero_right]
    exact hu
  rw [← Real.norm_eq_abs]
  exact (u.val.norm_coe_le_norm x).trans_lt hn

end TopologyByExample.OpenProblems.Resolved.PsiLabels
