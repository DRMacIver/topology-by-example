/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.CantorPattern
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A Polish group whose Rosenthal representations kill every constant translation

Iterating the comparison of consecutive ternary ranges connects a small
perturbation of zero to a small perturbation of any given constant. Continuity
then forces all coefficients to be equal at zero and at that constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology

namespace TopologyByExample.Banach.CantorColour

open scoped Semidirect

attribute [local instance] homeomorphTopology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (π : StrongLinearAction Motion E) (v : E) (ψ : StrongDual ℝ E)

/-- Iterate the shift comparison over an arbitrary finite number of steps. -/
theorem tendsto_shift_nat (hE : IsRosenthal E) (d : ℝ) (m : ℕ) :
    Tendsto (fun n ↦ value π v ψ (paint (levels 0 d) (trit n 0)) -
      value π v ψ (paint (levels (m * d) d) (trit n 0))) atTop (𝓝 0) := by
  induction m with
  | zero => simp
  | succ m ih =>
    simpa [add_mul, sub_add_sub_cancel] using ih.add (tendsto_shift π v ψ hE (m * d) d)

/-- A three-term colouring with small step is close to its initial value. -/
theorem dist_paint_const (a d : ℝ) (p : C(K, Fin 3)) :
    dist (paint (levels a d) p) (ContinuousMap.const K a) ≤ |d| * 2 := by
  rw [dist_eq_norm, ContinuousMap.norm_le _ (by positivity)]
  intro x
  change ‖a + d * (p x).val - a‖ ≤ _
  rw [add_sub_cancel_left, Real.norm_eq_abs, abs_mul, Nat.abs_cast]
  exact mul_le_mul_of_nonneg_left (by exact_mod_cast Nat.le_of_lt_succ (p x).isLt)
    (abs_nonneg d)

/-- Every coefficient has the same value on all constant translations. -/
theorem value_const (hE : IsRosenthal E) (t : ℝ) :
    value π v ψ (ContinuousMap.const K t) = value π v ψ 0 := by
  let F := value π v ψ
  let c := ContinuousMap.const K t
  change F c = F 0
  by_contra hn
  let ε := |F c - F 0| / 4
  have hε : 0 < ε := div_pos (abs_pos.mpr (sub_ne_zero.mpr hn)) (by norm_num)
  have hc : Continuous F := continuous_value π v ψ
  obtain ⟨r, hr, h₀⟩ := Metric.continuousAt_iff.mp (hc.continuousAt (x := 0)) ε hε
  obtain ⟨s, hs, h₁⟩ := Metric.continuousAt_iff.mp (hc.continuousAt (x := c)) ε hε
  have hp := lt_min hr hs
  obtain ⟨m, hm⟩ := exists_nat_gt (|t| * 2 / min r s)
  have hm' : 0 < (m : ℝ) := lt_of_le_of_lt (by positivity) hm
  let d := t / m
  have he : m * d = t := mul_div_cancel₀ _ hm'.ne'
  have hd : |d| * 2 < min r s := by
    unfold d
    rw [abs_div, abs_of_pos hm', div_mul_eq_mul_div, div_lt_iff₀ hm', mul_comm (min r s)]
    exact (div_lt_iff₀ hp).mp hm
  obtain ⟨n, h⟩ := (Metric.tendsto_nhds.mp (tendsto_shift_nat π v ψ hE d m) ε hε).exists
  rw [Real.dist_eq, sub_zero, he] at h
  let p := trit n 0
  have ha : dist (paint (levels 0 d) p) 0 < r :=
    (dist_paint_const 0 d p).trans_lt (lt_min_iff.mp hd).1
  have hb : dist (paint (levels t d) p) c < s :=
    (dist_paint_const t d p).trans_lt (lt_min_iff.mp hd).2
  have ha' := h₀ ha
  have hb' := h₁ hb
  rw [Real.dist_eq] at ha' hb'
  change |F (paint (levels 0 d) p) - F (paint (levels t d) p)| < ε at h
  have hd' : 4 * ε ≤ |F c - F 0| := by unfold ε; linarith
  rcases le_abs.mp hd' with hd' | hd' <;>
    linarith [abs_lt.mp h, abs_lt.mp ha', abs_lt.mp hb']

/-- Every Rosenthal representation of this semidirect product kills every
constant translation. -/
theorem act_const (hE : IsRosenthal E) (t : ℝ) :
    π.act (translate (ContinuousMap.const K t)) v = v := by
  apply sub_eq_zero.mp
  apply norm_eq_zero.mp
  obtain ⟨f, _, hf⟩ := exists_dual_vector'' ℝ
    (π.act (translate (ContinuousMap.const K t)) v - v)
  change f _ = ‖π.act (translate (ContinuousMap.const K t)) v - v‖ at hf
  rw [← hf, map_sub, sub_eq_zero]
  have h := value_const π v f hE t
  unfold value StrongLinearAction.coefficient at h
  rw [show translate 0 = 1 from rfl, π.one_act] at h
  exact h

/-- The normal subgroup contains nonidentity constant translations. -/
theorem translate_one_ne : translate (ContinuousMap.const K 1) ≠ 1 := by
  intro he
  have h : (ContinuousMap.const K (1 : ℝ)) = 0 :=
    congrArg (fun g : Motion ↦ g.left.toAdd) he
  exact one_ne_zero (show (1 : ℝ) = 0 from DFunLike.congr_fun h (fun _ ↦ false))

end TopologyByExample.Banach.CantorColour
