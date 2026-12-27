/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Weakly continuously Urysohn and continuously Urysohn spaces

Two forms of continuous separation on the deleted square. Joint
continuity allows pointwise evaluation at a variable point, while
the stronger condition controls the entire function uniformly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.UrysohnSeparators

open Set Filter Topology

/-- Ordered pairs of distinct points. -/
abbrev Pairs (X : Type*) := {p : X × X // p.1 ≠ p.2}

/-- A jointly continuous separator, normalized at its two arguments. -/
def Weak (X : Type*) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∃ f : Pairs X × X → ℝ, Continuous f ∧
    ∀ p : Pairs X, f (p, p.val.1) = 0 ∧ f (p, p.val.2) = 1

/-- Uniform continuity in the function-space sense at each ordered pair. -/
def Strong (X : Type*) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∃ f : Pairs X → C(X, ℝ),
    (∀ p, ∃ M : ℝ, ∀ x, |f p x| ≤ M) ∧
    (∀ p, f p p.val.1 ≠ f p p.val.2) ∧
    ∀ p ε, 0 < ε → ∃ U : Set (Pairs X), IsOpen U ∧ p ∈ U ∧
      ∀ q ∈ U, ∀ x, |f q x - f p x| < ε

variable {X : Type*} [TopologicalSpace X]

theorem weak_of_zero (hz : ∃ f : C(X × X, ℝ), diagonal X = {z | f z = 0}) :
    Weak X := by
  obtain ⟨f, hf⟩ := hz
  have hd (x y : X) : |f (x, y)| = 0 ↔ x = y :=
    abs_eq_zero.trans ((Set.ext_iff.mp hf (x, y)).symm)
  have ht : T2Space X := t2_iff_isClosed_diagonal.mpr
    (hf.symm ▸ (isClosed_eq f.continuous (continuous_const (y := (0 : ℝ)))))
  let l := fun q : Pairs X × X ↦ |f (q.1.val.1, q.2)|
  let r := fun q : Pairs X × X ↦ |f (q.1.val.2, q.2)|
  have hl : Continuous l :=
    (f.continuous.comp ((continuous_fst.comp
      (continuous_subtypeVal.comp continuous_fst)).prodMk continuous_snd)).abs
  have hr : Continuous r :=
    (f.continuous.comp ((continuous_snd.comp
      (continuous_subtypeVal.comp continuous_fst)).prodMk continuous_snd)).abs
  have hp (q) : l q + r q ≠ 0 := by
    intro h
    have hm := (add_eq_zero_iff_of_nonneg (abs_nonneg _) (abs_nonneg _)).mp h
    exact q.1.property (((hd _ _).mp hm.1).trans ((hd _ _).mp hm.2).symm)
  refine ⟨ht, fun q ↦ l q / (l q + r q), hl.div (hl.add hr) hp, fun p ↦ ⟨?_, ?_⟩⟩
  · have h : l (p, p.val.1) = 0 := (hd _ _).mpr rfl
    simp only [h, zero_div]
  have h : r (p, p.val.2) = 0 := (hd _ _).mpr rfl
  simp only [h, add_zero]
  exact div_self fun he ↦ p.property ((hd _ _).mp he)

end TopologyByExample.UrysohnSeparators
