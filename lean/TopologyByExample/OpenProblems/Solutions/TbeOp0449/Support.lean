/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Linear
public import Mathlib.Analysis.Normed.Operator.BanachSteinhaus
public import Mathlib.Topology.ContinuousMap.Bounded.Normed

/-!
# Finite support for rows of continuous linear maps on pointwise function spaces

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

open TbeOp3216 BoundedContinuousFunction TopologyByExample.CpLinear

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T35Space X]

private theorem basisFor (s : Finset X) [DecidableEq X] :
    ∃ g : X → C(X, ℝ), ∀ i, ∀ j ∈ s, g i j = if j = i then 1 else 0 := by
  have aux (i : X) := CompletelyRegularSpace.completely_regular i
    (↑(s.erase i) : Set X) (s.erase i).finite_toSet.isClosed (by simp)
  choose u hu hu0 hu1 using aux
  refine ⟨fun i => ⟨fun x => 1 - (u i x : ℝ), continuous_const.sub (hu i).subtypeVal⟩,
    fun i j hj => ?_⟩
  change 1 - (u i j : ℝ) = _
  by_cases h : j = i
  · simp [h, hu0]
  · have hh : u i j = 1 := hu1 i (show j ∈ (↑(s.erase i) : Set X) by simp [h, hj])
    simp [hh, h]

omit [T35Space X] in
private theorem interpolate (s : Finset X) [DecidableEq X] (g : X → C(X, ℝ))
    (hg : ∀ i, ∀ j ∈ s, g i j = if j = i then 1 else 0) (r : X → ℝ) (j : X)
    (hj : j ∈ s) : (∑ i ∈ s, r i • g i : C(X, ℝ)) j = r j := by
  rw [ContinuousMap.sum_apply, Finset.sum_eq_single_of_mem j hj]
  · simp [hg j j hj]
  · intro i _ hij
    simp [hg i j hj, Ne.symm hij]

/-- A row of a continuous linear map in the pointwise topology depends on finitely many
coordinates. Scaling converts a local bound to exact equality. -/
theorem has_rows (T : CpSpace X → CpSpace Y) (ht : Continuous T) (hl : IsLinearCp T) :
    ∃ a : Y → X →₀ ℝ, ∀ (f : CpSpace X) (y : Y),
      (T f).val y = ∑ x ∈ (a y).support, a y x * f.val x := by
  classical
  suffices ∀ y, ∃ b : X →₀ ℝ, ∀ f : CpSpace X,
      (T f).val y = ∑ x ∈ b.support, b x * f.val x by
    choose a ha using this
    exact ⟨a, fun f y => ha y f⟩
  intro y
  obtain ⟨s, δ, hδ, hs⟩ := hl.isPointwiseUniformContinuous ht {y} 1 zero_lt_one
  have eq (f g : CpSpace X) (hfg : ∀ j ∈ s, f.val j = g.val j) :
      (T f).val y = (T g).val y := by
    by_contra h
    let c := ((T f).val y - (T g).val y)⁻¹
    have hb := hs (linSmul c f) (linSmul c g)
      (fun j hj => by simpa [linSmul, hfg j hj] using hδ) y (by simp)
    rw [hl.2 c f, hl.2 c g, ← mul_sub, inv_mul_cancel₀ (sub_ne_zero.mpr h), abs_one] at hb
    exact lt_irrefl _ hb
  let L : C(X, ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun f => (T ⟨f, f.continuous⟩).val y
      map_add' := fun f g => hl.1 ⟨f, f.continuous⟩ ⟨g, g.continuous⟩ y
      map_smul' := fun c f => hl.2 c ⟨f, f.continuous⟩ y }
  obtain ⟨g, hg⟩ := basisFor s
  let b := Finsupp.onFinset s (fun x => if x ∈ s then L (g x) else 0)
    (fun i hi => by by_contra h; simp [h] at hi)
  refine ⟨b, fun f => ?_⟩
  let v : C(X, ℝ) := ∑ i ∈ s, f.val i • g i
  calc
    _ = L v := eq f ⟨v, v.continuous⟩ fun j hj => (interpolate s g hg f.val j hj).symm
    _ = ∑ x ∈ s, b x * f.val x := by
      rw [show v = ∑ i ∈ s, f.val i • g i from rfl, map_sum]
      exact Finset.sum_congr rfl fun i hi => by simp [b, hi, mul_comm]
    _ = _ := (b.sum_of_support_subset Finsupp.support_onFinset_subset
      (fun x c => c * f.val x) (by simp)).symm

private theorem signTest (b : X →₀ ℝ) : ∃ v : X →ᵇ ℝ, ‖v‖ ≤ 1 ∧
    ∀ x ∈ b.support, b x * v x = |b x| := by
  classical
  obtain ⟨g, hg⟩ := basisFor b.support
  let r (x : X) : ℝ := if 0 ≤ b x then 1 else -1
  let v : C(X, ℝ) := ∑ i ∈ b.support, r i • g i
  let w : C(X, ℝ) := ⟨fun x => max (-1) (min 1 (v x)),
    continuous_const.max (continuous_const.min v.continuous)⟩
  have h (x : X) : |w x| ≤ 1 :=
    abs_le.mpr ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩
  let u := mkOfBound w 2 (fun x y => by
    rw [Real.dist_eq]
    exact (abs_sub _ _).trans (by linarith [h x, h y]))
  refine ⟨u, (BoundedContinuousFunction.norm_le zero_le_one).mpr (fun x => ?_), fun x hx => ?_⟩
  · rw [Real.norm_eq_abs]
    exact h x
  · change b x * max (-1) (min 1 (v x)) = _
    have hv : v x = r x := interpolate _ _ hg _ x hx
    by_cases hp : 0 ≤ b x
    · norm_num [hv, r, hp, abs_of_nonneg hp]
    · norm_num [hv, r, hp, abs_of_neg (lt_of_not_ge hp)]

/-- On a functionally bounded family of points, the row norms are uniformly bounded.
Apply uniform boundedness to the Banach space of bounded continuous functions, then
test each row against a continuous function interpolating its signs. -/
theorem rows_bound (T : CpSpace X → CpSpace Y) (a : Y → X →₀ ℝ)
    (ha : ∀ (f : CpSpace X) y, (T f).val y = ∑ x ∈ (a y).support, a y x * f.val x)
    {ι : Type} (u : ι → Y) (hu : ∀ f : CpSpace Y, ∃ C : ℝ, ∀ i, |f.val (u i)| ≤ C) :
    ∃ C : ℝ, ∀ i, ∑ x ∈ (a (u i)).support, |a (u i) x| ≤ C := by
  let G : ι → (X →ᵇ ℝ) →L[ℝ] ℝ := fun i =>
    ∑ x ∈ (a (u i)).support, a (u i) x • BoundedContinuousFunction.evalCLM ℝ x
  have hG (i : ι) (v : X →ᵇ ℝ) :
      G i v = ∑ x ∈ (a (u i)).support, a (u i) x * v x := by
    unfold G
    rw [sum_apply]
    rfl
  have hb (v : X →ᵇ ℝ) : ∃ C : ℝ, ∀ i, ‖G i v‖ ≤ C := by
    obtain ⟨C, hC⟩ := hu (T ⟨v, v.continuous⟩)
    refine ⟨C, fun i => ?_⟩
    have h := hC i
    rw [ha ⟨v, v.continuous⟩ (u i)] at h
    rw [Real.norm_eq_abs, hG]
    exact h
  obtain ⟨C, hC⟩ := banach_steinhaus (g := G) hb
  refine ⟨C, fun i => ?_⟩
  obtain ⟨v, hv, he⟩ := signTest (a (u i))
  calc
    _ = G i v := by rw [hG]; exact Finset.sum_congr rfl fun x hx => (he x hx).symm
    _ ≤ ‖G i v‖ := le_abs_self _
    _ ≤ ‖G i‖ * ‖v‖ := (G i).le_opNorm _
    _ ≤ ‖G i‖ := mul_le_of_le_one_right (norm_nonneg _) hv
    _ ≤ C := hC i

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
