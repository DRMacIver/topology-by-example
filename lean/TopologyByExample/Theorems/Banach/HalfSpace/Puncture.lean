/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.Triangular
public import TopologyByExample.Theorems.Banach.Sequence.C0Map
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Deleting a point from the space of null sequences

The triangular homeomorphism of real sequences restricts to a
homeomorphism from punctured c₀ onto c₀. Once a single nonzero
coordinate is detected, the map fixes every sufficiently late
coordinate throughout a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped ZeroAtInfty

namespace TopologyByExample.Banach.Puncture

open BanachCK

variable {X : Type*} [TopologicalSpace X]

/-- At a nonzero input the offsets vanish past some uniform local cutoff. -/
theorem eventually_offset_zero {f : X → ℕ → ℝ} (hf : ∀ i, Continuous (fun x ↦ f x i))
    {x : X} (hx : f x ≠ 0) :
    ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, offset n (mass (f y) n) = 0 := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hx
  have h : 0 < mass (f x) (i + 1) := by
    rw [mass]
    exact add_pos_of_nonneg_of_pos (mass_nonneg _ _) (abs_pos.mpr hi)
  let d := mass (f x) (i + 1) / 2
  have hd : 0 < d := half_pos h
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / d)
  refine ⟨max (i + 1) N, ?_⟩
  filter_upwards [((continuous_mass hf (i + 1)).tendsto x).eventually_const_lt
    (half_lt_self h)] with y hy n hn
  have h1 : 1 ≤ (n : ℝ) * mass (f y) n :=
    ((div_lt_iff₀ hd).mp hN).le.trans (mul_le_mul
      (Nat.cast_le.mpr (le_of_max_le_right hn)) (hy.le.trans
        (monotone_mass _ (le_of_max_le_left hn))) hd.le (by positivity))
  rw [offset, max_eq_right (sub_nonpos.mpr h1), zero_div]

/-- Lift a continuous change of individual coordinates to c₀ when it leaves
all late coordinates unchanged locally. -/
theorem exists_continuous_of_tail {f : X → C₀(ℕ, ℝ)} (hf : Continuous f)
    {g : X → ℕ → ℝ} (hg : ∀ i, Continuous (fun x ↦ g x i))
    (ht : ∀ x, ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, g y n = f y n) :
    ∃ G : X → C₀(ℕ, ℝ), Continuous G ∧ ∀ x i, G x i = g x i := by
  have he (x : X) : Tendsto (g x) cofinite (𝓝 0) := by
    obtain ⟨N, hN⟩ := ht x
    apply (C0.tendsto_cofinite (f x)).congr'
    rw [Nat.cofinite_eq_atTop]
    exact eventually_atTop.mpr ⟨N, fun n hn ↦ (hN.self_of_nhds n hn).symm⟩
  refine ⟨fun x ↦ C0.ofCofinite (g x) (he x), continuous_iff_continuousAt.mpr fun x ↦ ?_,
    fun _ _ ↦ rfl⟩
  refine tendsto_c0_iff.mpr ⟨fun i ↦ (hg i).tendsto x, ?_⟩
  have hs := (tendsto_c0_iff.mp (hf.tendsto x)).2
  obtain ⟨N, hN⟩ := ht x
  apply hs.congr'
  exact eventually_prod_iff.mpr ⟨_, hN, fun n ↦ N ≤ n,
    by rw [Nat.cofinite_eq_atTop]; exact eventually_ge_atTop _,
    fun {_} hy {n} hn ↦ (hy n hn).symm⟩

private theorem continuous_apply (i : ℕ) : Continuous (fun x : C₀(ℕ, ℝ) ↦ x i) :=
  continuous_iff_continuousAt.mpr fun x ↦ (tendsto_c0_iff.mp (continuous_id.tendsto x)).1 i

/-- The inverse of a null sequence cannot be zero. -/
theorem backward_ne_zero (y : C₀(ℕ, ℝ)) : backward y ≠ 0 := by
  intro h
  have he : ∀ n, y n = 1 / 2 := by
    intro n
    exact (congrFun (forward_backward y).symm n).trans (by rw [h, forward_zero])
  have ht := C0.tendsto_cofinite y
  have hc : Tendsto (fun _ : ℕ ↦ (1 / 2 : ℝ)) cofinite (𝓝 0) :=
    ht.congr fun n ↦ he n
  exact (by norm_num : (1 / 2 : ℝ) ≠ 0) (tendsto_nhds_unique tendsto_const_nhds hc)

/-- The coordinate formulas define a homeomorphism of punctured c₀ onto c₀. -/
theorem exists_homeomorph :
    ∃ e : {x : C₀(ℕ, ℝ) // x ≠ 0} ≃ₜ C₀(ℕ, ℝ), ∀ x n, e x n = forward x.val n := by
  let P := {x : C₀(ℕ, ℝ) // x ≠ 0}
  have hf (i : ℕ) : Continuous (fun x : P ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  have ht (x : P) : ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, forward y.val n = y.val n := by
    have hx : (x.val : ℕ → ℝ) ≠ 0 :=
      fun h ↦ x.property (ZeroAtInftyContinuousMap.ext (congrFun h))
    obtain ⟨N, hN⟩ := eventually_offset_zero (f := fun y : P ↦ y.val) hf hx
    refine ⟨N, hN.mono fun y hy n hn ↦ ?_⟩
    rw [forward, hy n hn, shift_zero]
  obtain ⟨F, hF, hF'⟩ := exists_continuous_of_tail (f := fun x : P ↦ x.val)
    continuous_subtypeVal (g := fun x ↦ forward x.val) (continuous_forward hf) ht
  have hg (i : ℕ) : Continuous (fun y : C₀(ℕ, ℝ) ↦ backward y i) :=
    continuous_backward continuous_apply i
  have hu (x : C₀(ℕ, ℝ)) : ∃ N : ℕ, ∀ᶠ y : C₀(ℕ, ℝ) in 𝓝 x,
      ∀ n ≥ N, backward y n = y n := by
    obtain ⟨N, hN⟩ := eventually_offset_zero (f := fun y : C₀(ℕ, ℝ) ↦ backward y)
      hg (backward_ne_zero x)
    refine ⟨N, hN.mono fun y hy n hn ↦ ?_⟩
    rw [backward_apply, hy n hn, unshift_zero]
  obtain ⟨G, hG, hG'⟩ := exists_continuous_of_tail continuous_id
    (g := fun y : C₀(ℕ, ℝ) ↦ backward y) hg hu
  have hn (y : C₀(ℕ, ℝ)) : G y ≠ 0 := fun h ↦ backward_ne_zero y (funext fun i ↦
    (hG' y i).symm.trans (DFunLike.congr_fun h i))
  let e : P ≃ₜ C₀(ℕ, ℝ) :=
    { toFun := F
      invFun y := ⟨G y, hn y⟩
      left_inv x := Subtype.ext (ZeroAtInftyContinuousMap.ext fun i ↦ by
        change G (F x) i = x.val i
        rw [hG', show (F x : ℕ → ℝ) = forward x.val from funext (hF' x), backward_forward])
      right_inv y := ZeroAtInftyContinuousMap.ext fun i ↦ by
        rw [hF']
        change forward (G y) i = y i
        rw [show (G y : ℕ → ℝ) = backward y from funext (hG' y), forward_backward]
      continuous_toFun := hF
      continuous_invFun := hG.subtype_mk hn }
  exact ⟨e, hF'⟩

end TopologyByExample.Banach.Puncture
