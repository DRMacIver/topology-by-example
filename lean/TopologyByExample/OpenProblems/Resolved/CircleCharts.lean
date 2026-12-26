/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CircleLogs
import TopologyByExample.OpenProblems.Resolved.CircleDegrees
import TopologyByExample.OpenProblems.Resolved.DegreeOne
import TopologyByExample.OpenProblems.Resolved.GoodMaps
import Mathlib.Tactic

/-!
# Maps into circle-like continua

Let `P` be a compact connected metric space with an essential map `u` to the circle such that for
each `ε` there is a map of `P` onto the circle, homotopic to `u`, with fibres of diameter less than
`ε`. Let `X` be a compact Hausdorff space in which any two subcontinua which meet are nested. Then
every map of `X` to the circle is close to the composition of a map of `X` to `P` and one of these
charts. The map can be prescribed on a subcontinuum on which it is essential.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CircleCharts

open CircleLogs GoodMaps

variable {P : Type} [MetricSpace P]

/-- A map onto the circle which is homotopic to `u` and has small fibres. -/
public structure IsChart (u : P → Circle) (ε : ℝ) (ψ : P → Circle) : Prop where
  /-- The chart is continuous. -/
  cont : Continuous ψ
  /-- The chart is onto. -/
  surj : Surjective ψ
  /-- The fibres are small. -/
  fibre : ∀ x y, ψ x = ψ y → dist x y < ε
  /-- The chart is homotopic to `u`. -/
  homotopic : ∃ s : P → ℝ, Continuous s ∧ ∀ x, ψ x = u x * Circle.exp (s x)

public theorem IsChart.inessential_iff {u : P → Circle} {ε : ℝ} {ψ : P → Circle} (h : IsChart u ε ψ)
    {A : Type*} [TopologicalSpace A] {j : A → P} (hj : Continuous j) :
    Inessential (fun a ↦ ψ (j a)) ↔ Inessential fun a ↦ u (j a) := by
  obtain ⟨s, hs, h1⟩ := h.homotopic
  constructor <;> intro h2
  · refine h2.congr (s := fun a ↦ -s (j a)) (by fun_prop) fun a ↦ ?_
    rw [h1, Circle.exp_neg, mul_inv_cancel_right]
  · exact h2.congr (s := fun a ↦ s (j a)) (by fun_prop) fun a ↦ h1 _

variable [CompactSpace P]

/-- A chart is close to a composition of a good map with a finer chart. -/
theorem exists_good [PreconnectedSpace P] {u : P → Circle} (hu : ¬ Inessential u) {ε' : ℝ}
    {φ : P → Circle} (hφ : IsChart u ε' φ) {r : ℝ} (hr : 0 < r) : ∃ ε : ℝ, 0 < ε ∧
      ∀ ψ, IsChart u ε ψ → ∃ g, Good g ∧ ∀ x, dist (φ x) (g (ψ x)) ≤ r := by
  obtain ⟨ε, hε, h⟩ := exists_factor hφ.cont (lt_min hr (by norm_num : (0 : ℝ) < 1 / 2))
  refine ⟨ε, hε, fun ψ hψ ↦ ?_⟩
  obtain ⟨g, hg, h1⟩ := h ψ hψ.cont hψ.surj hψ.fibre
  obtain ⟨d, p, hp, h2⟩ := exists_form hg
  obtain ⟨s, hs, h3, -⟩ := exists_log hφ.cont (hg.comp hψ.cont) fun x ↦
    (h1 x).trans_lt ((min_le_right _ _).trans_lt (by norm_num))
  obtain ⟨s₁, hs₁, h4⟩ := hφ.homotopic
  obtain ⟨s₂, hs₂, h5⟩ := hψ.homotopic
  have hc := hψ.cont
  have hd : d - 1 = 0 := by
    by_contra hd
    refine hu ((hψ.inessential_iff continuous_id).1 (Inessential.of_zpow hc hd
      ⟨fun x ↦ s₁ x - s₂ x - p (ψ x) - s x, by fun_prop, fun x ↦ ?_⟩))
    have h6 : φ x = ψ x ^ d * Circle.exp (p (ψ x)) * Circle.exp (s x) := by rw [h3, comp_apply, h2]
    have h7 : φ x = ψ x * Circle.exp (s₁ x - s₂ x) := by
      rw [h4, h5, Circle.exp_sub, mul_assoc, mul_div_cancel]
    change ψ x ^ (d - 1) = _
    rw [Circle.exp_sub _ (s x), Circle.exp_sub _ (p (ψ x)), zpow_sub_one]
    rw [h6] at h7
    rw [eq_div_iff_mul_eq', eq_div_iff_mul_eq']
    calc _ = (ψ x ^ d * Circle.exp (p (ψ x)) * Circle.exp (s x)) * (ψ x)⁻¹ := by
          simp only [mul_assoc, mul_comm, mul_left_comm]
      _ = _ := by rw [h7, mul_comm (ψ x), mul_inv_cancel_right]
  refine ⟨g, DegOne.good ⟨p, hp, fun z ↦ ?_⟩, fun x ↦ (h1 x).trans (min_le_left _ _)⟩
  rw [h2, sub_eq_zero.1 hd, zpow_one]

/-- Close values of a map with small fibres belong to close points. -/
theorem exists_radius {ψ : P → Circle} (hψ : Continuous ψ) {ε : ℝ}
    (h : ∀ x y, ψ x = ψ y → dist x y < ε) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ x y, dist (ψ x) (ψ y) ≤ ρ → dist x y < ε := by
  let B : Set (P × P) := {z | ε ≤ dist z.1 z.2}
  have hB : IsCompact B := (isClosed_le continuous_const continuous_dist).isCompact
  rcases B.eq_empty_or_nonempty with hBe | hBe
  · refine ⟨1, one_pos, fun x y _ ↦ not_le.1 fun h1 ↦ ?_⟩
    exact (hBe ▸ (show (x, y) ∈ B from h1) : (x, y) ∈ (∅ : Set (P × P))).elim
  · obtain ⟨z, hz, hzm⟩ := hB.exists_isMinOn hBe
      (f := fun z ↦ dist (ψ z.1) (ψ z.2)) (by fun_prop)
    have h0 : 0 < dist (ψ z.1) (ψ z.2) := dist_pos.2 fun h1 ↦ (h _ _ h1).not_ge hz
    refine ⟨_, half_pos h0, fun x y hxy ↦ not_le.1 fun h1 ↦ ?_⟩
    have h2 : dist (ψ z.1) (ψ z.2) ≤ dist (ψ x) (ψ y) := hzm (show (x, y) ∈ B from h1)
    linarith

variable {X C : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologicalSpace C]

/-- A chart, a map of the other space to the circle, and a tolerance. -/
structure State (u : P → Circle) (e : C → X) (j : C → P) where
  /-- The size of the fibres. -/
  size : ℝ
  /-- The chart. -/
  φ : P → Circle
  /-- The map of the other space. -/
  f : X → Circle
  /-- The tolerance. -/
  r : ℝ
  /-- The chart is a chart. -/
  chart : IsChart u size φ
  /-- The map is continuous. -/
  cont : Continuous f
  /-- The values on the subcontinuum. -/
  ext : ∀ c, f (e c) = φ (j c)
  /-- The tolerance is positive. -/
  pos : 0 < r

/-- The inductive step. -/
theorem State.exists_next [PreconnectedSpace P] [PreconnectedSpace C] (hN : HasNestedSubcontinua X)
    {u : P → Circle} (hu : ¬ Inessential u) (hP : ∀ ε, 0 < ε → ∃ ψ, IsChart u ε ψ) {e : C → X}
    (he : IsClosedEmbedding e) {j : C → P} (hj : Continuous j)
    (hC : IsEmpty C ∨ ¬ Inessential fun c ↦ u (j c)) (s : State u e j) {ε : ℝ} (hε : 0 < ε) :
    ∃ s' : State u e j, (∀ p x, dist (s'.φ p) (s'.f x) ≤ s'.r → dist (s.φ p) (s.f x) ≤ s.r) ∧
      ∀ p q, dist (s'.φ p) (s'.φ q) ≤ 3 * s'.r → dist p q < ε := by
  obtain ⟨r, hr, hr1, hrs⟩ : ∃ r : ℝ, 0 < r ∧ r < 1 ∧ 5 * r ≤ s.r :=
    ⟨min (1 / 2) (s.r / 5), lt_min (by norm_num) (by linarith [s.pos]),
      (min_le_left _ _).trans_lt (by norm_num), by linarith [min_le_right (1 / 2) (s.r / 5)]⟩
  obtain ⟨ε₁, hε₁, h1⟩ := exists_good hu s.chart hr
  obtain ⟨ψ, hψ⟩ := hP (min ε₁ ε) (lt_min hε₁ hε)
  obtain ⟨g, hg, hgφ⟩ := h1 ψ ⟨hψ.cont, hψ.surj,
    fun x y h ↦ (hψ.fibre x y h).trans_le (min_le_left _ _), hψ.homotopic⟩
  have hψc := hψ.cont
  obtain ⟨h, hh, hhe, hhf⟩ := hg.exists_lift hr hr.le hr1 hN he (π := fun c ↦ ψ (j c)) s.cont
    (by fun_prop) (hC.imp_right fun h ↦ by rwa [hψ.inessential_iff hj]) fun c ↦ by
      rw [s.ext, dist_comm]
      exact hgφ _
  obtain ⟨ρ, hρ, hψρ⟩ := exists_radius hψ.cont fun x y h ↦
    (hψ.fibre x y h).trans_le (min_le_right _ _)
  obtain ⟨δ, hδ, hgδ⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hg.1.continuous) r hr
  refine ⟨⟨_, ψ, h, min (ρ / 3) (δ / 2), hψ, hh, hhe, by positivity⟩, fun p x hpx ↦ ?_,
    fun p q hpq ↦ hψρ p q (hpq.trans ?_)⟩
  · have h2 := (hgδ (hpx.trans_lt ((min_le_right _ _).trans_lt (half_lt_self hδ)))).le
    calc dist (s.φ p) (s.f x)
        ≤ dist (s.φ p) (g (ψ p)) + dist (g (ψ p)) (g (h x)) + dist (g (h x)) (s.f x) :=
          dist_triangle4 _ _ _ _
      _ ≤ r + r + (r + 2 * r) := add_le_add (add_le_add (hgφ p) h2) (hhf x)
      _ ≤ s.r := by linarith
  · change 3 * min (ρ / 3) _ ≤ ρ
    linarith [min_le_left (ρ / 3) (δ / 2)]

/-- Maps to the circle lift approximately to maps into the continuum with the charts. -/
public theorem exists_map [PreconnectedSpace P] [PreconnectedSpace C]
    (hN : HasNestedSubcontinua X) {u : P → Circle} (hu : ¬ Inessential u)
    (hP : ∀ ε, 0 < ε → ∃ ψ, IsChart u ε ψ) {e : C → X} (he : IsClosedEmbedding e) {j : C → P}
    (hj : Continuous j) (hC : IsEmpty C ∨ ¬ Inessential fun c ↦ u (j c)) {ε₀ : ℝ} {φ : P → Circle}
    (hφ : IsChart u ε₀ φ) {f : X → Circle} (hf : Continuous f) (hfe : ∀ c, f (e c) = φ (j c))
    {r₀ : ℝ} (hr₀ : 0 < r₀) :
    ∃ r : X → P, Continuous r ∧ (∀ c, r (e c) = j c) ∧ ∀ x, dist (φ (r x)) (f x) ≤ r₀ := by
  let s₀ : State u e j := ⟨ε₀, φ, f, r₀, hφ, hf, hfe, hr₀⟩
  choose next h1 h2 using fun (n : ℕ) (s : State u e j) ↦
    s.exists_next hN hu hP he hj hC (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
  let s : ℕ → State u e j := fun n ↦ Nat.rec s₀ (fun n s ↦ next n s) n
  have hs1 : ∀ n p x, dist ((s (n + 1)).φ p) ((s (n + 1)).f x) ≤ (s (n + 1)).r →
      dist ((s n).φ p) ((s n).f x) ≤ (s n).r := fun n ↦ h1 n (s n)
  have hs2 : ∀ n p q, dist ((s (n + 1)).φ p) ((s (n + 1)).φ q) ≤ 3 * (s (n + 1)).r →
      dist p q < 1 / ((n : ℝ) + 1) := fun n ↦ h2 n (s n)
  have hex : ∀ x, (⋂ n, {p | dist ((s n).φ p) ((s n).f x) ≤ (s n).r}).Nonempty := fun x ↦ by
    have hcl : ∀ n, IsClosed {p | dist ((s n).φ p) ((s n).f x) ≤ (s n).r} := fun n ↦
      isClosed_le ((s n).chart.cont.dist continuous_const) continuous_const
    refine IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed _
      (fun n p hp ↦ hs1 n p x hp) (fun n ↦ ?_) (hcl 0).isCompact hcl
    obtain ⟨p, hp⟩ := (s n).chart.surj ((s n).f x)
    exact ⟨p, by rw [mem_ofPred_eq, hp, dist_self]; exact (s n).pos.le⟩
  choose r hr using hex
  have hr' : ∀ x n, dist ((s n).φ (r x)) ((s n).f x) ≤ (s n).r := fun x n ↦ mem_iInter.1 (hr x) n
  refine ⟨r, continuous_iff_continuousAt.2 fun x ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_, fun c ↦ ?_,
    fun x ↦ hr' x 0⟩
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    have hnhds : {y | dist ((s (n + 1)).f y) ((s (n + 1)).f x) < (s (n + 1)).r} ∈ 𝓝 x :=
      (isOpen_lt ((s (n + 1)).cont.dist continuous_const) continuous_const).mem_nhds (by
        rw [mem_ofPred_eq, dist_self]
        exact (s (n + 1)).pos)
    filter_upwards [hnhds] with y hy
    refine (hs2 n _ _ ?_).trans hn
    have h3 := hr' x (n + 1)
    have h4 := hr' y (n + 1)
    have h5 : dist ((s (n + 1)).f y) ((s (n + 1)).f x) < _ := hy
    rw [dist_comm] at h3
    refine (dist_triangle4 _ ((s (n + 1)).f y) ((s (n + 1)).f x) _).trans ?_
    linarith
  · refine eq_of_forall_dist_le fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ((hs2 n _ _ ?_).trans hn).le
    have h3 := hr' (e c) (n + 1)
    rw [(s (n + 1)).ext] at h3
    linarith [(s (n + 1)).pos]

end TopologyByExample.OpenProblems.Resolved.CircleCharts
