/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.NovakRecursion
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# Countable i-weight of a uniformly dense subspace need not pass to Cₚ(X)

Let X be the one-point compactification of a discrete set of cardinality continuum.
Every continuous real function on X can be uniformly approximated by functions
constant off a finite set. For each such approximation and requested precision,
choose a different constant within the requested error of the original constant.
Evaluation at infinity is then injective on the resulting uniformly dense family.
In contrast, the zero function together with the singleton indicators forms a copy
of X inside Cₚ(X), preventing a condensation of Cₚ(X) onto a second-countable space.

This gives a direct example for Tkachuk's *A Cₚ-Theory Problem Book: Special Features of
Function Spaces*, Problem 4.3.5. See also J. Aguilar-Velázquez, *On dense subspaces of
countable pseudocharacter in function spaces*, Topology Appl. 221 (2017), 59–68,
which gives a cardinal characterization.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2762

open Cardinal Set Filter Function TopologicalSpace Topology _root_.OnePoint TkachukCpOpenProblems

private abbrev D := WithDiscreteTopology ℝ
private abbrev X := _root_.OnePoint D
private instance : Uncountable D := (WithTopology.equiv ℝ ⊥).uncountable_iff.mpr inferInstance

private abbrev Param := ℝ × (D →₀ ℝ) × ℕ
private abbrev err (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

/-- Assign a different real constant to each finite approximation and requested precision. -/
private theorem tags : ∃ tag : Param → ℝ, Injective tag ∧
    ∀ p, tag p ∈ Ioo p.1 (p.1 + err p.2.2) := by
  classical
  have hd : #D = 𝔠 := (Cardinal.mk_congr (WithTopology.equiv ℝ ⊥)).trans Cardinal.mk_real
  have hp : #Param = 𝔠 := by
    simp only [Param, mk_prod, lift_id, mk_finsupp_of_infinite, hd, mk_real,
      mk_nat, max_self, continuum_mul_aleph0, continuum_mul_self]
  obtain ⟨e⟩ : Nonempty (Param ≃ NovakRecursion.Index 𝔠) := Cardinal.eq.mp
    (hp.trans (mk_ord_toType 𝔠).symm)
  let C (a : NovakRecursion.Index 𝔠) :=
    Ioo (e.symm a).1 ((e.symm a).1 + err (e.symm a).2.2)
  have hc (a) : 𝔠 ≤ #(C a) :=
    (mk_Ioo_real (lt_add_of_pos_right _ Nat.one_div_pos_of_nat)).ge
  let j := NovakRecursion.points 𝔠 aleph0_lt_continuum.le id C hc
  exact ⟨j ∘ e, (NovakRecursion.points_injective _ _ _ _ _).comp e.injective,
    fun p => by simpa only [Function.comp_apply, j, C, Equiv.symm_apply_apply] using
      (NovakRecursion.points_spec _ aleph0_lt_continuum.le id _ hc (e p)).1⟩

private def simple (r : ℝ) (a : D →₀ ℝ) : CpSpace X :=
  ⟨fun z => z.elim r (fun d => r + a d), by
    apply (continuous_iff_from_discrete _).mpr
    apply tendsto_const_nhds.congr'
    filter_upwards [a.support.finite_toSet.eventually_cofinite_notMem] with d hd
    change r = r + a d
    simp [Finsupp.notMem_support_iff.mp hd]⟩

private theorem exists_approx (f : CpSpace X) (n : ℕ) :
    ∃ a : D →₀ ℝ, ∀ d : D, |f.val ∞ + a d - f.val d| < err n := by
  classical
  have ht := (continuous_iff_from_discrete f.val).mp f.property
  have he := eventually_cofinite.mp (Metric.tendsto_nhds.mp ht (err n)
    Nat.one_div_pos_of_nat)
  let s := he.toFinset
  let a := Finsupp.indicator s (fun d _ => f.val d - f.val ∞)
  refine ⟨a, fun d => ?_⟩
  by_cases h : d ∈ s
  · simp only [a, Finsupp.indicator_of_mem h, add_sub_cancel, sub_self, abs_zero]
    exact Nat.one_div_pos_of_nat
  · have hsmall : dist (f.val d) (f.val ∞) < err n := by
      by_contra hh
      exact h (he.mem_toFinset.mpr hh)
    simpa [a, Finsupp.indicator_of_notMem h, ← Real.dist_eq, dist_comm] using hsmall

private theorem exists_dense_family :
    ∃ Y : Set (CpSpace X), IsUniformlyDenseInCp Y ∧ HasCountableIWeight Y := by
  obtain ⟨tag, hi, ht⟩ := tags
  let B (p : Param) := simple (tag p) p.2.1
  let Y := range B
  refine ⟨Y, ?_, ?_⟩
  · intro f
    choose a ha using exists_approx f
    let p (n : ℕ) : Param := (f.val ∞, a n, n)
    refine ⟨B ∘ p, fun n => mem_range_self _, fun ε hε => ?_⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const (half_pos hε))
    refine ⟨N, fun n hn z => ?_⟩
    have h1 := (ht (p n)).1
    have h2 := (ht (p n)).2
    change f.val ∞ < tag (p n) at h1
    change tag (p n) < f.val ∞ + err n at h2
    have hn' : err n < ε / 2 := hN n hn
    cases z using _root_.OnePoint.rec with
    | infty =>
      change |tag (p n) - f.val ∞| < ε
      rw [abs_lt]
      constructor <;> linarith
    | coe d =>
      change |tag (p n) + a n d - f.val d| < ε
      have hd := abs_lt.mp (ha n d)
      rw [abs_lt]
      constructor <;> linarith [hd.1, hd.2]
  · let v (y : Y) := y.val.val ∞
    have hv : Continuous v :=
      ((continuous_apply ∞).comp continuous_subtypeVal).comp continuous_subtypeVal
    have hinj : Injective v := by
      rintro ⟨_, p, rfl⟩ ⟨_, q, rfl⟩ h
      exact Subtype.ext (congrArg B (hi h))
    exact ⟨range v, inferInstance, inferInstance, inferInstance,
      rangeFactorization v, hv.subtype_mk _, rangeFactorization_injective.mpr hinj,
      rangeFactorization_surjective⟩

open scoped Classical in
private def spike (p q : X) : ℝ := if p = q ∧ p ≠ ∞ then 1 else 0

private theorem spike_continuous (p : X) : Continuous (spike p) := by
  classical
  cases p using _root_.OnePoint.rec with
  | infty =>
    change Continuous (fun q : X => if ∞ = q ∧ (∞ : X) ≠ ∞ then (1 : ℝ) else 0)
    simpa using (continuous_const : Continuous (fun _ : X => (0 : ℝ)))
  | coe d =>
    have hc : IsClopen ({(d : X)} : Set X) :=
      ⟨isClosed_singleton, FortSpaces.isOpen_singleton_coe d⟩
    convert hc.continuous_indicator (continuous_const (y := (1 : ℝ))) using 1
    ext q
    simp [spike, Set.indicator, eq_comm]

private theorem not_small : ¬ HasCountableIWeight (CpSpace X) := by
  classical
  rintro ⟨M, _, ht, _, g, hg, hbij⟩
  let j (p : X) : CpSpace X := ⟨spike p, spike_continuous p⟩
  have hj : Continuous j := by
    apply Continuous.subtype_mk
    refine continuous_pi fun q => ?_
    convert spike_continuous q using 1
    ext p
    by_cases h : p = q
    · simp [h]
    · simp [spike, h, Ne.symm h]
  have hi : Injective j := by
    intro p q h
    by_contra hne
    have he (x : X) : spike p x = spike q x := congrArg (fun k : CpSpace X => k.val x) h
    by_cases hp : p = ∞
    · subst p
      simpa [spike, hne, Ne.symm hne] using he q
    · simpa [spike, hp, hne, Ne.symm hne] using he p
  exact FortSpaces.not_firstCountableTopology (X := D)
    (((hg.comp hj).isClosedEmbedding (hbij.injective.comp hi)).isEmbedding.firstCountableTopology)

/-- Countable i-weight of a uniformly dense subspace does not bound the i-weight of Cₚ(X). -/
theorem disproved : ¬ CpUniformlyDenseCountableIWeightImpliesCountableIWeight := by
  obtain ⟨Y, hd, hw⟩ := exists_dense_family
  exact fun h => not_small (h X Y inferInstance hd hw)

end TopologyByExample.OpenProblems.Solutions.TbeOp2762
