/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PathlessDegreeZero

/-!
# Homology and connectedness; real functions on connected spaces

* A rationally acyclic space is path connected (path connectedness is part of the definition).
* If `H₀(X; ℤ)` is finitely generated then `X` has finitely many path components, hence finitely
  many components, which are therefore clopen: `X` has open components.
* A connected basically disconnected space is strongly connected.
* A path connected `F`-space is strongly connected: along a path every real function is constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology
open scoped Real

namespace TopologyByExample.SatH

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A rationally acyclic space is path connected. -/
theorem pathPreconnected_of_rationallyAcyclic [h : RationallyAcyclicSpace X] :
    PathPreconnectedSpace X := by
  have := h.pathConnected
  infer_instance

/-- A space whose degree-zero integral homology is finitely generated has finitely many path
components. -/
theorem finite_zerothHomotopy_of_finitelyGeneratedHomology [h : FinitelyGeneratedHomologySpace X] :
    Finite (ZerothHomotopy X) := by
  have := h.fg 0
  have hfg : Module.Finite ℤ (ZerothHomotopy X →₀ ℤ) :=
    Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ X)
  exact (Module.finite_finsupp_self_iff.mp hfg).resolve_left (not_subsingleton ℤ)

/-- A space with finitely many components has clopen components. -/
theorem isClopen_connectedComponent_of_finite [Finite (ConnectedComponents X)] (x : X) :
    IsClopen (connectedComponent x) := by
  refine ⟨isClosed_connectedComponent, ?_⟩
  have hc : (connectedComponent x)ᶜ =
      ⋃ c : {c : ConnectedComponents X // c ≠ ConnectedComponents.mk x},
        ConnectedComponents.mk ⁻¹' {c.val} := by
    ext z
    simp only [mem_compl_iff, mem_iUnion, mem_preimage, mem_singleton_iff, Subtype.exists,
      exists_prop, exists_eq_right']
    rw [← ConnectedComponents.coe_eq_coe']
  rw [← isClosed_compl_iff, hc]
  refine isClosed_iUnion_of_finite fun c ↦ ?_
  obtain ⟨y, hy⟩ := ConnectedComponents.surjective_coe c.val
  have : ConnectedComponents.mk ⁻¹' {c.val} = connectedComponent y := by
    ext z
    simp [← hy, connectedComponent_eq_iff_mem]
  rw [this]
  exact isClosed_connectedComponent

/-- A space whose degree-zero integral homology is finitely generated has open components. -/
theorem openComponents_of_finitelyGeneratedHomology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.OpenComponents X := by
  have : Finite (ConnectedComponents X) :=
    haveI := finite_zerothHomotopy_of_finitelyGeneratedHomology (X := X)
    Finite.of_surjective _ ZerothHomotopy.toConnectedComponents_surjective
  refine fun x ↦ ?_
  exact ⟨connectedComponent x, (isClopen_connectedComponent_of_finite x).isOpen.mem_nhds
    mem_connectedComponent, isConnected_connectedComponent⟩

/-- The set where a real function exceeds a level is a cozero set. -/
theorem isCozero_lt (f : C(X, ℝ)) (a : ℝ) : IsCozero {z | a < f z} := by
  refine ⟨fun z ↦ max (f z - a) 0, by fun_prop, ?_⟩
  ext z
  simp

/-- A connected basically disconnected space is strongly connected. -/
theorem stronglyConnected_of_basicallyDisconnected [BasicallyDisconnectedSpace X]
    [PreconnectedSpace X] : StronglyConnectedSpace X := by
  have key : ∀ (f : C(X, ℝ)) (x y : X), f x < f y → False := by
    intro f x y hxy
    set a := (f x + f y) / 2 with ha
    have hU := (isCozero_lt f a).isClopen_closure
    have hyU : y ∈ closure {z | a < f z} :=
      subset_closure (by simp only [mem_ofPred_eq]; linarith)
    have huniv := hU.eq_univ ⟨y, hyU⟩
    have hx : x ∈ closure {z | a < f z} := by rw [huniv]; trivial
    have hcl : closure {z | a < f z} ⊆ {z | a ≤ f z} :=
      closure_minimal (fun z (hz : a < f z) ↦ (hz.le : a ≤ f z))
        (isClosed_le continuous_const f.continuous)
    have := hcl hx
    simp only [mem_ofPred_eq] at this
    linarith
  refine ⟨fun f x y ↦ ?_⟩
  rcases lt_trichotomy (f x) (f y) with h | h | h
  · exact (key f x y h).elim
  · exact h
  · exact (key f y x h).elim

/-- A continuous function which vanishes on `(-∞, a]` and changes sign infinitely often as `y`
decreases to `a`. -/
noncomputable def wiggle (a y : ℝ) : ℝ := max (y - a) 0 * Real.sin (max (y - a) 0)⁻¹

theorem continuous_wiggle (a : ℝ) : Continuous (wiggle a) := by
  rw [continuous_iff_continuousAt]
  intro y
  rcases lt_trichotomy y a with h | h | h
  · have : wiggle a =ᶠ[𝓝 y] fun _ ↦ 0 := by
      filter_upwards [Iio_mem_nhds h] with z hz
      simp [wiggle, max_eq_right (sub_nonpos.2 (le_of_lt (mem_Iio.1 hz)))]
    exact continuousAt_const.congr this.symm
  · subst h
    have h0 : wiggle y y = 0 := by simp [wiggle]
    unfold ContinuousAt
    rw [h0]
    have hm : Tendsto (fun z : ℝ ↦ max (z - y) 0) (𝓝 y) (𝓝 0) := by
      have := (show Continuous fun z : ℝ ↦ max (z - y) 0 by fun_prop).tendsto y
      simpa using this
    refine squeeze_zero_norm (fun z ↦ ?_) hm
    rw [wiggle, norm_mul, Real.norm_of_nonneg (le_max_right (z - y) 0)]
    have h1 : ‖Real.sin (max (z - y) 0)⁻¹‖ ≤ 1 := by simpa using Real.abs_sin_le_one _
    have h2 : (0 : ℝ) ≤ max (z - y) 0 := le_max_right (z - y) 0
    nlinarith
  · have hpos : max (y - a) 0 = y - a := max_eq_left (le_of_lt (sub_pos.2 h))
    have hne : (y - a) ≠ 0 := (sub_pos.2 h).ne'
    have : wiggle a =ᶠ[𝓝 y] fun z ↦ (z - a) * Real.sin (z - a)⁻¹ := by
      filter_upwards [Ioi_mem_nhds h] with z hz
      simp [wiggle, max_eq_left (sub_nonneg.2 (le_of_lt (mem_Ioi.1 hz)))]
    refine ContinuousAt.congr ?_ this.symm
    refine ContinuousAt.mul (by fun_prop) ?_
    exact Real.continuous_sin.continuousAt.comp (ContinuousAt.inv₀ (by fun_prop) hne)

theorem wiggle_inv_add (a r : ℝ) (hr : 0 < r) : wiggle a (a + r⁻¹) = r⁻¹ * Real.sin r := by
  simp [wiggle, hr.le]

/-- Values of `wiggle a` arbitrarily close to `a` from above that are positive. -/
theorem exists_wiggle_pos (a δ : ℝ) (hδ : 0 < δ) :
    ∃ y, 0 < wiggle a y ∧ a < y ∧ y < a + δ := by
  obtain ⟨n, hn⟩ := exists_nat_gt δ⁻¹
  set r : ℝ := π / 2 + n * (2 * π) with hr
  have hπ := Real.pi_gt_three
  have hr1 : δ⁻¹ < r := by
    have : (n : ℝ) ≤ n * (2 * π) := by nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
    linarith
  have hr0 : 0 < r := lt_trans (inv_pos.2 hδ) hr1
  have hsin : Real.sin r = 1 := by
    rw [hr, Real.sin_add_nat_mul_two_pi]; simp
  refine ⟨a + r⁻¹, ?_, by simpa using hr0, ?_⟩
  · rw [wiggle_inv_add a r hr0, hsin]; simpa using hr0
  · have : r⁻¹ < δ := by
      rw [inv_lt_comm₀ hr0 hδ]; exact hr1
    linarith

/-- Values of `wiggle a` arbitrarily close to `a` from above that are negative. -/
theorem exists_wiggle_neg (a δ : ℝ) (hδ : 0 < δ) :
    ∃ y, wiggle a y < 0 ∧ a < y ∧ y < a + δ := by
  obtain ⟨n, hn⟩ := exists_nat_gt δ⁻¹
  set r : ℝ := -(π / 2) + (n + 1 : ℕ) * (2 * π) with hr
  have hπ := Real.pi_gt_three
  have hr1 : δ⁻¹ < r := by
    have h1 : ((n + 1 : ℕ) : ℝ) ≤ (n + 1 : ℕ) * (2 * π) := by
      nlinarith [(Nat.cast_nonneg (n + 1) : (0 : ℝ) ≤ ((n + 1 : ℕ) : ℝ))]
    have h2 : (n : ℝ) + 1 = ((n + 1 : ℕ) : ℝ) := by push_cast; ring
    nlinarith
  have hr0 : 0 < r := lt_trans (inv_pos.2 hδ) hr1
  have hsin : Real.sin r = -1 := by
    rw [hr, Real.sin_add_nat_mul_two_pi]; simp
  refine ⟨a + r⁻¹, ?_, by simpa using hr0, ?_⟩
  · rw [wiggle_inv_add a r hr0, hsin]; simpa using hr0
  · have : r⁻¹ < δ := by
      rw [inv_lt_comm₀ hr0 hδ]; exact hr1
    linarith

/-- If a continuous map `ψ : ℝ → X` has `f (ψ t₀) ≤ a` and `f ∘ ψ > a` on `(t₀, t₁]`, then `ψ t₀`
lies in the closure of every preimage under `f` of a set which meets every interval
`(a, a + δ)`. -/
theorem mem_closure_of_right_limit {ψ : ℝ → X} (hψ : Continuous ψ) (f : C(X, ℝ)) {a t₀ t₁ : ℝ}
    (hs₀ : f (ψ t₀) ≤ a) (ht : t₀ < t₁) (hpos : ∀ t ∈ Ioc t₀ t₁, a < f (ψ t)) (B : Set ℝ)
    (hB : ∀ δ > 0, ∃ y ∈ B, a < y ∧ y < a + δ) : ψ t₀ ∈ closure (f ⁻¹' B) := by
  rw [mem_closure_iff_nhds]
  intro N hN
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (hψ.continuousAt.preimage_mem_nhds hN)
  set t₂ := min t₁ (t₀ + ε / 2) with ht₂
  have h20 : t₀ < t₂ := lt_min ht (by linarith)
  have h21 : t₂ ≤ t₁ := min_le_left _ _
  have hlt : a < f (ψ t₂) := hpos t₂ ⟨h20, h21⟩
  obtain ⟨y, hyB, hay, hyδ⟩ := hB (f (ψ t₂) - a) (by linarith)
  have hcont : ContinuousOn (fun t ↦ f (ψ t)) (Icc t₀ t₂) := (f.continuous.comp hψ).continuousOn
  obtain ⟨t, ht', hty⟩ := intermediate_value_Icc h20.le hcont
    (show y ∈ Icc (f (ψ t₀)) (f (ψ t₂)) from ⟨by linarith, by linarith⟩)
  refine ⟨ψ t, hball ?_, ?_⟩
  · rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have : t ≤ t₀ + ε / 2 := ht'.2.trans (min_le_right _ _)
    constructor <;> linarith [ht'.1]
  · simpa only [mem_preimage, hty] using hyB

/-- In an `F`-space a continuous real function cannot be strictly larger at the end of a path than
at its start. -/
theorem false_of_joined_lt [FSpace X] (f : C(X, ℝ)) {x y : X} (hxy : f x < f y)
    (hj : Joined x y) : False := by
  obtain ⟨γ⟩ := hj
  set ψ : ℝ → X := ⇑γ.extend with hψdef
  have hψ : Continuous ψ := γ.extend.continuous
  have hψ0 : ψ 0 = x := γ.extend_zero
  have hψ1 : ψ 1 = y := γ.extend_one
  set a : ℝ := (f x + f y) / 2 with ha
  set S : Set ℝ := Icc 0 1 ∩ {t | f (ψ t) ≤ a} with hS
  have hSc : IsCompact S :=
    isCompact_Icc.inter_right (isClosed_le (f.continuous.comp hψ) continuous_const)
  have hS0 : (0 : ℝ) ∈ S := ⟨⟨le_rfl, zero_le_one⟩, by simp only [mem_ofPred_eq, hψ0]; linarith⟩
  set t₀ := sSup S with ht₀
  have ht₀S : t₀ ∈ S := hSc.sSup_mem ⟨0, hS0⟩
  have hle : ∀ t ∈ S, t ≤ t₀ := fun t ht ↦ le_csSup hSc.bddAbove ht
  have hs₀ : f (ψ t₀) ≤ a := ht₀S.2
  have ht1 : t₀ < 1 := by
    refine lt_of_le_of_ne ht₀S.1.2 fun h ↦ ?_
    have : f (ψ t₀) ≤ a := hs₀
    rw [h, hψ1] at this
    linarith
  have hpos : ∀ t ∈ Ioc t₀ 1, a < f (ψ t) := by
    intro t ht
    by_contra hcon
    exact not_lt.2 (hle t ⟨⟨(ht₀S.1.1).trans ht.1.le, ht.2⟩, not_lt.1 hcon⟩) ht.1
  have h1 := mem_closure_of_right_limit hψ f hs₀ ht1 hpos {w | 0 < wiggle a w}
    (fun δ hδ ↦ by
      obtain ⟨y, h1, h2, h3⟩ := exists_wiggle_pos a δ hδ
      exact ⟨y, h1, h2, h3⟩)
  have h2 := mem_closure_of_right_limit hψ f hs₀ ht1 hpos {w | wiggle a w < 0}
    (fun δ hδ ↦ by
      obtain ⟨y, h1, h2, h3⟩ := exists_wiggle_neg a δ hδ
      exact ⟨y, h1, h2, h3⟩)
  let g₁ : C(X, ℝ) := ⟨fun z ↦ max (wiggle a (f z)) 0,
    by have := continuous_wiggle a; fun_prop⟩
  let g₂ : C(X, ℝ) := ⟨fun z ↦ max (-wiggle a (f z)) 0,
    by have := continuous_wiggle a; fun_prop⟩
  have hd : Disjoint {z | g₁ z ≠ 0} {z | g₂ z ≠ 0} := by
    rw [Set.disjoint_left]
    intro z hz1 hz2
    simp only [mem_ofPred_eq, g₁, g₂, ContinuousMap.coe_mk] at hz1 hz2
    have h1' : 0 < wiggle a (f z) := by
      by_contra h
      exact hz1 (max_eq_right (not_lt.1 h))
    have h2' : wiggle a (f z) < 0 := by
      by_contra h
      exact hz2 (max_eq_right (neg_nonpos.2 (not_lt.1 h)))
    linarith
  have hdisj := FSpace.out g₁ g₂ hd
  refine Set.disjoint_left.1 hdisj (closure_mono ?_ h1) (closure_mono ?_ h2)
  · intro z hz
    simp only [mem_preimage, mem_ofPred_eq] at hz
    simp only [mem_ofPred_eq, g₁, ContinuousMap.coe_mk]
    rw [max_eq_left hz.le]
    exact hz.ne'
  · intro z hz
    simp only [mem_preimage, mem_ofPred_eq] at hz
    simp only [mem_ofPred_eq, g₂, ContinuousMap.coe_mk]
    rw [max_eq_left (neg_nonneg.2 hz.le)]
    simpa using hz.ne

/-- A path connected `F`-space is strongly connected. -/
theorem stronglyConnected_of_fSpace [FSpace X] [PathPreconnectedSpace X] :
    StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  rcases lt_trichotomy (f x) (f y) with h | h | h
  · exact (false_of_joined_lt f h (PathPreconnectedSpace.joined x y)).elim
  · exact h
  · exact (false_of_joined_lt f h (PathPreconnectedSpace.joined y x)).elim

end TopologyByExample.SatH
