/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Topology.UnitInterval
import Mathlib.Order.Interval.Set.IsoIoo
import TopologyByExample.Spaces.Krzempek.Parameter
import Mathlib.Tactic.Linarith

/-!
# Prescribing the corners in a cube embedding

Using one extra coordinate, an embedding in Euclidean space can be
rescaled into a cube with two prescribed points at opposite corners.
At level `t`, rescale the other coordinates to an interval centred at
`t` with radius `t (1 - t)`. This collapses precisely the end levels,
both of which are singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open unitInterval

private def compress (t : I) (x : ℝ) : I :=
  ⟨t.val + t.val * (1 - t.val) * (orderIsoIooNegOneOne ℝ x).val, by
    have ht := mul_nonneg t.property.1 (sub_nonneg.mpr t.property.2)
    obtain ⟨hl, hr⟩ := (orderIsoIooNegOneOne ℝ x).property
    constructor
    · nlinarith [mul_le_mul_of_nonneg_left hl.le ht, sq_nonneg t.val]
    · nlinarith [mul_le_mul_of_nonneg_left hr.le ht, sq_nonneg (1 - t.val)]⟩

private theorem compress_continuous {X : Type*} [TopologicalSpace X] {t : X → I}
    {f : X → ℝ} (ht : Continuous t) (hf : Continuous f) :
    Continuous (fun x ↦ compress (t x) (f x)) :=
  (ht.subtypeVal.add ((ht.subtypeVal.mul (continuous_const.sub ht.subtypeVal)).mul
    (((orderIsoIooNegOneOne ℝ).continuous.comp hf).subtypeVal))).subtype_mk _

private theorem compress_injective {t : I} (h₀ : t ≠ 0) (h₁ : t ≠ 1) : Injective (compress t) := by
  intro x y h
  have hh := congrArg Subtype.val h
  have ht := mul_ne_zero (coe_ne_zero.mpr h₀) (sub_ne_zero.mpr (coe_ne_one.mpr h₁).symm)
  exact (orderIsoIooNegOneOne ℝ).injective
    (Subtype.ext (mul_left_cancel₀ ht (add_left_cancel hh)))

/-- A cube embedding with two marked points at opposite corners. -/
theorem corners {X : Type*} [MetricSpace X] {n : ℕ} {F : X → Fin n → ℝ}
    (hF : Continuous F) (hi : Injective F) {a b : X} (hab : a ≠ b) :
    ∃ G : X → Fin (n + 1) → I, Continuous G ∧ Injective G ∧ (∀ i, G a i = 0) ∧ ∀ i, G b i = 1 := by
  obtain ⟨p, hp, hq⟩ := Krzempek.exists_parameter hab
  let G (x : X) : Fin (n + 1) → I :=
    Fin.cons (α := fun _ ↦ I) (p x) (fun i ↦ compress (p x) (F x i))
  refine ⟨G, ?_, ?_, ?_, ?_⟩
  · exact p.continuous.finCons (A := fun _ ↦ I) (continuous_pi fun i ↦
      compress_continuous p.continuous ((continuous_apply i).comp hF))
  · intro x y he
    have ht : p x = p y := by simpa only [G, Fin.cons_zero] using congrFun he 0
    by_cases h₀ : p x = 0
    · exact ((hp x).mp h₀).trans ((hp y).mp (ht.symm.trans h₀)).symm
    by_cases h₁ : p x = 1
    · exact ((hq x).mp h₁).trans ((hq y).mp (ht.symm.trans h₁)).symm
    apply hi
    funext i
    apply compress_injective h₀ h₁
    simpa only [G, Fin.cons_succ, ht] using congrFun he i.succ
  · intro i
    cases i using Fin.cases with
    | zero => simpa [G] using (hp a).mpr rfl
    | succ i =>
      rw [show G a _ = _ from Fin.cons_succ _ _ _, (hp a).mpr rfl]
      exact Subtype.ext (by simp [compress])
  · intro i
    cases i using Fin.cases with
    | zero => simpa [G] using (hq b).mpr rfl
    | succ i =>
      rw [show G b _ = _ from Fin.cons_succ _ _ _, (hq b).mpr rfl]
      exact Subtype.ext (by simp [compress])

end TopologyByExample.BellamyPower
