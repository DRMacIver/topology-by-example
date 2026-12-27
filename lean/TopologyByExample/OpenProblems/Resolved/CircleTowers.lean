/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.CircleCharts
public import TopologyByExample.OpenProblems.Resolved.CircleLogs
public import TopologyByExample.OpenProblems.Resolved.GoodMaps
import TopologyByExample.OpenProblems.Resolved.CircleDegrees
import Mathlib.Tactic

/-!
# Limits of circles with bonding maps of degree one

Let `P` be a compact metric space and let `π 0, π 1, …` be continuous maps of `P` onto the circle
which separate the points of `P`, such that `π n = g n ∘ π (n + 1)` for maps `g n` of the circle of
degree one. Then the maps `π n` are homotopic to each other and essential, they have small fibres
for large `n`, and `P` is not chainable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CircleTowers

open CircleLogs CircleCharts GoodMaps

/-- A map to the circle which misses a point has a logarithm. -/
public theorem inessential_of_notMem {X : Type*} [TopologicalSpace X] {f : X → Circle}
    (hf : Continuous f) {z : Circle} (hz : z ∉ range f) : Inessential f := by
  have h : ∀ x, ((f x * (-z)⁻¹ : Circle) : ℂ) ∈ Complex.slitPlane := fun x ↦ by
    rw [Complex.mem_slitPlane_iff_arg]
    refine ⟨fun h ↦ hz ⟨x, ?_⟩, Circle.coe_ne_zero _⟩
    have h1 : f x * (-z)⁻¹ = -1 := by
      rw [← Circle.exp_arg (f x * (-z)⁻¹), h]
      ext
      simp
    rw [mul_inv_eq_iff_eq_mul] at h1
    rw [h1]
    ext
    simp
  obtain ⟨t, ht⟩ := Circle.exp_surjective (-z)
  refine ⟨fun x ↦ Complex.arg (f x * (-z)⁻¹ : Circle) + t, ?_, fun x ↦ ?_⟩
  · refine (continuous_iff_continuousAt.2 fun x ↦ ContinuousAt.comp
      (f := fun x ↦ ((f x * (-z)⁻¹ : Circle) : ℂ)) (Complex.continuousAt_arg (h x))
      (by fun_prop)).add continuous_const
  · rw [Circle.exp_add, Circle.exp_arg, ht, inv_mul_cancel_right]

/-- Maps of degree one are onto. -/
public theorem surjective_of_degOne {g : Circle → Circle} (hg : DegOne g) : Surjective g := by
  intro z
  by_contra hz
  exact not_inessential_id ((hg.inessential_iff continuous_id).1
    (inessential_of_notMem hg.continuous hz))

/-- Maps of an interval to the circle have logarithms. -/
theorem inessential_of_interval {g : Icc (0 : ℝ) 1 → Circle} (hg : Continuous g) :
    Inessential g := by
  obtain ⟨e, he⟩ := Circle.exp_surjective (g (projIcc 0 1 zero_le_one 0))
  obtain ⟨G, ⟨-, hG⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    (⟨fun s ↦ g (projIcc 0 1 zero_le_one s), by fun_prop⟩ : C(ℝ, Circle)) 0 e (by simp [he])
  refine ⟨fun s ↦ G s, by fun_prop, fun s ↦ ?_⟩
  have h := congrFun hG s
  simp only [comp_apply, ContinuousMap.coe_mk, projIcc_val] at h
  exact h.symm

variable {P : Type} [MetricSpace P] [CompactSpace P] {π : ℕ → C(P, Circle)}
  {g : ℕ → Circle → Circle}

omit [CompactSpace P] in
/-- The first map is a composition of each of the maps with a map of degree one. -/
public theorem exists_degOne (hg : ∀ n, DegOne (g n)) (hπ : ∀ n x, π n x = g n (π (n + 1) x))
    (n : ℕ) : ∃ G, DegOne G ∧ ∀ x, π 0 x = G (π n x) := by
  induction n with
  | zero => exact ⟨id, ⟨fun _ ↦ 0, continuous_const, fun z ↦ by simp⟩, fun x ↦ rfl⟩
  | succ n ih =>
    obtain ⟨G, hG, h⟩ := ih
    exact ⟨G ∘ g n, hG.comp (hg n), fun x ↦ by rw [h, hπ]; rfl⟩

/-- The fibres of the maps are small in the end. -/
public theorem exists_fibre (hπ : ∀ n x, π n x = g n (π (n + 1) x))
    (hinj : ∀ x y, (∀ n, π n x = π n y) → x = y) {ε : ℝ} (hε : 0 < ε) :
    ∃ n, ∀ x y, π n x = π n y → dist x y < ε := by
  have hsep : ∀ n, ∀ m ≤ n, ∀ x y, π n x = π n y → π m x = π m y := fun n m hmn x y ↦ by
    induction n, hmn using Nat.le_induction with
    | base => exact id
    | succ n _ ih => exact fun h ↦ ih (by rw [hπ, hπ n y, h])
  by_contra! hcon
  let K : ℕ → Set (P × P) := fun n ↦ {q | π n q.1 = π n q.2} ∩ {q | ε ≤ dist q.1 q.2}
  have hK : ∀ n, IsClosed (K n) := fun n ↦
    (isClosed_eq (by fun_prop) (by fun_prop)).inter (isClosed_le (by fun_prop) (by fun_prop))
  obtain ⟨q, hq⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
    (fun n q hq ↦ ⟨hsep _ _ n.le_succ _ _ hq.1, hq.2⟩)
    (fun n ↦ by
      obtain ⟨x, y, h1, h2⟩ := hcon n
      exact ⟨(x, y), h1, h2⟩) (hK 0).isCompact hK
  have h1 := fun n ↦ mem_iInter.1 hq n
  have h2 : ε ≤ dist q.1 q.2 := (h1 0).2
  rw [hinj q.1 q.2 fun n ↦ (h1 n).1, dist_self] at h2
  exact absurd h2 (not_le.2 hε)

/-- The maps have no logarithms. -/
public theorem not_inessential (hg : ∀ n, DegOne (g n)) (hπ : ∀ n x, π n x = g n (π (n + 1) x))
    (hinj : ∀ x y, (∀ n, π n x = π n y) → x = y) (hs : ∀ n, Surjective (π n)) :
    ¬ Inessential (π 0) := by
  rintro ⟨t, ht, h1⟩
  obtain ⟨ε, hε, h2⟩ := exists_factor_vec ht (by norm_num : (0 : ℝ) < 1 / 2)
  obtain ⟨n, hn⟩ := exists_fibre hπ hinj hε
  obtain ⟨T, hT⟩ := h2 (π n) (π n).continuous hn
  obtain ⟨G, hG, h3⟩ := exists_degOne hg hπ n
  refine not_inessential_id ((hG.inessential_iff continuous_id).1
    ((inessential_iff_of_dist hG.continuous (g := fun z ↦ Circle.exp (T z)) (by fun_prop)
      fun z ↦ ?_).2 ⟨T, T.continuous, fun z ↦ rfl⟩))
  obtain ⟨x, rfl⟩ := hs n z
  have h4 : Circle.exp (T (π n x)) = π 0 x * Circle.exp (T (π n x) - t x) := by
    rw [h1, ← Circle.exp_add]
    congr 1
    ring
  rw [← h3, h4, dist_comm]
  refine (dist_exp_mul _ _).trans_lt (lt_trans ?_ (by norm_num : (1 : ℝ) / 2 < 1))
  exact hT x

/-- There are charts of `P` with arbitrarily small fibres. -/
public theorem exists_chart (hg : ∀ n, DegOne (g n)) (hπ : ∀ n x, π n x = g n (π (n + 1) x))
    (hinj : ∀ x y, (∀ n, π n x = π n y) → x = y) (hs : ∀ n, Surjective (π n)) {ε : ℝ}
    (hε : 0 < ε) : ∃ ψ, IsChart (π 0) ε ψ := by
  obtain ⟨n, hn⟩ := exists_fibre hπ hinj hε
  obtain ⟨G, ⟨p, hp, hG⟩, h3⟩ := exists_degOne hg hπ n
  refine ⟨π n, (π n).continuous, hs n, hn, fun x ↦ -p (π n x), by fun_prop, fun x ↦ ?_⟩
  rw [h3, hG, Circle.exp_neg, mul_inv_cancel_right]

/-- The limit is not chainable. -/
public theorem not_chainable (hu : ¬ Inessential (π 0)) : ¬ IsChainableContinuum P := by
  rintro ⟨-, h⟩
  obtain ⟨ε, hε, h1⟩ := exists_factor (π 0).continuous (by norm_num : (0 : ℝ) < 1 / 2)
  obtain ⟨c, hc, hcs, hcf⟩ := h ε hε
  obtain ⟨G, hG, h2⟩ := h1 c hc hcs fun x y hxy ↦ hcf (c y) x y hxy rfl
  refine hu ((inessential_iff_of_dist (π 0).continuous (hG.comp hc)
    fun x ↦ (h2 x).trans_lt (by norm_num)).2 ?_)
  obtain ⟨t, ht, h3⟩ := inessential_of_interval hG
  exact ⟨fun x ↦ t (c x), by fun_prop, fun x ↦ h3 _⟩

end TopologyByExample.OpenProblems.Resolved.CircleTowers
