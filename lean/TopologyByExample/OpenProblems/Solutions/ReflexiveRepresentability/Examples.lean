/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.Criterion
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# `c₀` and `C([0, 1])` are not reflexively representable

We apply the criterion `not_isReflexivelyRep_of_continuousMap` to two Banach spaces, viewed as
additive topological groups.

* `c₀`, realized as the continuous real functions on the one-point compactification of `ℕ` that
  vanish at infinity, with the supremum norm. The test functions are the indicators of the
  initial segments `{0, …, n - 1}` of `ℕ`. This is the theorem of Ferri and Galindo.
* `C([0, 1])`. The test functions are the ramps `x ↦ min 1 (max 0 (2ⁿ⁺¹ x - 1))`, which increase
  with `n`; at `x = 2⁻⁽ᵐ⁺¹⁾` the `m`-th ramp vanishes and every later one equals `1`.

Any topological group isomorphic to one of these spaces (through an additive homeomorphism, or
more generally an additive embedding onto a subgroup containing the test functions and their
rational multiples) is not reflexively representable.

## Main results

* `not_isReflexivelyRep_of_cZero`: groups embedded in `C(OnePoint ℕ, ℝ)` with image containing
  `c₀`.
* `cZeroSubmodule`: `c₀` as a closed subspace of `C(OnePoint ℕ, ℝ)`, a real Banach space.
* `not_isReflexivelyRep_multiplicative_cZero`: the additive group of `c₀` is not reflexively
  representable.
* `not_isReflexivelyRep_of_continuousMap_unitInterval`: groups isomorphic to `C([0, 1])`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function Set
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.ReflexiveRepresentability

/-! ### `c₀` -/

/-- The indicator of the initial segment `{0, …, n - 1}` of `ℕ`, as a continuous function on the
one-point compactification vanishing at infinity. -/
def cZeroIndicator (n : ℕ) : C(OnePoint ℕ, ℝ) :=
  OnePoint.continuousMapMkNat (fun i => if i < n then 1 else 0) 0
    (tendsto_const_nhds.congr' ((eventually_ge_atTop n).mono fun i hi => by
      simp [not_lt.2 hi]))

@[simp] theorem cZeroIndicator_some (n i : ℕ) :
    cZeroIndicator n (i : OnePoint ℕ) = if i < n then 1 else 0 := rfl

@[simp] theorem cZeroIndicator_infty (n : ℕ) : cZeroIndicator n OnePoint.infty = 0 := rfl

/-- A topological group that embeds additively into `C(OnePoint ℕ, ℝ)`, with image containing
every function vanishing at infinity, is not reflexively representable. -/
theorem not_isReflexivelyRep_of_cZero {G : Type} [Group G] [TopologicalSpace G]
    (ι : G → C(OnePoint ℕ, ℝ)) (hι : IsEmbedding ι) (hmul : ∀ x y, ι (x * y) = ι x + ι y)
    (hrange : ∀ f : C(OnePoint ℕ, ℝ), f OnePoint.infty = 0 → ∃ γ, ι γ = f) :
    ¬ IsReflexivelyRep G := by
  refine not_isReflexivelyRep_of_continuousMap ι hι hmul cZeroIndicator ?_ ?_ ?_ ?_ ?_
  · intro n x
    induction x using OnePoint.rec <;> simp; split_ifs <;> norm_num
  · intro n x
    induction x using OnePoint.rec <;> simp; split_ifs <;> norm_num
  · intro x m n hmn
    induction x using OnePoint.rec with
    | infty => simp
    | coe i =>
      simp only [cZeroIndicator_some]
      split_ifs with h1 h2 <;> norm_num
      omega
  · intro m l hml
    exact ⟨(m : OnePoint ℕ), by simp, by simp [hml]⟩
  · intro k n
    exact hrange _ (by simp)

/-- The space `c₀` of continuous real functions on `OnePoint ℕ` vanishing at infinity, as a
subspace of `C(OnePoint ℕ, ℝ)`. -/
def cZeroSubmodule : Submodule ℝ C(OnePoint ℕ, ℝ) where
  carrier := {f | f OnePoint.infty = 0}
  add_mem' {f g} hf hg := by simp_all
  zero_mem' := rfl
  smul_mem' c f hf := by simp_all

theorem isClosed_cZeroSubmodule : IsClosed (cZeroSubmodule : Set C(OnePoint ℕ, ℝ)) :=
  isClosed_eq (continuous_eval_const _) continuous_const

instance : CompleteSpace cZeroSubmodule := isClosed_cZeroSubmodule.completeSpace_coe

/-- The additive group of the Banach space `c₀` is not reflexively representable (Ferri and
Galindo). -/
theorem not_isReflexivelyRep_multiplicative_cZero :
    ¬ IsReflexivelyRep (Multiplicative cZeroSubmodule) := by
  refine not_isReflexivelyRep_of_cZero (fun g => (Multiplicative.toAdd g).val)
    (IsEmbedding.subtypeVal.comp (Homeomorph.ofAdd.symm.isEmbedding)) (fun x y => rfl)
    fun f hf => ⟨Multiplicative.ofAdd ⟨f, hf⟩, rfl⟩

/-! ### `C([0, 1])` -/

/-- The ramp `x ↦ min 1 (max 0 (2ⁿ⁺¹ x - 1))` on `[0, 1]`. -/
noncomputable def unitIntervalRamp (n : ℕ) : C(Icc (0 : ℝ) 1, ℝ) :=
  ⟨fun x => min 1 (max 0 (2 ^ (n + 1) * (x : ℝ) - 1)), by fun_prop⟩

@[simp] theorem unitIntervalRamp_apply (n : ℕ) (x : Icc (0 : ℝ) 1) :
    unitIntervalRamp n x = min 1 (max 0 (2 ^ (n + 1) * (x : ℝ) - 1)) := rfl

/-- A topological group isomorphic to `C([0, 1])` by an additive homeomorphism (more generally,
an additive embedding onto) is not reflexively representable. -/
theorem not_isReflexivelyRep_of_continuousMap_unitInterval {G : Type} [Group G]
    [TopologicalSpace G] (ι : G → C(Icc (0 : ℝ) 1, ℝ)) (hι : IsEmbedding ι)
    (hmul : ∀ x y, ι (x * y) = ι x + ι y) (hsurj : Surjective ι) :
    ¬ IsReflexivelyRep G := by
  refine not_isReflexivelyRep_of_continuousMap ι hι hmul unitIntervalRamp ?_ ?_ ?_ ?_ ?_
  · intro n x; simp
  · intro n x; simp
  · intro x m n hmn
    have hx : (0 : ℝ) ≤ x := x.property.1
    have hpow : (2 : ℝ) ^ (m + 1) ≤ 2 ^ (n + 1) :=
      pow_le_pow_right₀ (by norm_num) (by omega)
    simp only [unitIntervalRamp_apply]
    gcongr
  · intro m l hml
    have hpos : (0 : ℝ) < 2 ^ (m + 1) := by positivity
    have hle : (2 : ℝ) ^ (m + 1) ≥ 1 := one_le_pow₀ (by norm_num)
    refine ⟨⟨(2 ^ (m + 1))⁻¹, by positivity, inv_le_one_of_one_le₀ hle⟩, ?_, ?_⟩
    · simp [hpos.ne']
    · have h2 : (2 : ℝ) ^ (l + 1) * (2 ^ (m + 1))⁻¹ = 2 ^ (l - m) := by
        rw [show l + 1 = (l - m) + (m + 1) by omega, pow_add, mul_assoc,
          mul_inv_cancel₀ hpos.ne', mul_one]
      have h3 : (2 : ℝ) ≤ 2 ^ (l - m) := by
        calc (2 : ℝ) = 2 ^ 1 := (pow_one 2).symm
          _ ≤ 2 ^ (l - m) := pow_le_pow_right₀ (by norm_num) (by omega)
      simp only [unitIntervalRamp_apply, h2]
      rw [max_eq_right (by linarith), min_eq_left (by linarith)]
  · intro k n
    exact hsurj _

end TopologyByExample.ReflexiveRepresentability
