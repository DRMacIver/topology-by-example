/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.CantorTuple
public import TopologyByExample.Theorems.Banach.Rosenthal.CantorProduct
public import TopologyByExample.Theorems.Banach.Rosenthal.SignPattern
import Mathlib.Tactic.Linarith

/-!
# Stability of matrix coefficients on full clopen colourings

On a Rosenthal space a fixed matrix coefficient cannot distinguish
two colourings with given values once each colour occurs in each
sufficiently short cylinder. Otherwise matching clopen partitions
reproduces arbitrary finite sign patterns on a single sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach.CantorColour

attribute [local instance] homeomorphTopology

open scoped Semidirect

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (π : StrongLinearAction Motion E) (v : E) (ψ : StrongDual ℝ E)

/-- Give a ternary colouring prescribed real values. -/
def paint (u : Fin 3 → ℝ) (p : C(K, Fin 3)) : C(K, ℝ) :=
  ⟨fun x ↦ u (p x), continuous_of_discreteTopology.comp p.continuous⟩

/-- Restriction of a coefficient to the translations. -/
def value (f : C(K, ℝ)) := π.coefficient v ψ (translate f)

/-- Translating by a variable function gives a continuous coefficient. -/
theorem continuous_value : Continuous (value π v ψ) :=
  (π.continuous_coefficient v ψ).comp continuous_translate

/-- A small change of variables on the left can be replaced, uniformly,
by changing the function on which the coefficient is evaluated. -/
theorem exists_reindex_depth {ε : ℝ} (hε : 0 < ε) :
    ∃ n, ∀ h : K ≃ₜ K, (∀ x, segment n (h x) = segment n x) → ∀ f g : C(K, ℝ),
      (∀ x, g (h x) = f x) →
        |π.coefficient v ψ (reindex h * translate f) - value π v ψ g| < ε := by
  let U := {h : K ≃ₜ K | ‖ψ‖ * ‖π.act (reindex h) v - v‖ < ε}
  have hu : U ∈ 𝓝 1 := by
    have hc : Continuous fun h ↦ ‖ψ‖ * ‖π.act (reindex h) v - v‖ :=
      continuous_const.mul (((π.continuous_act v).comp continuous_reindex).sub
        continuous_const).norm
    exact hc.continuousAt.preimage_mem_nhds (gt_mem_nhds (by
      simp only [map_one, π.one_act, sub_self, norm_zero, mul_zero]
      exact hε))
  obtain ⟨n, hn⟩ := exists_depth hu
  refine ⟨n, fun h hh f g he ↦ ?_⟩
  rw [reindex_translate he]
  unfold value StrongLinearAction.coefficient
  rw [π.mul_act, ← map_sub, ← map_sub, ← Real.norm_eq_abs]
  refine (ψ.le_opNorm _).trans_lt ?_
  rw [LinearIsometry.norm_map]
  exact hn h hh

/-- On full colourings, a matrix coefficient has arbitrarily small
oscillation at sufficiently deep levels. -/
theorem exists_stable_depth (hE : IsRosenthal E) (u : Fin 3 → ℝ)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ n, ∀ p q : C(K, Fin 3), FullAt n p → FullAt n q →
      |value π v ψ (paint u p) - value π v ψ (paint u q)| < ε := by
  by_contra! h
  obtain ⟨n, hn⟩ := exists_reindex_depth π v ψ (show 0 < ε / 4 by positivity)
  let a (i : ℕ) := translate (paint u (trit n i))
  refine hE.not_sign_pattern π v ψ a (half_pos hε) ?_
  intro m t
  let F (p : C(K, Fin 3)) := value π v ψ (paint u p)
  let R (i : Fin m) (p q : C(K, Fin 3)) :=
    if t i then F q + ε ≤ F p else F p + ε ≤ F q
  have hr (i : Fin m) (k : ℕ) : ∃ p q, FullAt k p ∧ FullAt k q ∧ R i p q := by
    obtain ⟨p, q, hp, hq, hd⟩ := h k
    change ε ≤ |F p - F q| at hd
    rcases le_abs.mp hd with hd | hd
    · by_cases hi : t i
      · exact ⟨p, q, hp, hq, by unfold R; rw [ite_eq_left hi]; linarith⟩
      · exact ⟨q, p, hq, hp, by unfold R; rw [ite_eq_right hi]; linarith⟩
    · by_cases hi : t i
      · exact ⟨q, p, hq, hp, by unfold R; rw [ite_eq_left hi]; linarith⟩
      · exact ⟨p, q, hp, hq, by unfold R; rw [ite_eq_right hi]; linarith⟩
  obtain ⟨p, q, hp, hq, hd⟩ := exists_full_pairs n R hr
  have lift (r : Fin m → C(K, Fin 3)) (hr : FullAt n (tuple r)) :
      ∃ b : Motion, ∀ i : Fin m, |π.coefficient v ψ (b * a i.val) - F (r i)| < ε / 4 := by
    obtain ⟨g, hg, he⟩ := (fullAt_tuple_trit n m).matching hr
    refine ⟨reindex g, fun i ↦ hn g hg _ _ fun x ↦ congrArg u (congrFun (he x) i)⟩
  obtain ⟨b, hb⟩ := lift p hp
  obtain ⟨c, hc⟩ := lift q hq
  refine ⟨b, c, fun i ↦ ?_⟩
  have hb' := abs_lt.mp (hb i)
  have hc' := abs_lt.mp (hc i)
  have hd' := hd i
  unfold R at hd'
  split_ifs at * <;> linarith

end TopologyByExample.Banach.CantorColour
