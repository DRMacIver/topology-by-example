/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileSumRecursive
public import TopologyByExample.OpenProblems.Resolved.ProfileSumAngles
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Quasi-convex neighborhoods for sums of unweighted circle tests

Take the bipolar of a small neighborhood in the Polish topology. Every
continuous character with chord length bounded by the sum of the two
coordinates' distances stays small on that bipolar. Signed products
give enough such characters to control the whole sum.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SummableTests


@[expose] public noncomputable section

open TopologicalSpace

namespace Gauge

variable (g : Gauge Circle)

/-- Distance from one in the product of the circle and the graph coordinate. -/
def size (x : g.Domain) := len (g.j x) + g.N (g.j x)

theorem size_one : g.size 1 = 0 := by
  simp [size,len_one,N,g.one]

theorem size_cont : Continuous g.size :=
  (continuous_len.comp g.continuous_j).add g.continuous_N

theorem size_basis {U : Set g.Domain} (hU : U ∈ 𝓝 (1 : g.Domain)) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ x, g.size x < ε → x ∈ U := by
  rw [g.emb.nhds_eq_comap] at hU
  obtain ⟨V,hv,hvu⟩ := Filter.mem_comap.mp hU
  obtain ⟨ε,hε,hε'⟩ := Metric.mem_nhds_iff.mp hv
  refine ⟨ε,hε,fun x hx => hvu (hε' ?_)⟩
  have hn : 0 ≤ g.N (g.j x) := tsum_nonneg fun i => g.pos i _
  change dist (g.graph x) (g.graph 1) < ε
  rw [Prod.dist_eq, max_lt_iff]
  have h₁ : g.N (g.j 1) = 0 := by simp [N,g.one]
  change dist (g.j x) (g.j 1) < ε ∧ dist (g.N (g.j x)) (g.N (g.j 1)) < ε
  rw [h₁, Real.dist_eq, sub_zero, abs_of_nonneg hn,map_one, ← len_dist,div_one]
  unfold size at hx
  constructor <;> linarith [len_pos (g.j x)]

/-- Intersect the inverse images of the positive semicircle under characters in the polar. -/
def bipolar (W : Set g.Domain) : Set g.Domain :=
  {p | ∀ χ : g.Domain →* Circle, Continuous χ →
    (∀ y ∈ W, 0 ≤ (χ y : ℂ).re) → 0 ≤ (χ p : ℂ).re}

theorem sub_bipolar (W) : W ⊆ g.bipolar W :=
  fun p hp _ _ h => h p hp

theorem bipolar_fixed (W) : g.bipolar (g.bipolar W) ⊆ g.bipolar W :=
  fun _ hp χ hc h => hp χ hc fun _ hy => hy χ hc h

theorem bipolar_bound {δ : ℝ} (hδ : 0 < δ) :
    ∃ W ∈ 𝓝 (1 : g.Domain), ∀ p ∈ g.bipolar W, ∀ χ : g.Domain →* Circle,
      Continuous χ → (∀ y, len (χ y) ≤ g.size y) → len (χ p) ≤ δ := by
  obtain ⟨m,hm⟩ := detect _ hδ
  have hw : ∀ᶠ x in 𝓝 (1 : g.Domain), g.size x ≤ r m :=
    (g.size_cont.tendsto _).eventually_le_const (by rw [g.size_one]; exact r_pos m)
  refine ⟨_, hw,fun p hp χ hc h => hm _ fun i hi => ?_⟩
  exact hp (χ ^ i) (hc.pow i) fun y hy => small_power ((h y).trans hy) hi

end Gauge

/-- The summability gauge obtained by giving every character weight one. -/
abbrev circleTests (χ : ℕ → ContinuousMonoidHom Circle Circle) :=
  fromChars χ (fun _ => 1) (fun _ => zero_le_one)

variable (χ : ℕ → ContinuousMonoidHom Circle Circle)

theorem coor (i x) : (circleTests χ).q i x = len (χ i x) := one_mul _

theorem orientation (x : Circle) :
    ∃ ψ : ℕ → ContinuousMonoidHom Circle Circle, (∀ i, 0 ≤ (ψ i x : ℂ).im) ∧
      ∀ i y, len (ψ i y) = (circleTests χ).q i y := by
  let ψ (i : ℕ) := if 0 ≤ (χ i x : ℂ).im then χ i else (χ i)⁻¹
  refine ⟨ψ,fun i => ?_,fun i y => ?_⟩
  · unfold ψ
    split
    · assumption
    next h =>
      change 0 ≤ (↑((χ i x)⁻¹) : ℂ).im
      rw [Circle.coe_inv_eq_conj, Complex.conj_im]
      linarith
  rw [coor]
  unfold ψ
  split
  · rfl
  exact len_inv _

theorem small_size (p : (circleTests χ).Domain) {δ : ℝ}
    (hδ' : δ ≤ 1 / 4)
    (h : ∀ f : (circleTests χ).Domain →* Circle, Continuous f →
      (∀ y, len (f y) ≤ (circleTests χ).size y) → len (f p) ≤ δ) :
    (circleTests χ).size p ≤ 5 * δ := by
  let g := circleTests χ
  have ha := h g.j g.continuous_j fun y => le_add_of_nonneg_right
    (show 0 ≤ g.N (g.j y) from tsum_nonneg fun i => g.pos i _)
  obtain ⟨ψ,hψ,he⟩ := orientation χ (g.j p)
  have hs (s : Finset ℕ) : len (∏ i ∈ s, ψ i (g.j p)) ≤ δ := by
    let f : g.Domain →* Circle := {
      toFun y := ∏ i ∈ s, ψ i (g.j y)
      map_one' := by simp
      map_mul' := fun _ _ => by simp [Finset.prod_mul_distrib] }
    refine h f (continuous_finsetProd _ fun i _ => (ψ i).continuous.comp g.continuous_j)
      fun y => ?_
    refine (len_prod (fun i => ψ i (g.j y)) s).trans ?_
    simp_rw [he]
    have hb : ∑ i ∈ s, g.q i (g.j y) ≤ g.N (g.j y) :=
      (g.summ _ (g.mem y)).sum_le_tsum _ (fun i _ => g.pos i _)
    exact hb.trans (le_add_of_nonneg_left (len_pos _))
  have hb : g.N (g.j p) ≤ 4 * δ := by
    apply le_of_tendsto (g.lim _ (g.mem p))
    refine Eventually.of_forall fun n => ?_
    have hh := sum_bound (fun i => ψ i (g.j p)) hψ hδ' hs (Finset.range n)
    simp_rw [he] at hh
    exact hh
  change len (g.j p) + g.N (g.j p) ≤ _
  linarith

open SpmAndArxivSurveys

/-- Every subgroup of the circle given by summability of unweighted chord
lengths of characters is locally quasi-convex Polishable. -/
theorem locally_quasi : IsLocallyQuasiConvexPolishable (circleTests χ).H := by
  let g := circleTests χ
  refine ⟨g.Domain,inferInstance,inferInstance,inferInstance,inferInstance,
    g.j,g.continuous_j,g.inj,g.range_j,fun U ho hu => ?_⟩
  obtain ⟨ε,hε,hε'⟩ := g.size_basis (ho.mem_nhds hu)
  let δ := min (ε / 6) (1 / 4)
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨W,hw,h⟩ := g.bipolar_bound hδ
  refine ⟨g.bipolar W, mem_of_superset hw (g.sub_bipolar W),
    fun p hp => hε' p ?_,fun _ h => g.bipolar_fixed W h⟩
  refine lt_of_le_of_lt (small_size χ p (min_le_right _ _) (h p hp)) ?_
  have : δ ≤ ε / 6 := min_le_left _ _
  linarith

/-- TBE-OP-3309. The circle has a locally quasi-convex Polishable
Fσ subgroup which is not characterized. -/
theorem op3309 : DikranjanImpieriCirclePolishableQuasiConvexNotChar := by
  have : Infinite Circle := by
    by_contra! h
    have hc : IsClopen ({1} : Set Circle) := ⟨isClosed_singleton,isOpen_discrete _⟩
    have hu := hc.eq_univ (singleton_nonempty _)
    have he : (-1 : Circle) ∈ ({1} : Set Circle) := hu.symm ▸ mem_univ _
    have he' : ((-1 : Circle) : ℂ) = (1 : Circle) := congrArg Subtype.val (mem_singleton_iff.mp he)
    norm_num at he'
  obtain ⟨χ,hχ⟩ := tests (fun _ => zero_le_one) (supply_one (X := Circle))
  let g := circleTests χ
  exact ⟨g.H, locally_quasi χ, g.fsigma, g.not_characterized hχ⟩

assert_standard_axioms op3309

end

end TopologyByExample.OpenProblems.Resolved.SummableTests
