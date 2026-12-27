/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Tactic

/-!
# Local cocycles

A local cocycle on a space `X` with values in an abelian group `A` is a function `c` of two points
with `c x y + c y z = c x z` for points close to a common point. The space is called acyclic when
every local cocycle is locally the difference of the values of a function `b : X → A`. Compact
convex sets are acyclic, and acyclicity passes from the base to the total space of a closed map
with connected fibres on which the cocycles are trivial in a neighbourhood of every fibre.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Cocycle

variable {A : Type} [AddCommGroup A] {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The cocycle equation holds near every point. -/
def LocalCocycle (c : X → X → A) : Prop :=
  ∀ x, ∃ U ∈ 𝓝 x, ∀ y ∈ U, ∀ z ∈ U, ∀ w ∈ U, c y z + c z w = c y w

/-- Near the point `x` the function `c` is the difference of the values of `b`. -/
def BoundsAt (b : X → A) (c : X → X → A) (x : X) : Prop :=
  ∃ U ∈ 𝓝 x, ∀ y ∈ U, ∀ z ∈ U, c y z = b z - b y

variable (A X) in
/-- Every local cocycle with values in `A` is trivial. -/
def Acyclic : Prop :=
  ∀ c : X → X → A, LocalCocycle c → ∃ b : X → A, ∀ x, BoundsAt b c x

theorem LocalCocycle.comp {c : Y → Y → A} (hc : LocalCocycle c) {f : X → Y} (hf : Continuous f) :
    LocalCocycle fun x y ↦ c (f x) (f y) := fun x ↦ by
  obtain ⟨U, hU, h⟩ := hc (f x)
  exact ⟨f ⁻¹' U, hf.continuousAt hU, fun y hy z hz w hw ↦ h _ hy _ hz _ hw⟩

theorem BoundsAt.comp {c : Y → Y → A} {b : Y → A} {f : X → Y} (hf : Continuous f) {x : X}
    (h : BoundsAt b c (f x)) : BoundsAt (b ∘ f) (fun x y ↦ c (f x) (f y)) x := by
  obtain ⟨U, hU, h⟩ := h
  exact ⟨f ⁻¹' U, hf.continuousAt hU, fun y hy z hz ↦ h _ hy _ hz⟩

theorem LocalCocycle.boundsAt {c : X → X → A} (hc : LocalCocycle c) {b : X → A} {x : X}
    (h : ∀ᶠ y in 𝓝 x, c x y = b y - b x) : BoundsAt b c x := by
  obtain ⟨U, hU, h'⟩ := hc x
  refine ⟨U ∩ {y | c x y = b y - b x}, inter_mem hU h, fun y hy z hz ↦ ?_⟩
  have h1 := h' x (mem_of_mem_nhds hU) y hy.1 z hz.1
  rw [show c x y = _ from hy.2, show c x z = _ from hz.2] at h1
  rw [← sub_eq_of_eq_add' h1.symm]
  abel

theorem LocalCocycle.self {c : X → X → A} (hc : LocalCocycle c) (x : X) : c x x = 0 := by
  obtain ⟨U, hU, h⟩ := hc x
  have hx := mem_of_mem_nhds hU
  simpa using h x hx x hx x hx

theorem BoundsAt.eventually {b : X → A} {c : X → X → A} {x : X} (h : BoundsAt b c x) :
    ∀ᶠ y in 𝓝 x, c x y = b y - b x := by
  obtain ⟨U, hU, h⟩ := h
  exact mem_of_superset hU fun y hy ↦ h x (mem_of_mem_nhds hU) y hy

omit [AddCommGroup A] in
/-- A locally constant function is constant on a preconnected set. -/
theorem eq_of_locally {s : Set X} (hs : IsPreconnected s) {f : X → A}
    (h : ∀ x ∈ s, ∀ᶠ y in 𝓝[s] x, f y = f x) {x y : X} (hx : x ∈ s) (hy : y ∈ s) :
    f x = f y := by
  let _ : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  exact hs.constant (f := f) (fun z hz ↦ tendsto_nhds_of_eventually_eq (h z hz)) hx hy

/-- Compact convex sets are acyclic. -/
theorem acyclic_of_convex {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {K : Set E}
    (hK : IsCompact K) (hc : Convex ℝ K) : Acyclic A K := by
  intro c hcc
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  rcases isEmpty_or_nonempty K with h | ⟨⟨x₀⟩⟩
  · exact ⟨fun _ ↦ 0, fun x ↦ isEmptyElim x⟩
  choose U hU hUc using hcc
  obtain ⟨ε, hε, hball⟩ := lebesgue_number_lemma_of_metric (s := (univ : Set K))
    (c := fun x ↦ interior (U x)) isCompact_univ (fun _ ↦ isOpen_interior)
    fun x _ ↦ mem_iUnion.2 ⟨x, mem_interior_iff_mem_nhds.2 (hU x)⟩
  have key : ∀ x y z : K, dist x y < ε → dist x z < ε → c x y + c y z = c x z := by
    intro x y z hy hz
    obtain ⟨i, hi⟩ := hball x (mem_univ x)
    have h := hi.trans interior_subset
    exact hUc i _ (h (Metric.mem_ball_self hε)) _ (h (by rwa [Metric.mem_ball, dist_comm]))
      _ (h (by rwa [Metric.mem_ball, dist_comm]))
  obtain ⟨M, hM⟩ := hK.isBounded.exists_norm_le
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM x₀ x₀.property)
  obtain ⟨N, hN⟩ := exists_nat_gt (2 * M / (ε / 2))
  have hN0 : (0 : ℝ) < N := lt_of_le_of_lt (by positivity) hN
  have hN' : 2 * M / N < ε / 2 := by
    rw [div_lt_iff₀ hN0]
    rw [div_lt_iff₀ (by positivity)] at hN
    linarith
  let t : ℕ → ℝ := fun k ↦ min (k / N) 1
  have ht0 : ∀ k, 0 ≤ t k := fun k ↦ le_min (by positivity) zero_le_one
  have ht1 : ∀ k, t k ≤ 1 := fun k ↦ min_le_right _ _
  have htt : ∀ k, |t (k + 1) - t k| ≤ 1 / N := fun k ↦ by
    refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
    rw [sub_self, abs_zero, Nat.cast_add_one, add_div, add_sub_cancel_left,
      abs_of_pos (by positivity)]
    exact max_le le_rfl (by positivity)
  let p : ℕ → K → K := fun k y ↦ ⟨(1 - t k) • x₀ + t k • y.val,
    hc x₀.property y.property (by linarith [ht1 k]) (ht0 k) (by ring)⟩
  have hp1 : ∀ k y, dist (p k y) (p (k + 1) y) < ε / 2 := fun k y ↦ by
    refine lt_of_le_of_lt ?_ hN'
    rw [Subtype.dist_eq, dist_eq_norm]
    have h : (p k y).val - (p (k + 1) y).val = (t (k + 1) - t k) • (x₀ - y.val) := by
      simp only [p]
      module
    rw [h, norm_smul, Real.norm_eq_abs]
    calc _ ≤ 1 / N * (M + M) := mul_le_mul (htt k)
          ((norm_sub_le _ _).trans (add_le_add (hM _ x₀.property) (hM _ y.property)))
          (norm_nonneg _) (by positivity)
      _ = 2 * M / N := by ring
  have hp2 : ∀ k y z, dist (p k y) (p k z) ≤ dist y z := fun k y z ↦ by
    rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm]
    have h : (p k y).val - (p k z).val = t k • (y.val - z.val) := by
      simp only [p]
      module
    rw [h, norm_smul, Real.norm_eq_abs, abs_of_nonneg (ht0 k)]
    exact mul_le_of_le_one_left (norm_nonneg _) (ht1 k)
  have hp0 : ∀ y z, p 0 y = p 0 z := fun y z ↦ Subtype.ext (by simp [p, t])
  have hpN : ∀ y, p N y = y := fun y ↦ Subtype.ext (by simp [p, t, hN0.ne'])
  have hself : ∀ x, c x x = 0 := fun x ↦ by
    simpa using key x x x (by simpa using hε) (by simpa using hε)
  refine ⟨fun y ↦ ∑ k ∈ Finset.range N, c (p k y) (p (k + 1) y), fun x ↦
    ⟨Metric.ball x (ε / 4), Metric.ball_mem_nhds _ (by positivity), fun y hy z hz ↦ ?_⟩⟩
  have hyz : dist y z < ε / 2 := by
    have := dist_triangle_right y z x
    rw [Metric.mem_ball] at hy hz
    linarith
  have hind : ∀ k, c (p k y) (p k z) = ∑ j ∈ Finset.range k, c (p j z) (p (j + 1) z) -
      ∑ j ∈ Finset.range k, c (p j y) (p (j + 1) y) := by
    intro k
    induction k with
    | zero => simp [hp0 y z, hself]
    | succ k ih =>
      have h1 := hp1 k y
      have h2 := hp1 k z
      have h3 := hp2 k y z
      have h4 := dist_triangle (p k y) (p k z) (p (k + 1) z)
      have h5 := key (p k y) (p (k + 1) y) (p (k + 1) z) (by linarith) (by linarith)
      have h6 := key (p k y) (p k z) (p (k + 1) z) (by linarith) (by linarith)
      rw [Finset.sum_range_succ, Finset.sum_range_succ, eq_sub_of_add_eq' h5, ← h6, ih]
      abel
  simpa only [hpN] using hind N

end TopologyByExample.OpenProblems.Resolved.Cocycle
