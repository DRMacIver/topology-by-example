/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.BranchLogRoot
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Basic.Sign.Basic
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.Instances.Sign
public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Theorems.SparseTwin004

/-!
# `TopologyByExample.Theorems.SparseTwin050`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompactAvoidance
section _Consolidated_001

/-!
# Avoiding zero on compact totally disconnected sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
open scoped BoundedContinuousFunction
namespace TopologyByExample.CompactAvoidance

/-- A bounded continuous real function can be perturbed arbitrarily little to
avoid zero on a compact totally disconnected set. -/
theorem exists_near_nonzero {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    {K : Set X} (hK : IsCompact K) (ht : IsTotallyDisconnected K)
    (f : X →ᵇ ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : X →ᵇ ℝ, dist g f < ε ∧ ∀ x ∈ K, g x ≠ 0 := by
  let d := ε / 2
  have hd : 0 < d := half_pos hε
  obtain ⟨u, huA, huB, huK, hu⟩ := PlaneSeparation.exists_continuous_binary_on_compact
    hK ht (isClosed_le f.continuous continuous_const)
    (isClosed_le continuous_const f.continuous)
    (show Disjoint {x | f x ≤ -d / 2} {x | d / 2 ≤ f x} from
      Set.disjoint_left.mpr (by intro x hx hy; dsimp at hx hy; linarith))
  let v : C(X, ℝ) := ⟨fun x ↦ d * (2 * u x - 1), by fun_prop⟩
  have hv : ∀ x, |v x| ≤ d := by
    intro x
    have := hu x
    change |d * (2 * u x - 1)| ≤ d
    rw [abs_le]
    constructor <;> nlinarith [this.1, this.2]
  let b : X →ᵇ ℝ := BoundedContinuousFunction.mkOfBound v (2 * d) (by
    intro x y
    rw [Real.dist_eq, abs_le]
    have hx := abs_le.mp (hv x)
    have hy := abs_le.mp (hv y)
    constructor <;> linarith)
  refine ⟨f + b, ?_, ?_⟩
  · apply lt_of_le_of_lt ((BoundedContinuousFunction.dist_le hd.le).mpr ?_) (half_lt_self hε)
    intro x
    change dist (f x + v x) (f x) ≤ d
    simpa [Real.dist_eq] using hv x
  · intro x hx he
    change f x + d * (2 * u x - 1) = 0 at he
    rcases huK x hx with hz | ho
    · have hfx : f x < d / 2 := by
        by_contra hn
        have := huB (le_of_not_gt hn)
        simp [hz] at this
      rw [hz] at he
      linarith
    · have hfx : -d / 2 < f x := by
        by_contra hn
        have := huA (le_of_not_gt hn)
        simp [ho] at this
      rw [ho] at he
      linarith

/-- Avoiding zero on a fixed compact set is an open condition in the uniform metric. -/
theorem isOpen_nonzero_on_compact {X : Type*} [TopologicalSpace X]
    {K : Set X} (hK : IsCompact K) :
    IsOpen {f : X →ᵇ ℝ | ∀ x ∈ K, f x ≠ 0} := by
  rw [isOpen_iff_mem_nhds]
  intro f hf
  apply hK.eventually_forall_of_forall_eventually
  intro x hx
  exact (isClosed_eq (by fun_prop : Continuous (fun p : (X →ᵇ ℝ) × X ↦ p.1 p.2))
    continuous_const).isOpen_compl.mem_nhds (hf x hx)

/-- Avoiding zero on a compact totally disconnected set is dense in the uniform metric. -/
theorem dense_nonzero_on_compact {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    {K : Set X} (hK : IsCompact K) (ht : IsTotallyDisconnected K) :
    Dense {f : X →ᵇ ℝ | ∀ x ∈ K, f x ≠ 0} := by
  rw [Metric.dense_iff]
  intro f ε hε
  obtain ⟨g, hg, hn⟩ := exists_near_nonzero hK ht f hε
  exact ⟨g, hg, hn⟩

/-- Functions avoiding zero on a countable union of compact totally disconnected
sets are dense in the uniform metric. -/
theorem dense_nonzero_on_union {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    (K : ℕ → Set X) (hK : ∀ n, IsCompact (K n))
    (ht : ∀ n, IsTotallyDisconnected (K n)) :
    Dense {f : X →ᵇ ℝ | ∀ n, ∀ x ∈ K n, f x ≠ 0} := by
  have h := dense_iInter_of_isOpen_nat
    (fun n ↦ isOpen_nonzero_on_compact (hK n))
    (fun n ↦ dense_nonzero_on_compact (hK n) (ht n))
  simpa only [Set.mem_iInter, Set.ofPred_forall] using h

/-- A preconnected normal Hausdorff space covered by countably many compact
 totally disconnected sets has at most one point. -/
theorem subsingleton_of_preconnected_compact_cover {X : Type*} [TopologicalSpace X]
    [T2Space X] [NormalSpace X] [PreconnectedSpace X]
    (K : ℕ → Set X) (hK : ∀ n, IsCompact (K n))
    (ht : ∀ n, IsTotallyDisconnected (K n)) (hcover : ⋃ n, K n = univ) :
    Subsingleton X := by
  refine ⟨fun a b ↦ ?_⟩
  by_contra hab
  obtain ⟨u, hua, hub, hu⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton : IsClosed {a}) (isClosed_singleton : IsClosed {b})
    (disjoint_singleton.mpr hab)
  let v : C(X, ℝ) := ⟨fun x ↦ u x - 1 / 2, by fun_prop⟩
  let f : X →ᵇ ℝ := BoundedContinuousFunction.mkOfBound v 1 (by
    intro x y
    rw [Real.dist_eq, abs_le]
    have hx := hu x
    have hy := hu y
    change -1 ≤ (u x - 1 / 2) - (u y - 1 / 2) ∧
      (u x - 1 / 2) - (u y - 1 / 2) ≤ 1
    constructor <;> linarith [hx.1, hx.2, hy.1, hy.2])
  obtain ⟨g, hg, hn⟩ := Metric.dense_iff.mp (dense_nonzero_on_union K hK ht)
    f (1 / 4) (by norm_num)
  have hclose (x : X) : |g x - (u x - 1 / 2)| < 1 / 4 := by
    have h := lt_of_le_of_lt (BoundedContinuousFunction.dist_coe_le_dist (f := g) (g := f) x) hg
    change dist (g x) (u x - 1 / 2) < 1 / 4 at h
    rwa [Real.dist_eq] at h
  have ha : g a ≤ 0 := by
    have h := (abs_lt.mp (hclose a)).2
    rw [hua (mem_singleton a)] at h
    dsimp at h
    linarith
  have hb : 0 ≤ g b := by
    have h := (abs_lt.mp (hclose b)).1
    rw [hub (mem_singleton b)] at h
    dsimp at h
    linarith
  obtain ⟨x, hx⟩ := intermediate_value_univ₂ g.continuous continuous_const ha hb
  obtain ⟨n, hnK⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ x)
  exact hn n x hnK hx

end TopologyByExample.CompactAvoidance

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.RectangleIVT
section _Consolidated_002

/-!
# A two-dimensional intermediate value theorem

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.RectangleIVT

/-- The sign of a continuous nonzero real function agrees at the interval endpoints. -/
theorem sign_endpoints {f : unitInterval → ℝ} (hf : Continuous f)
    (hn : ∀ t, f t ≠ 0) : SignType.sign (f 0) = SignType.sign (f 1) :=
  isPreconnected_univ.sign_eq_of_continuousOn hf.continuousOn
    (fun t _ ↦ hn t) (mem_univ 0) (mem_univ 1)

/-- A nonvanishing complex function on the closed square has a continuous square root. -/
theorem exists_square_root (f : C(unitInterval × unitInterval, ℂ))
    (hn : ∀ z, f z ≠ 0) :
    ∃ r : C(unitInterval × unitInterval, ℂ), ∀ z, r z ^ 2 = f z := by
  let : ContractibleSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  let : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let : ContractibleSpace (univ : Set (unitInterval × unitInterval)) :=
    (Homeomorph.Set.univ _).contractibleSpace_iff.mpr inferInstance
  have hs : IsSimplyConnected (univ : Set (unitInterval × unitInterval)) := by
    unfold IsSimplyConnected
    infer_instance
  obtain ⟨r, hr, he⟩ := Complex.exists_continuousOn_pow_eq hs isOpen_univ
    f.continuous.continuousOn (by
      rintro ⟨z, _, hz⟩
      exact hn z hz) (n := 2) (by decide)
  exact ⟨⟨r, continuousOn_univ.mp hr⟩, he⟩

/-- Strict opposite signs of the real and imaginary parts on opposite square edges
force a zero in the closed square. -/
theorem exists_zero_of_strict_boundary_signs (f : C(unitInterval × unitInterval, ℂ))
    (hleft : ∀ t, (f (0, t)).re < 0) (hright : ∀ t, 0 < (f (1, t)).re)
    (hbottom : ∀ t, (f (t, 0)).im < 0) (htop : ∀ t, 0 < (f (t, 1)).im) :
    ∃ z, f z = 0 := by
  classical
  by_contra hn
  push Not at hn
  obtain ⟨r, hr⟩ := exists_square_root f hn
  have hre (z) : (r z).re ^ 2 - (r z).im ^ 2 = (f z).re := by
    simpa [pow_two, Complex.mul_re] using congrArg Complex.re (hr z)
  have him (z) : 2 * (r z).re * (r z).im = (f z).im := by
    have h := congrArg Complex.im (hr z)
    simp only [pow_two, Complex.mul_im] at h
    nlinarith
  have hb : ∀ t, (r (t, 0)).im ≠ 0 := by
    intro t he
    have := him (t, 0)
    have := hbottom t
    rw [he] at *
    linarith
  have hl : ∀ t, (r (0, t)).im ≠ 0 := by
    intro t he
    have := hre (0, t)
    have := hleft t
    rw [he] at *
    nlinarith [sq_nonneg (r (0, t)).re]
  have ht : ∀ t, (r (t, 1)).re ≠ 0 := by
    intro t he
    have := him (t, 1)
    have := htop t
    rw [he] at *
    linarith
  have hh : ∀ t, (r (1, t)).re ≠ 0 := by
    intro t he
    have := hre (1, t)
    have := hright t
    rw [he] at *
    nlinarith [sq_nonneg (r (1, t)).im]
  have sb := sign_endpoints (f := fun t ↦ (r (t, 0)).im) (by fun_prop) hb
  have sl := sign_endpoints (f := fun t ↦ (r (0, t)).im) (by fun_prop) hl
  have st := sign_endpoints (f := fun t ↦ (r (t, 1)).re) (by fun_prop) ht
  have sh := sign_endpoints (f := fun t ↦ (r (1, t)).re) (by fun_prop) hh
  have sr := sh.trans st.symm
  have si := sb.symm.trans sl
  have he : SignType.sign (f (1, 0)).im = SignType.sign (f (0, 1)).im := by
    rw [← him (1, 0), ← him (0, 1)]
    simp only [sign_mul, sr, si]
  rw [sign_neg (hbottom 1), sign_pos (htop 0)] at he
  contradiction

/-- A real function with opposite strict signs on the two vertical edges cannot
have a totally disconnected zero set in the square. -/
theorem not_totally_disconnected_zero_set (f : C(unitInterval × unitInterval, ℝ))
    (hleft : ∀ t, f (0, t) < 0) (hright : ∀ t, 0 < f (1, t)) :
    ¬ IsTotallyDisconnected {z | f z = 0} := by
  intro ht
  have hK : IsClosed {z | f z = 0} := isClosed_eq f.continuous continuous_const
  have hA : IsClosed {z : unitInterval × unitInterval | z.2 = 0} :=
    isClosed_eq continuous_snd continuous_const
  have hB : IsClosed {z : unitInterval × unitInterval | z.2 = 1} :=
    isClosed_eq continuous_snd continuous_const
  have hd : Disjoint {z : unitInterval × unitInterval | z.2 = 0} {z | z.2 = 1} := by
    apply Set.disjoint_left.mpr
    intro z hz0 hz1
    exact zero_ne_one (hz0.symm.trans hz1)
  obtain ⟨g, hgA, hgB, hgn⟩ := PlaneSeparation.exists_continuous_nonzero_on_compact
    hK.isCompact ht hA hB hd
  let h : C(unitInterval × unitInterval, ℂ) := ⟨fun z ↦ ⟨f z, g z⟩, by
    have hc : Continuous (fun z ↦ (f z : ℂ) + (g z : ℂ) * Complex.I) := by fun_prop
    convert hc using 1
    funext z
    apply Complex.ext <;> simp⟩
  obtain ⟨z, hz⟩ := exists_zero_of_strict_boundary_signs h hleft hright
    (fun t ↦ by change g (t, 0) < 0; rw [hgA rfl]; norm_num)
    (fun t ↦ by change 0 < g (t, 1); rw [hgB rfl]; norm_num)
  have hfz : f z = 0 := congrArg Complex.re hz
  have hgz : g z = 0 := congrArg Complex.im hz
  exact hgn z hfz hgz

/-- Opposite strict signs on vertical edges force a nondegenerate compact connected
subset of the zero set. -/
theorem exists_compact_connected_zeros (f : C(unitInterval × unitInterval, ℝ))
    (hleft : ∀ t, f (0, t) < 0) (hright : ∀ t, 0 < f (1, t)) :
    ∃ K : Set (unitInterval × unitInterval), IsCompact K ∧ IsPreconnected K ∧
      K.Nontrivial ∧ ∀ z ∈ K, f z = 0 := by
  have hn := not_totally_disconnected_zero_set f hleft hright
  obtain ⟨K, hK⟩ := not_forall.mp hn
  obtain ⟨hs, hK⟩ := not_imp.mp hK
  obtain ⟨hc, hK⟩ := not_imp.mp hK
  have hnt := (Set.not_subsingleton_iff.mp hK).mono subset_closure
  refine ⟨closure K, isClosed_closure.isCompact, hc.closure, hnt, ?_⟩
  exact closure_minimal hs (isClosed_eq f.continuous continuous_const)

end TopologyByExample.RectangleIVT

end
end _Consolidated_002
