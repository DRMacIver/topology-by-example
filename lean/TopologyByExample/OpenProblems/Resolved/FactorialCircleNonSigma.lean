/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Compact
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# The factorial circle orbit has no compact neighbourhood

For large multiples n of m the parameter n! / m gives a sequence vanishing
before n with maximal norm 1 / m at n. No compact family of sequences converging
to zero can contain all these points for a fixed m.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Metric
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.FactorialCircleNonSigma

open PolishSpaces

local notation "T" => AddCircle (1 : ℝ)

private theorem tail_bound (G : AddSubgroup C(OnePoint ℕ, T))
    (hinf : ∀ x : G, x.val ∞ = 0) {K : Set G} (hc : IsCompact K) {δ : ℝ} (hd : 0 < δ) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ x ∈ K, ‖x.val (n : ℕ)‖ < δ := by
  let U : Set (G × OnePoint ℕ) := {p | ‖p.1.val p.2‖ < δ}
  have hu : IsOpen U := isOpen_lt
    ((continuous_subtypeVal.comp continuous_fst).eval continuous_snd).norm continuous_const
  have hs : K ×ˢ ({∞} : Set (OnePoint ℕ)) ⊆ U := by
    rintro ⟨x, y⟩ ⟨_, hy⟩
    change y = ∞ at hy
    change ‖x.val y‖ < δ
    rwa [hy, hinf, norm_zero]
  obtain ⟨_, V, -, hv, hk, hi, h⟩ := generalized_tube_lemma hc isCompact_singleton hu hs
  have ht : Tendsto (fun n : ℕ ↦ (n : OnePoint ℕ)) atTop (𝓝 ∞) :=
    (OnePoint.continuous_iff_from_nat id).mp continuous_id
  obtain ⟨N, hn⟩ := eventually_atTop.1 (ht (hv.mem_nhds (hi rfl)))
  exact ⟨N, fun n hN x hx ↦ h (a := (x, n)) ⟨hk hx, hn n hN⟩⟩

private theorem spike {m k : ℕ} (hm : 0 < m) (n : ℕ) (hn : n = m * k) :
    ∀ j : ℕ, ‖(((n.factorial : ℝ) / m / j.factorial : ℝ) : T)‖ ≤ 1 / (m : ℝ) := by
  intro j
  have hj : 0 < (j.factorial : ℝ) := by positivity
  have hm' : 0 < (m : ℝ) := by positivity
  rcases lt_or_ge j n with h | h
  · have hdiv : m * j.factorial ∣ n.factorial := by
      cases n with
      | zero => omega
      | succ n =>
        rw [Nat.factorial_succ]
        exact Nat.mul_dvd_mul ⟨k, hn⟩ (Nat.factorial_dvd_factorial (Nat.le_of_lt_succ h))
    obtain ⟨a, ha⟩ := hdiv
    have he : (((n.factorial : ℝ) / m / j.factorial : ℝ) : T) = 0 := by
      refine (AddCircle.coe_eq_zero_iff 1).mpr ⟨a, ?_⟩
      rw [ha]
      simp only [zsmul_eq_mul, Int.cast_natCast, mul_one, Nat.cast_mul]
      field_simp
    rw [he, norm_zero]
    positivity
  · refine (show ‖(((n.factorial : ℝ) / m / j.factorial : ℝ) : T)‖ ≤
        ‖((n.factorial : ℝ) / m / j.factorial)‖ from
      QuotientAddGroup.norm_mk_le_norm).trans ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    have hle : (n.factorial : ℝ) ≤ j.factorial := by exact_mod_cast Nat.factorial_le h
    field_simp
    exact hle

/-- A complete group of null sequences containing the real factorial orbit
cannot be σ-compact. -/
public theorem nonSigma (G : AddSubgroup C(OnePoint ℕ, T)) [CompleteSpace G]
    (hinf : ∀ x : G, x.val ∞ = 0)
    (hreal : ∀ r : ℝ, ∃ x : G, ∀ n : ℕ, x.val n = ((r / (n.factorial : ℝ) : ℝ) : T)) :
    ¬ SigmaCompactSpace G := by
  intro hσ
  have : AdmitsTopologicalGroupStructure G := admitsTopologicalGroupStructure_of_addGroup
  have : BihomogeneousSpace G := admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace G := bihomogeneous_homogeneous
  have : BaireSpace G := BaireSpace.of_completelyPseudoMetrizable
  have : LocallyCompactSpace G := homogeneous_sigmaCompact_t2_baire_locallyCompact
  obtain ⟨K, hc, hK⟩ := exists_compact_mem_nhds (0 : G)
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp hK
  obtain ⟨a, ha⟩ := exists_nat_one_div_lt (lt_min hε (by norm_num : (0 : ℝ) < 1 / 2))
  let m := a + 1
  have hm : 0 < m := Nat.succ_pos _
  have hsmall : 1 / (m : ℝ) < min ε (1 / 2) := by simpa [m] using ha
  have hp : 0 < 1 / (m : ℝ) := by positivity
  obtain ⟨N, hN⟩ := tail_bound G hinf hc hp
  let n := m * (N + 1)
  obtain ⟨x, hx⟩ := hreal ((n.factorial : ℝ) / m)
  have hxk : x ∈ K := by
    apply he
    change dist x.val 0 < ε
    rw [dist_zero_right]
    refine lt_of_le_of_lt ((x.val.norm_le hp.le).mpr ?_) (lt_min_iff.mp hsmall).1
    intro t
    induction t using OnePoint.rec with
    | infty => rw [hinf, norm_zero]; exact hp.le
    | coe j =>
      rw [hx]
      exact spike (k := N + 1) hm n rfl j
  have hne : N ≤ n := le_trans (Nat.le_succ N) (Nat.le_mul_of_pos_left _ hm)
  have hh := hN n hne x hxk
  have hcalc : (n.factorial : ℝ) / m / n.factorial = 1 / (m : ℝ) := by
    have : 0 < (n.factorial : ℝ) := by positivity
    field_simp
  rw [hx, hcalc, (AddCircle.norm_coe_eq_abs_iff 1 (x := 1 / (m : ℝ)) one_ne_zero).mpr
    (by rw [abs_of_pos hp, abs_one]; exact (lt_min_iff.mp hsmall).2.le), abs_of_pos hp] at hh
  exact lt_irrefl _ hh

end TopologyByExample.OpenProblems.Resolved.FactorialCircleNonSigma
