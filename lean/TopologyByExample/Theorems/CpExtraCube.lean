/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.CpInterpolation
import TopologyByExample.Theorems.PathToArc
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Hilbert cubes in spaces of continuous maps

A triangular family of interpolants gives a continuous injection of the
Hilbert cube into the pointwise function space of any infinite Tychonoff
domain, provided the target contains an arc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompletelyRegularSpace X] [T1Space X] [Infinite X] [T2Space Y]

omit [Infinite X] in
private theorem triangular_interpolants (x : ℕ ↪ X) :
    ∃ u : ℕ → C(X, I), (∀ i, u i (x i) = 1) ∧ ∀ i n, i < n → u n (x i) = 0 := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  have h (n : ℕ) : ∃ u : C(X, I), u (x n) = 1 ∧ ∀ i < n, u (x i) = 0 := by
    have ho := ((finite_Iio n).image x).isClosed.isOpen_compl
    have hs : {x n} ⊆ (x '' Iio n)ᶜ := by
      rintro _ rfl ⟨i, hi, he⟩
      exact (ne_of_lt hi) (x.injective he)
    obtain ⟨g, hg, hz⟩ := exists_interpolant_on (finite_singleton (x n)) (fun _ ↦ (1 : I))
      0 ho hs
    exact ⟨g.toContinuousMap, hg _ rfl, fun i hi ↦ hz _ (not_not.mpr ⟨i, hi, rfl⟩)⟩
  choose u hu hv using h
  exact ⟨u, hu, fun i n hi ↦ hv n i hi⟩

/-- A jointly continuous family of distinct interval-valued functions indexed by the
Hilbert cube. -/
theorem hilbertCubeFamily :
    ∃ g : (ℕ → I) × X → I, Continuous g ∧ Function.Injective (Function.curry g) := by
  let x := Infinite.natEmbedding X
  obtain ⟨u, hu, hv⟩ := triangular_interpolants x
  let a (n : ℕ) := (1 : ℝ) / 2 / 2 ^ n
  have ha : HasSum a 1 := hasSum_geometric_two' _
  let f (n : ℕ) (p : (ℕ → I) × X) := a n * (p.1 n : ℝ) * (u n p.2 : ℝ)
  have hn (n p) : 0 ≤ f n p :=
    mul_nonneg (mul_nonneg (by unfold a; positivity) (p.1 n).property.1) (u n p.2).property.1
  have hb (n p) : ‖f n p‖ ≤ a n := by
    rw [Real.norm_eq_abs, abs_of_nonneg (hn n p)]
    exact (mul_le_of_le_one_right (mul_nonneg (by unfold a; positivity) (p.1 n).property.1)
      (u n p.2).property.2).trans (mul_le_of_le_one_right (by unfold a; positivity)
        (p.1 n).property.2)
  have hc (n) : Continuous (f n) :=
    (continuous_const.mul (continuous_subtypeVal.comp
      ((continuous_apply n).comp continuous_fst))).mul
        (continuous_subtypeVal.comp ((u n).continuous.comp continuous_snd))
  have hs (p) : Summable fun n ↦ f n p :=
    Summable.of_norm_bounded ha.summable fun n ↦ hb n p
  have hm (p) : (∑' n, f n p) ∈ I := by
    refine ⟨tsum_nonneg fun n ↦ hn n p, ?_⟩
    rw [← ha.tsum_eq]
    exact (hs p).tsum_le_tsum (fun n ↦ (le_abs_self _).trans
      (by rw [← Real.norm_eq_abs]; exact hb n p)) ha.summable
  let g (p) : I := ⟨_, hm p⟩
  refine ⟨g, (continuous_tsum hc ha.summable hb).subtype_mk hm, ?_⟩
  intro t s h
  funext i
  induction i using Nat.strong_induction_on with
  | ind i ih =>
    have he : (∑' n, (f n (t, x i) - f n (s, x i))) = 0 := by
      rw [(hs _).tsum_sub (hs _)]
      exact sub_eq_zero.mpr (congrArg Subtype.val (congrFun h (x i)))
    rw [tsum_eq_single i] at he
    · simp only [f, hu, show ((1 : I) : ℝ) = 1 from rfl, mul_one, sub_eq_zero] at he
      exact Subtype.ext (mul_left_cancel₀ (show a i ≠ 0 by unfold a; positivity) he)
    · intro n hn
      rcases lt_or_gt_of_ne hn with hlt | hgt
      · simp only [f, ih n hlt, sub_self]
      · simp only [f, hv i n hgt, show ((0 : I) : ℝ) = 0 from rfl, mul_zero, sub_self]

/-- Postcompose the cube family with a continuous injection from the interval. -/
theorem closedHilbertCube_of_injective {q : I → Y} (hc : Continuous q)
    (hi : Function.Injective q) :
    ∃ f : (ℕ → I) → PointwiseFunctionSpace X Y, IsClosedEmbedding f := by
  obtain ⟨g, hg, hinj⟩ := hilbertCubeFamily (X := X)
  let f (t : ℕ → I) : PointwiseFunctionSpace X Y :=
    ⟨⟨fun z ↦ q (g (t, z)), (hc.comp hg).comp (continuous_const.prodMk continuous_id)⟩⟩
  have hf : Continuous f := continuous_induced_rng.mpr
    (continuous_pi fun z ↦ (hc.comp hg).comp (continuous_id.prodMk continuous_const))
  have : T2Space (PointwiseFunctionSpace X Y) := t2Space inferInstance
  refine ⟨f, hf.isClosedEmbedding fun t s e ↦ hinj ?_⟩
  exact funext fun z ↦ hi (congrArg (fun h : PointwiseFunctionSpace X Y ↦ h.toFun z) e)

/-- A nonconstant path in a Hausdorff target suffices for a closed Hilbert cube
in the function space. -/
theorem closedHilbertCube (hp : ¬ TotallyPathDisconnectedSpace Y) :
    ∃ f : (ℕ → I) → PointwiseFunctionSpace X Y, IsClosedEmbedding f := by
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hp
  obtain ⟨q, hq, -⟩ := PathLoopErasure.path_contains_injective p hab
  exact closedHilbertCube_of_injective q.continuous hq

/-- The real pointwise function space on an infinite Tychonoff domain
contains a closed copy of the Hilbert cube. -/
theorem closedHilbertCube_real :
    ∃ f : (ℕ → I) → PointwiseFunctionSpace X ℝ, IsClosedEmbedding f :=
  closedHilbertCube_of_injective continuous_subtypeVal Subtype.val_injective

end TopologyByExample.PointwiseFunctionSpace
