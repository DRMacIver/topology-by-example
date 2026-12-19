/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTransfers
public import Mathlib.Topology.Compactness.SigmaCompact
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.PathToArc
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.SpecialFunctions.Sigmoid
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.ContinuousMap.Bounded.Normed

/-!
# σ-compactness in the topology of pointwise convergence

A countable compact cover pulls back to a closed cover of the Banach space
of bounded continuous real functions. A member with interior allows all small
pointwise perturbations of one function, by density and compactness.
Perturbing a single value forces the corresponding point to be isolated.
A second argument on a discrete domain separates the cases of compact
and noncompact targets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval BoundedContinuousFunction

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem exists_uniform_ball [T2Space Y] [SigmaCompactSpace (PointwiseFunctionSpace X Y)]
    {p : ℝ → Y} (hp : Continuous p) :
    ∃ (K : Set (X → Y)) (f : X →ᵇ ℝ) (r : ℝ), IsClosed K ∧
      (∀ g ∈ K, Continuous g) ∧ 0 < r ∧
        ∀ u ∈ Metric.closedBall f r, (fun x ↦ p (u x)) ∈ K := by
  let K (n : ℕ) := toFun '' compactCovering (PointwiseFunctionSpace X Y) n
  have hk (n : ℕ) : IsClosed (K n) :=
    ((isCompact_compactCovering _ n).image isEmbedding_toFun.continuous).isClosed
  let q (f : X →ᵇ ℝ) := fun x ↦ p (f x)
  have hq : Continuous q := continuous_pi fun x ↦ hp.comp (continuous_eval_const x)
  have hc : (⋃ n, q ⁻¹' K n) = univ := by
    refine iUnion_eq_univ_iff.mpr fun f ↦ ?_
    let g : PointwiseFunctionSpace X Y := ⟨⟨q f, hp.comp f.continuous⟩⟩
    obtain ⟨n, hn⟩ := exists_mem_compactCovering g
    exact ⟨n, g, hn, rfl⟩
  obtain ⟨n, f, hf⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ (hk n).preimage hq) hc
  obtain ⟨r, hr, h⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (mem_interior_iff_mem_nhds.mp hf)
  refine ⟨K n, f, r, hk n, ?_, hr, fun _ hu ↦ h hu⟩
  rintro _ ⟨g, _, rfl⟩
  exact g.toContinuousMap.continuous

private theorem continuous_perturbations [CompletelyRegularSpace X] [T1Space X] [T2Space Y]
    [SigmaCompactSpace (PointwiseFunctionSpace X Y)] {p : ℝ → Y} (hp : Continuous p) :
    ∃ (f : X →ᵇ ℝ) (r : ℝ), 0 < r ∧
      ∀ g : X → I, Continuous fun x ↦ p (f x + r * (g x : ℝ)) := by
  obtain ⟨K, f, r, hk, hc, hr, h⟩ := exists_uniform_ball (X := X) hp
  let q (g : X → I) (x : X) := p (f x + r * (g x : ℝ))
  have hq : Continuous q := continuous_pi fun x ↦ hp.comp (continuous_const.add
    (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply x))))
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  refine ⟨f, r, hr, fun g ↦ hc (q g) (closure_minimal ?_ (hk.preimage hq) (denseRange_toFun g))⟩
  rintro _ ⟨u, rfl⟩
  have hb (x : X) : ‖r * (u.toFun x : ℝ)‖ ≤ r := by
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg hr.le (u.toFun x).property.1)]
    exact mul_le_of_le_one_right hr.le (u.toFun x).property.2
  let b : X →ᵇ ℝ := BoundedContinuousFunction.ofNormedAddCommGroup _
    (continuous_const.mul (continuous_subtypeVal.comp u.toContinuousMap.continuous)) r hb
  apply h (f + b)
  rw [Metric.mem_closedBall, dist_eq_norm, add_sub_cancel_left]
  exact (BoundedContinuousFunction.norm_le hr.le).mpr hb

/-- If a Hausdorff target admits a continuous injection from the real line,
σ-compactness forces a Tychonoff domain to be discrete. -/
theorem discrete_of_sigmaCompact_of_injective [CompletelyRegularSpace X] [T1Space X]
    [T2Space Y] [SigmaCompactSpace (PointwiseFunctionSpace X Y)]
    {p : ℝ → Y} (hp : Continuous p) (hi : Function.Injective p) : DiscreteTopology X := by
  classical
  obtain ⟨f, r, hr, h⟩ := continuous_perturbations (X := X) hp
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  let g (y : X) : I := if y = x then 1 else 0
  have he : {x} = {y | p (f y + r * (g y : ℝ)) ≠ p (f y)} := by
    ext y
    by_cases hy : y = x
    · simp [g, hy, hi.eq_iff, hr.ne']
    simp [g, hy]
  rw [he]
  exact isOpen_ne_fun (h g) (hp.comp f.continuous)

/-- For a Tychonoff domain and a Hausdorff target with a nonconstant path,
a σ-compact pointwise function space forces the domain to be discrete. -/
theorem discrete_or_totallyPathDisconnected_of_sigmaCompact (hx : CompletelyRegularSpace X)
    (ht : T1Space X) (hy : T2Space Y) (hs : SigmaCompactSpace (PointwiseFunctionSpace X Y)) :
    DiscreteTopology X ∨ TotallyPathDisconnectedSpace Y := by
  refine or_iff_not_imp_right.mpr fun hn ↦ ?_
  rw [totallyPathDisconnectedSpace_iff] at hn
  push Not at hn
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hn
  obtain ⟨q, hq, -⟩ := PathLoopErasure.path_contains_injective p hab
  exact discrete_of_sigmaCompact_of_injective (q.continuous.comp unitInterval.continuous_sigmoid)
    (hq.comp unitInterval.sigmoid_injective)

/-- On an infinite discrete domain the pointwise space can be σ-compact
only if the target is compact. -/
theorem finite_or_compact_of_discrete_sigmaCompact (hx : DiscreteTopology X)
    (hs : SigmaCompactSpace (PointwiseFunctionSpace X Y)) : Finite X ∨ CompactSpace Y := by
  refine or_iff_not_imp_left.mpr fun hf ↦ by_contra fun hn ↦ ?_
  have : Infinite X := not_finite_iff_infinite.mp hf
  let x := Infinite.natEmbedding X
  let K := compactCovering (PointwiseFunctionSpace X Y)
  have h (n : ℕ) : ∃ y : Y, y ∉ (fun g ↦ g.toFun (x n)) '' K n := by
    by_contra! h
    exact hn ⟨(eq_univ_of_forall h) ▸
      (isCompact_compactCovering _ n).image (continuous_eval (x n))⟩
  choose y hy using h
  let u := Function.extend x y (fun _ ↦ y 0)
  let f : PointwiseFunctionSpace X Y := ⟨⟨u, continuous_of_discreteTopology⟩⟩
  obtain ⟨n, hn⟩ := exists_mem_compactCovering f
  exact hy n ⟨f, hn, x.injective.extend_apply y (fun _ ↦ y 0) n⟩

/-- A finite T₁ domain and a σ-compact target give a σ-compact pointwise space. -/
theorem sigmaCompact_of_finite (hx : Finite X) (ht : T1Space X) (hy : SigmaCompactSpace Y) :
    SigmaCompactSpace (PointwiseFunctionSpace X Y) :=
  discreteHomeomorph.isClosedEmbedding.sigmaCompactSpace

/-- The real pointwise function space on a Tychonoff domain is σ-compact
precisely when the domain is finite. -/
theorem sigmaCompact_real_iff [CompletelyRegularSpace X] [T1Space X] :
    SigmaCompactSpace (PointwiseFunctionSpace X ℝ) ↔ Finite X := by
  refine ⟨fun h ↦ ?_, fun h ↦ sigmaCompact_of_finite h inferInstance inferInstance⟩
  have hd : DiscreteTopology X :=
    discrete_of_sigmaCompact_of_injective (Y := ℝ) continuous_id Function.injective_id
  exact (finite_or_compact_of_discrete_sigmaCompact hd h).resolve_right
    (not_compactSpace_iff.mpr inferInstance)

/-- The interval-valued pointwise function space on a Tychonoff domain is
σ-compact precisely when the domain is discrete. -/
theorem sigmaCompact_unitInterval_iff [CompletelyRegularSpace X] [T1Space X] :
    SigmaCompactSpace (PointwiseFunctionSpace X I) ↔ DiscreteTopology X := by
  refine ⟨fun h ↦ discrete_of_sigmaCompact_of_injective unitInterval.continuous_sigmoid
    unitInterval.sigmoid_injective, fun h ↦ ?_⟩
  have : CompactSpace (PointwiseFunctionSpace X I) := discreteHomeomorph.symm.compactSpace
  infer_instance

end TopologyByExample.PointwiseFunctionSpace
