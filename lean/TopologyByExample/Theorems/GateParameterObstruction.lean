/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GateSelection
public import TopologyByExample.Theorems.HaverSelections
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Tactic.Linarith

/-!
# The failure of compatible index selection in the product of rays

For the increasing covers `x i < j`, continuous compatible indices would
yield a system of crossing labels by truncating the weights after the first
one above threshold. This also rules out proper maps from the parameter
space to normal paracompact spaces with Haver's property C.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Finset Filter Topology
open scoped NNReal unitInterval

noncomputable section

namespace TopologyByExample

/-- A sequence of continuous real functions reaching one at every point
can be thinned to locally finite weights without enlarging positive sets. -/
theorem locally_finite_weights {X : Type*} [TopologicalSpace X] (u : ℕ → X → ℝ)
    (hc : ∀ i, Continuous (u i)) (hu : ∀ x, ∃ i, 1 ≤ u i x) :
    ∃ v : ℕ → X → ℝ, (∀ i, Continuous (v i)) ∧ (∀ x, ∃ i, v i x = 1) ∧
      (∀ x, ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ i ≥ N, v i y = 0) ∧
      ∀ i x, 0 < v i x → 0 < u i x := by
  classical
  let a (t : ℝ) := min 1 (max 0 (2 * t))
  let d (t : ℝ) := min 1 (max 0 (3 - 4 * t))
  have ha : Continuous a := continuous_const.min (continuous_const.max
    (continuous_const.mul continuous_id))
  have hd : Continuous d := continuous_const.min (continuous_const.max
    (continuous_const.sub (continuous_const.mul continuous_id)))
  let v (i : ℕ) (x : X) := a (u i x) * ∏ k ∈ range i, d (u k x)
  refine ⟨v, fun i ↦ (ha.comp (hc i)).mul (continuous_finsetProd _
    fun k _ ↦ hd.comp (hc k)), ?_, ?_, ?_⟩
  · intro x
    have he : ∃ i, 1 / 2 ≤ u i x := by
      obtain ⟨i, hi⟩ := hu x
      exact ⟨i, by linarith⟩
    let i := Nat.find he
    have hi : 1 / 2 ≤ u i x := Nat.find_spec he
    have h1 : a (u i x) = 1 := min_eq_left (le_max_of_le_right (by linarith))
    have h2 : ∏ k ∈ range i, d (u k x) = 1 := by
      refine prod_eq_one fun k hk ↦ ?_
      have hl := Nat.find_min he (show k < i from mem_range.mp hk)
      exact min_eq_left (le_max_of_le_right (by linarith))
    exact ⟨i, by simp only [v, h1, h2, one_mul]⟩
  · intro x
    obtain ⟨k, hk⟩ := hu x
    refine ⟨k + 1, ?_⟩
    have ho : ∀ᶠ y in 𝓝 x, 3 / 4 < u k y :=
      (hc k).continuousAt.eventually (lt_mem_nhds (by linarith : 3 / 4 < u k x))
    filter_upwards [ho] with y hy i hi
    have h0 : d (u k y) = 0 := by
      dsimp [d]
      rw [max_eq_left (by linarith), min_eq_right zero_le_one]
    exact mul_eq_zero_of_right _ (prod_eq_zero (mem_range.mpr hi) h0)
  · intro i x hi
    by_contra! h
    have h0 : a (u i x) = 0 := by
      dsimp [a]
      rw [max_eq_left (by linarith), min_eq_right zero_le_one]
    exact hi.ne' (mul_eq_zero_of_left h0 _)

namespace Gate

/-- The increasing open covers on parameter space given by the strict
coordinate inequalities `x i < j` admit no compatible indices. -/
theorem no_compatible_functions (u : ℕ → Parameters → I)
    (hc : ∀ i, Continuous (u i)) (hu : ∀ x m, ∃ i ≥ m, u i x = 1)
    (hpair : ∀ x i j, i < j → u i x ≠ 0 → u j x ≠ 0 → x i < (j : ℝ≥0)) : False := by
  let a (x : Parameters) := max (1 : ℝ) (max (x 0 : ℝ) (x 1 : ℝ))
  let v (i : ℕ) (x : Parameters) := max 0 ((i : ℝ) - a x) * (u i x : ℝ)
  have ha : Continuous a := continuous_const.max
    ((NNReal.continuous_coe.comp (continuous_apply 0)).max
      (NNReal.continuous_coe.comp (continuous_apply 1)))
  have hv (i : ℕ) : Continuous (v i) :=
    (continuous_const.max (continuous_const.sub ha)).mul (continuous_subtypeVal.comp (hc i))
  have h1 (x : Parameters) : ∃ i, 1 ≤ v i x := by
    obtain ⟨m, hm⟩ := exists_nat_gt (a x + 1)
    obtain ⟨i, hi, he⟩ := hu x m
    have hl : a x + 1 < i := hm.trans_le (by exact_mod_cast hi)
    refine ⟨i, ?_⟩
    dsimp [v]
    rw [he, Set.Icc.coe_one, mul_one]
    exact le_max_of_le_right (by linarith)
  obtain ⟨p, hp, hone, hfin, hpos⟩ := locally_finite_weights v hv h1
  have hu' (x : Parameters) (i : ℕ) (hi : 0 < p i x) : u i x ≠ 0 := by
    have h := hpos i x hi
    intro he
    simp [v, he] at h
  refine no_crossing (fun w ↦ w.2) (fun i w ↦ p i w.1)
    (continuous_subtypeVal.comp continuous_snd) (fun _ ↦ rfl) (fun _ ↦ rfl)
    (fun _ _ i ↦ ((hp i).comp continuous_fst).continuousAt)
    (fun w _ ↦ hone w.1) ?_ ?_ ?_
  · intro w _
    obtain ⟨N, hn⟩ := hfin w.1
    exact ⟨N, continuous_fst.continuousAt.eventually hn⟩
  · intro w _ i hi
    have hl : a w.1 < i := by
      by_contra! h
      have he := hpos i _ hi
      simp [v, max_eq_left (sub_nonpos.mpr h)] at he
    obtain ⟨h1, h2⟩ := max_lt_iff.mp hl
    obtain ⟨h0, h3⟩ := max_lt_iff.mp h2
    exact ⟨by exact_mod_cast h1, by exact_mod_cast h0, by exact_mod_cast h3⟩
  · intro w _ i j hij hi hj
    exact hpair _ i j hij (hu' _ _ hi) (hu' _ _ hj)

/-- The product of rays admits no proper map to a normal paracompact
space with Haver's property C. -/
theorem not_proper_to_propertyC {Y : Type*} [TopologicalSpace Y] [NormalSpace Y]
    [ParacompactSpace Y] (hc : HasPropertyC Y) (p : Parameters → Y) : ¬ IsProperMap p := by
  intro hp
  let E (i j : ℕ) := {x : Parameters | x i < j}
  have ho (i j : ℕ) : IsOpen (E i j) :=
    isOpen_lt (continuous_apply _) continuous_const
  have hcov (i : ℕ) (x : Parameters) : ∃ j, x ∈ E i j := exists_nat_gt (x i)
  have hm (i : ℕ) : Monotone (E i) :=
    fun _ _ h _ hx ↦ lt_of_lt_of_le hx (Nat.cast_le.mpr h)
  obtain ⟨u, hu, hf, hpair⟩ := hc.compatible_functions_of_proper hp ho hcov hm
  exact no_compatible_functions (fun i ↦ u i ∘ p) (fun i ↦ (hu i).comp hp.continuous)
    (fun x ↦ hf (p x)) hpair

/-- The product of rays fails Haver's property C. -/
theorem not_propertyC : ¬ HasPropertyC Parameters := by
  let _ := TopologicalSpace.metrizableSpaceMetric Parameters
  exact fun h ↦ not_proper_to_propertyC h _ isProperMap_id

/-- If a Hausdorff space receives a proper map from the ray, every
neighbourhood in its countable power receives a proper map from the
product of rays. -/
theorem proper_into_power_nhds {X : Type*} [TopologicalSpace X] [T2Space X]
    {p : ℝ≥0 → X} (hp : IsProperMap p) {a : ℕ → X} {U : Set (ℕ → X)} (hu : U ∈ 𝓝 a) :
    ∃ f : Parameters → U, IsProperMap f := by
  rw [nhds_pi, Filter.mem_pi'] at hu
  obtain ⟨s, t, ht, hs⟩ := hu
  let N := s.sup id + 1
  let F (x : Parameters) (i : ℕ) := if i < N then a i else p (x (i - N))
  have hf (x : Parameters) : F x ∈ U := by
    apply hs
    intro i hi
    have he : i < N := Nat.lt_succ_of_le (le_sup (f := id) (mem_coe.mp hi))
    rw [show F x i = a i from ite_eq_left he]
    exact mem_of_mem_nhds (ht i)
  have hc : Continuous F := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i < N
    · simp only [F, hi, ↓reduceIte]
      exact continuous_const
    · simp only [F, hi, ↓reduceIte]
      exact hp.continuous.comp (continuous_apply _)
  let drop (y : U) (i : ℕ) := y.val (i + N)
  have hd : Continuous drop := continuous_pi fun i ↦
    (continuous_apply (i + N)).comp continuous_subtypeVal
  let f (x : Parameters) : U := ⟨F x, hf x⟩
  refine ⟨f, isProperMap_of_comp_of_t2 (hc.subtype_mk _) hd ?_⟩
  have he : drop ∘ f = (fun (x : Parameters) i ↦ p (x i)) := by
    ext x i
    simp [drop, f, F]
  rw [he]
  exact IsProperMap.pi_map (fun _ ↦ hp)

/-- Every neighbourhood in the countable power of the real line
receives a proper map from the product of rays. -/
theorem proper_into_real_power_nhds {a : ℕ → ℝ} {U : Set (ℕ → ℝ)} (hu : U ∈ 𝓝 a) :
    ∃ f : Parameters → U, IsProperMap f := by
  have hp : IsProperMap (fun x : ℝ≥0 ↦ (x : ℝ)) := isClosed_Ici.isProperMap_subtypeVal
  exact proper_into_power_nhds hp hu

/-- The obstruction persists in every neighbourhood in the countable
power of the real line. -/
theorem not_proper_real_power_nhds_to_propertyC {a : ℕ → ℝ} {U : Set (ℕ → ℝ)}
    (hu : U ∈ 𝓝 a) {Y : Type*} [TopologicalSpace Y] [NormalSpace Y] [ParacompactSpace Y]
    (hc : HasPropertyC Y) (p : U → Y) : ¬ IsProperMap p := by
  obtain ⟨f, hf⟩ := proper_into_real_power_nhds hu
  exact fun hp ↦ not_proper_to_propertyC hc _ (hp.comp hf)

end Gate

end TopologyByExample
