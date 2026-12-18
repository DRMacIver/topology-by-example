/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.Theorems.Consolidated.GeneralLayer023
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit1MobiOrderedCpMauldin`

Consolidated from 14 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1315.lean
section _Consolidated_001

/-!
# A compact zero-dimensional partial two-point set that lies in no two-point set

We disprove `Opit1MobiOrderedCpMauldin.MauldinZeroDimPartialTwoPointSetExtendable`, Mauldin's
question whether every zero-dimensional subset of the plane meeting each line in at most two
points extends to a set meeting each line in exactly two points. The counterexample is compact,
so it also settles the compact version (`compact_counterexample`, used for TBE-OP-2157).

This is a result of J. J. Dijkstra and J. van Mill, *Two point set extensions — a
counterexample*, Proc. Amer. Math. Soc. 125 (1997). Their set is a Cantor set of large measure on
a circle: every point far from the circle lies on a line through two of its points. We use the
image of their picture under the projective map `(u, v) ↦ (u / v, 1 / v)`, which sends the line
`y = 0` to infinity, so that the lines through a point of `y = 0` become a parallel class and the
measure count needs only translations and reflections.

## Construction

* `gamma t = (cos t / (2 + sin t), 1 / (2 + sin t))` parametrizes the ellipse
  `x ^ 2 + 3 y ^ 2 - 4 y + 1 = 0`, which meets each line in at most two points.
* `K` is `[-3, 3]` with a ball of radius `(1 / 2) ^ n / 4` removed around the `n`-th rational:
  compact, without rational points (hence zero-dimensional), with complement of measure at most `1`.
* The point `(x₀, 0)` lies on the line through `gamma α` and `gamma β` as soon as
  `α + β = 2 * arctan (-x₀)`, and for every `c ∈ (-π, π)` there are `α ≠ c - α` in `K` with
  `c - α ∈ K` (`exists_pair`), because `K` and `c - K` fill most of an interval of length `14 / 5`.
* `C = gamma '' K`. If a two-point set `M` contains `C`, it meets the line `y = 0` in a point `p`,
  and the line through `p` and two points of `C` contains three points of `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Metric MeasureTheory Real
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1315

/-! ### Zero-dimensionality -/

/-- `SmallInductiveDimLe 0` is invariant under homeomorphisms. -/
theorem smallInductiveDimLe_zero_of_homeomorph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (h : SmallInductiveDimLe 0 X) : SmallInductiveDimLe 0 Y := by
  intro y U hU hy
  obtain ⟨V, hVo, hxV, hVU, hVf⟩ :=
    h (e.symm y) (e ⁻¹' U) (hU.preimage e.continuous) (by simpa using hy)
  refine ⟨e.symm ⁻¹' V, hVo.preimage e.symm.continuous, hxV, fun z hz => ?_, ?_⟩
  · simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hVU hz
  · rw [← e.symm.preimage_frontier, hVf, preimage_empty]

/-- A subset of `ℝ` without rational points is zero-dimensional. -/
theorem smallInductiveDimLe_zero_of_forall_ne_rat (S : Set ℝ)
    (hS : ∀ x ∈ S, ∀ r : ℚ, x ≠ r) : SmallInductiveDimLe 0 S := by
  intro x U hU hx
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW x hx
  obtain ⟨p, hp₁, hp₂⟩ := exists_rat_btwn (show (x : ℝ) - ε < x by linarith)
  obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn (show (x : ℝ) < x + ε by linarith)
  have hIoo : ((↑) : S → ℝ) ⁻¹' Ioo (p : ℝ) q = ((↑) : S → ℝ) ⁻¹' Icc (p : ℝ) q := by
    ext k
    simp only [mem_preimage, mem_Ioo, mem_Icc]
    refine ⟨fun h => ⟨h.1.le, h.2.le⟩, fun h => ⟨lt_of_le_of_ne h.1 ?_, lt_of_le_of_ne h.2 ?_⟩⟩
    · exact fun e => hS k k.property p e.symm
    · exact hS k k.property q
  refine ⟨((↑) : S → ℝ) ⁻¹' Ioo (p : ℝ) q, isOpen_Ioo.preimage continuous_subtypeVal,
    ⟨hp₂, hq₁⟩, fun k hk => hball ?_, ?_⟩
  · rw [mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hk.1], by linarith [hk.2]⟩
  · refine isClopen_iff_frontier_eq_empty.1 ⟨?_, isOpen_Ioo.preimage continuous_subtypeVal⟩
    rw [hIoo]
    exact isClosed_Icc.preimage continuous_subtypeVal

/-! ### The compact set `K` -/

/-- An enumeration of the rationals, as real numbers. -/
def ratSeq (n : ℕ) : ℝ := ((exists_surjective_nat ℚ).choose n : ℚ)

/-- Every rational number occurs in `ratSeq`. -/
theorem exists_ratSeq_eq (r : ℚ) : ∃ n, ratSeq n = r := by
  obtain ⟨n, hn⟩ := (exists_surjective_nat ℚ).choose_spec r
  exact ⟨n, by rw [ratSeq, hn]⟩

/-- The radius of the ball removed around the `n`-th rational. -/
def rad (n : ℕ) : ℝ := (1 / 2) ^ n / 4

/-- The removed radii are positive. -/
theorem rad_pos (n : ℕ) : 0 < rad n := by unfold rad; positivity

/-- Countably many balls of radii `rad n` have total measure at most `1`. -/
theorem volume_iUnion_ball_le (z : ℕ → ℝ) : volume (⋃ n, ball (z n) (rad n)) ≤ 1 := by
  calc volume (⋃ n, ball (z n) (rad n)) ≤ ∑' n, volume (ball (z n) (rad n)) :=
        measure_iUnion_le _
    _ = ∑' n, ENNReal.ofReal ((1 / 2 : ℝ) ^ n / 2) := by
        congr 1; ext n; rw [Real.volume_ball, rad]; congr 1; ring
    _ = ENNReal.ofReal (∑' n, (1 / 2 : ℝ) ^ n / 2) :=
        (ENNReal.ofReal_tsum_of_nonneg (fun n => by positivity)
          (summable_geometric_two.div_const 2)).symm
    _ = 1 := by rw [tsum_div_const, tsum_geometric_two]; norm_num

/-- The open set removed from `[-3, 3]`. -/
def removed : Set ℝ := ⋃ n, ball (ratSeq n) (rad n)

/-- The compact set `K`: `[-3, 3]` minus small balls around all rationals. -/
def K : Set ℝ := Icc (-3) 3 \ removed

/-- `K` is compact. -/
theorem isCompact_K : IsCompact K :=
  isCompact_Icc.diff (isOpen_iUnion fun _ => isOpen_ball)

/-- `K` contains no rational number. -/
theorem K_ne_rat : ∀ x ∈ K, ∀ r : ℚ, x ≠ r := by
  rintro x ⟨-, hx⟩ r rfl
  obtain ⟨n, h⟩ := exists_ratSeq_eq r
  refine hx (mem_iUnion.2 ⟨n, ?_⟩)
  rw [mem_ball, h, dist_self]
  exact rad_pos _

/-- For every `c ∈ (-π, π)` there are distinct `α` and `c - α` in `K`. -/
theorem exists_pair (c : ℝ) (hc₁ : -π < c) (hc₂ : c < π) :
    ∃ α ∈ K, c - α ∈ K ∧ α ≠ c - α := by
  by_contra! h
  have hpi := Real.pi_lt_d2
  set J := Icc (c / 2 - 7 / 5) (c / 2 + 7 / 5)
  have hJ : ∀ α ∈ J, α ∈ Icc (-3 : ℝ) 3 ∧ c - α ∈ Icc (-3 : ℝ) 3 := by
    rintro α ⟨h₁, h₂⟩
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> norm_num at hpi <;> linarith
  have hsub : J ⊆ ({c / 2} ∪ removed) ∪ ⋃ n, ball (c - ratSeq n) (rad n) := by
    intro α hα
    by_contra hn
    simp only [mem_union, mem_singleton_iff, not_or] at hn
    obtain ⟨⟨hne, hB⟩, hB'⟩ := hn
    have hcα : c - α ∉ removed := by
      intro hm
      obtain ⟨n, hn⟩ := mem_iUnion.1 hm
      refine hB' (mem_iUnion.2 ⟨n, ?_⟩)
      rw [mem_ball, Real.dist_eq] at hn ⊢
      rw [show α - (c - ratSeq n) = -(c - α - ratSeq n) by ring, abs_neg]
      exact hn
    have := h α ⟨(hJ α hα).1, hB⟩ ⟨(hJ α hα).2, hcα⟩
    exact hne (by linarith)
  have hvol := measure_mono (μ := volume) hsub
  rw [Real.volume_Icc] at hvol
  have hle : volume (({c / 2} ∪ removed) ∪ ⋃ n, ball (c - ratSeq n) (rad n)) ≤ 2 := by
    calc _ ≤ volume ({c / 2} ∪ removed) + volume (⋃ n, ball (c - ratSeq n) (rad n)) :=
          measure_union_le _ _
      _ ≤ (volume ({c / 2} : Set ℝ) + volume removed) + 1 :=
          add_le_add (measure_union_le _ _) (volume_iUnion_ball_le _)
      _ ≤ (0 + 1) + 1 := by
          rw [Real.volume_singleton]
          exact add_le_add (add_le_add le_rfl (volume_iUnion_ball_le _)) le_rfl
      _ = 2 := by norm_num
  have := hvol.trans hle
  rw [show (2 : ENNReal) = ENNReal.ofReal 2 by norm_num,
    ENNReal.ofReal_le_ofReal_iff (by norm_num)] at this
  linarith

/-! ### The ellipse -/

/-- A parametrization of the ellipse `x ^ 2 + 3 y ^ 2 - 4 y + 1 = 0`. -/
def gamma (t : ℝ) : ℝ × ℝ := (cos t / (2 + sin t), 1 / (2 + sin t))

/-- The denominator of `gamma` is positive. -/
theorem two_add_sin_pos (t : ℝ) : 0 < 2 + sin t := by linarith [neg_one_le_sin t]

/-- `gamma` is continuous. -/
theorem continuous_gamma : Continuous gamma :=
  (continuous_cos.div (continuous_const.add continuous_sin) fun t =>
      (two_add_sin_pos t).ne').prodMk
    (continuous_const.div (continuous_const.add continuous_sin) fun t => (two_add_sin_pos t).ne')

/-- The points of the ellipse lie strictly above the line `y = 0`. -/
theorem gamma_snd_pos (t : ℝ) : 0 < (gamma t).2 := by
  simp only [gamma]; exact one_div_pos.2 (two_add_sin_pos t)

/-- `gamma` takes values on the ellipse `x ^ 2 + 3 y ^ 2 - 4 y + 1 = 0`. -/
theorem gamma_mem_ellipse (t : ℝ) :
    (gamma t).1 ^ 2 + 3 * (gamma t).2 ^ 2 - 4 * (gamma t).2 + 1 = 0 := by
  have h := (two_add_sin_pos t).ne'
  simp only [gamma]
  field_simp
  linear_combination sin_sq_add_cos_sq t

/-- `gamma` is injective on `[-3, 3]`, an interval shorter than `2 * π`. -/
theorem gamma_injOn : InjOn gamma (Icc (-3) 3) := by
  intro s hs t ht hst
  have h1 := congrArg Prod.snd hst
  have h2 := congrArg Prod.fst hst
  have hs' := (two_add_sin_pos s).ne'
  have ht' := (two_add_sin_pos t).ne'
  simp only [gamma] at h1 h2
  have hsin : sin s = sin t := by
    field_simp at h1; linarith
  rw [hsin] at h2
  have hcos : cos s = cos t := by
    field_simp at h2; linarith
  have hc : cos (s - t) = 1 := by
    rw [cos_sub, hsin, hcos]; linear_combination sin_sq_add_cos_sq t
  have hpi := Real.pi_gt_three
  have := (cos_eq_one_iff_of_lt_of_lt (x := s - t) (by linarith [hs.1, ht.2])
    (by linarith [hs.2, ht.1])).1 hc
  linarith

/-- A point of the ellipse at parameter `t` lies on the line
`cos σ * x - (2 * sin σ + δ) * y = - sin σ` whenever `cos (t - σ) = δ`. -/
theorem gamma_mem_line (σ t δ : ℝ) (h : cos (t - σ) = δ) :
    cos σ * (gamma t).1 + -(2 * sin σ + δ) * (gamma t).2 = -sin σ := by
  have ht := (two_add_sin_pos t).ne'
  rw [← h, cos_sub]
  simp only [gamma]
  field_simp
  ring

/-- A quadratic polynomial with nonzero leading coefficient has no three distinct roots. -/
theorem quadratic_three_roots {A B C x y z : ℝ} (hA : A ≠ 0) (hxy : x ≠ y) (hxz : x ≠ z)
    (hyz : y ≠ z) (hx : A * x ^ 2 + B * x + C = 0) (hy : A * y ^ 2 + B * y + C = 0)
    (hz : A * z ^ 2 + B * z + C = 0) : False := by
  have h1 : A * (x + y) + B = 0 := by
    have : (x - y) * (A * (x + y) + B) = 0 := by linear_combination hx - hy
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hxy)
  have h2 : A * (x + z) + B = 0 := by
    have : (x - z) * (A * (x + z) + B) = 0 := by linear_combination hx - hz
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hxz)
  have : A * (y - z) = 0 := by linear_combination h1 - h2
  exact (mul_eq_zero.1 this).elim hA (sub_ne_zero.2 hyz)

/-- A line meets the ellipse `x ^ 2 + 3 y ^ 2 - 4 y + 1 = 0` in at most two points. -/
theorem ellipse_line {a b c : ℝ} (hab : a ≠ 0 ∨ b ≠ 0) {p q r : ℝ × ℝ}
    (hp : p.1 ^ 2 + 3 * p.2 ^ 2 - 4 * p.2 + 1 = 0) (hq : q.1 ^ 2 + 3 * q.2 ^ 2 - 4 * q.2 + 1 = 0)
    (hr : r.1 ^ 2 + 3 * r.2 ^ 2 - 4 * r.2 + 1 = 0) (hpl : a * p.1 + b * p.2 = c)
    (hql : a * q.1 + b * q.2 = c) (hrl : a * r.1 + b * r.2 = c) :
    p = q ∨ p = r ∨ q = r := by
  by_contra! hne
  obtain ⟨hpq, hpr, hqr⟩ := hne
  by_cases hb : b = 0
  · have ha : a ≠ 0 := hab.resolve_right (not_not.2 hb)
    subst hb
    have hpx : p.1 = c / a := by field_simp; linarith
    have hqx : q.1 = c / a := by field_simp; linarith
    have hrx : r.1 = c / a := by field_simp; linarith
    have ne2 : ∀ {u v : ℝ × ℝ}, u ≠ v → u.1 = c / a → v.1 = c / a → u.2 ≠ v.2 :=
      fun huv hu hv h2 => huv (Prod.ext (hu.trans hv.symm) h2)
    refine quadratic_three_roots (A := 3) (B := -4) (C := (c / a) ^ 2 + 1) (by norm_num)
      (ne2 hpq hpx hqx) (ne2 hpr hpx hrx) (ne2 hqr hqx hrx) ?_ ?_ ?_
    · rw [hpx] at hp; linear_combination hp
    · rw [hqx] at hq; linear_combination hq
    · rw [hrx] at hr; linear_combination hr
  · have ne1 : ∀ {u v : ℝ × ℝ}, u ≠ v → a * u.1 + b * u.2 = c → a * v.1 + b * v.2 = c →
        u.1 ≠ v.1 := by
      intro u v huv hu hv h1
      refine huv (Prod.ext h1 ?_)
      have : b * (u.2 - v.2) = 0 := by rw [h1] at hu; linear_combination hu - hv
      exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left hb)
    have key : ∀ {u : ℝ × ℝ}, u.1 ^ 2 + 3 * u.2 ^ 2 - 4 * u.2 + 1 = 0 →
        a * u.1 + b * u.2 = c →
        (b ^ 2 + 3 * a ^ 2) * u.1 ^ 2 + (4 * a * b - 6 * a * c) * u.1 +
          (3 * c ^ 2 - 4 * b * c + b ^ 2) = 0 := by
      intro u hu hl
      linear_combination b ^ 2 * hu + (4 * b - 3 * (b * u.2 + c - a * u.1)) * hl
    exact quadratic_three_roots (by positivity) (ne1 hpq hpl hql) (ne1 hpr hpl hrl)
      (ne1 hqr hql hrl) (key hp hpl) (key hq hql) (key hr hrl)

/-! ### The counterexample -/

/-- The counterexample `C`: the image of `K` on the ellipse. -/
def C : Set (ℝ × ℝ) := gamma '' K

/-- `C` is compact. -/
theorem isCompact_C : IsCompact C := isCompact_K.image continuous_gamma

/-- `C` meets every line in at most two points. -/
theorem isPartialTwoPointSet_C : IsPartialTwoPointSet C := by
  rintro L ⟨a, b, c, hab, rfl⟩ p q r ⟨⟨s, -, rfl⟩, hp⟩ ⟨⟨t, -, rfl⟩, hq⟩ ⟨⟨u, -, rfl⟩, hr⟩
  exact ellipse_line hab (gamma_mem_ellipse s) (gamma_mem_ellipse t) (gamma_mem_ellipse u) hp hq hr

/-- `C` is zero-dimensional, being homeomorphic to `K`. -/
theorem smallInductiveDimLe_zero_C : SmallInductiveDimLe 0 ↥C := by
  have hK : CompactSpace K := isCompact_iff_compactSpace.1 isCompact_K
  let f : K ≃ C := Equiv.Set.imageOfInjOn gamma K
    (gamma_injOn.mono fun _ hx => hx.1)
  have hf : Continuous f :=
    (continuous_gamma.comp continuous_subtypeVal).subtype_mk _
  exact smallInductiveDimLe_zero_of_homeomorph (hf.homeoOfEquivCompactToT2)
    (smallInductiveDimLe_zero_of_forall_ne_rat K K_ne_rat)

/-- Every point of the line `y = 0` lies on a line through two distinct points of `C`. -/
theorem exists_secant (x₀ : ℝ) : ∃ L : Set (ℝ × ℝ), IsStraightLine L ∧ (x₀, 0) ∈ L ∧
    ∃ z ∈ C, ∃ w ∈ C, z ≠ w ∧ z ∈ L ∧ w ∈ L := by
  obtain ⟨σ, hσ⟩ : ∃ σ, σ = arctan (-x₀) := ⟨_, rfl⟩
  have hcos : 0 < cos σ := hσ ▸ cos_arctan_pos (-x₀)
  have hsin : sin σ = -x₀ * cos σ := by
    have ht : tan σ = -x₀ := hσ ▸ tan_arctan (-x₀)
    rw [tan_eq_sin_div_cos, div_eq_iff hcos.ne'] at ht
    exact ht
  obtain ⟨α, hα, hβ, hne⟩ := exists_pair (2 * σ)
    (by linarith [hσ ▸ neg_pi_div_two_lt_arctan (-x₀)])
    (by linarith [hσ ▸ arctan_lt_pi_div_two (-x₀)])
  refine ⟨{z | cos σ * z.1 + -(2 * sin σ + cos (α - σ)) * z.2 = -sin σ},
    ⟨_, _, _, Or.inl hcos.ne', rfl⟩, ?_, gamma α, ⟨α, hα, rfl⟩, gamma (2 * σ - α),
    ⟨_, hβ, rfl⟩, fun h => hne (gamma_injOn hα.1 hβ.1 h), gamma_mem_line σ α _ rfl,
    gamma_mem_line σ _ _ ?_⟩
  · simp only [mem_ofPred_eq]; rw [hsin]; ring
  · rw [show 2 * σ - α - σ = -(α - σ) by ring, cos_neg]

/-- A compact zero-dimensional partial two-point set contained in no two-point set. -/
theorem compact_counterexample : ∃ P : Set (ℝ × ℝ), IsCompact P ∧ IsPartialTwoPointSet P ∧
    SmallInductiveDimLe 0 ↥P ∧ ∀ M : Set (ℝ × ℝ), P ⊆ M → ¬ IsTwoPointSet M := by
  refine ⟨C, isCompact_C, isPartialTwoPointSet_C, smallInductiveDimLe_zero_C, fun M hCM hM => ?_⟩
  obtain ⟨p, q, -, hpq⟩ := hM {z | 0 * z.1 + 1 * z.2 = 0} ⟨0, 1, 0, Or.inr one_ne_zero, rfl⟩
  have hp : p ∈ M ∩ {z | 0 * z.1 + 1 * z.2 = 0} := by rw [hpq]; exact Or.inl rfl
  have hp2 : p.2 = 0 := by simpa only [zero_mul, one_mul, zero_add, mem_ofPred_eq] using hp.2
  obtain ⟨L, hL, hpL, z, hz, w, hw, hzw, hzL, hwL⟩ := exists_secant p.1
  obtain ⟨p', q', -, hL'⟩ := hM L hL
  have hpL' : p ∈ M ∩ L := ⟨hp.1, by convert hpL using 1; exact Prod.ext rfl hp2⟩
  have hzL' : z ∈ M ∩ L := ⟨hCM hz, hzL⟩
  have hwL' : w ∈ M ∩ L := ⟨hCM hw, hwL⟩
  have hC2 : ∀ y ∈ C, p ≠ y := by
    rintro _ ⟨t, -, rfl⟩ h
    have := gamma_snd_pos t
    rw [← h, hp2] at this
    exact lt_irrefl _ this
  rw [hL'] at hpL' hzL' hwL'
  have key : ∀ a b c : ℝ × ℝ, a ∈ ({p', q'} : Set (ℝ × ℝ)) → b ∈ ({p', q'} : Set (ℝ × ℝ)) →
      c ∈ ({p', q'} : Set (ℝ × ℝ)) → a = b ∨ a = c ∨ b = c := by
    rintro a b c (rfl | rfl) (rfl | rfl) (rfl | rfl) <;> simp
  rcases key p z w hpL' hzL' hwL' with h | h | h
  · exact hC2 z hz h
  · exact hC2 w hw h
  · exact hzw h

/-- Mauldin's question has a negative answer: some zero-dimensional partial two-point set in the
plane lies in no two-point set. -/
theorem disproved : ¬ MauldinZeroDimPartialTwoPointSetExtendable := by
  intro h
  obtain ⟨P, -, hP, hdim, hM⟩ := compact_counterexample
  obtain ⟨M, hPM, hM2⟩ := h P hP hdim
  exact hM M hPM hM2

end TopologyByExample.OpenProblems.Solutions.TbeOp1315

end
end _Consolidated_001

-- Source: TbeOp1750/Tests.lean
section _Consolidated_002

/-!
# Finite tests of binary Bernoulli streams

A finite binary decision tree reads one bit at a time. Its recursive Bernoulli mass agrees
with the finite sums in the catalogue and depends only on the accepted clopen set.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

/-- An infinite binary stream. -/
abbrev Stream := ℕ → Bool

/-- A finite word of length n. -/
abbrev Word (n : ℕ) := Fin n → Bool

/-- The initial word of a stream. -/
def initial (n : ℕ) (x : Stream) : Word n := fun i ↦ x i.val

/-- Pad a finite word with false bits. -/
def extend {n : ℕ} (w : Word n) (i : ℕ) : Bool := if hi : i < n then w ⟨i, hi⟩ else false

/-- Extending a word recovers that word as its initial segment. -/
@[simp] theorem prefix_extend {n : ℕ} (w : Word n) : initial n (extend w) = w := by
  funext i
  simp only [initial, extend, i.isLt, ↓reduceDIte, Fin.eta]

/-- Adjoin a first bit to a stream. -/
def cons (b : Bool) (x : Stream) : Stream
  | 0 => b
  | n + 1 => x n

/-- Drop the first bit of a stream. -/
def tail (x : Stream) : Stream := fun i ↦ x (i + 1)

/-- Recover a stream from its head and tail. -/
@[simp] theorem cons_head_tail (x : Stream) : cons (x 0) (tail x) = x :=
  funext fun n ↦ by cases n <;> rfl

/-- Drop an adjoined first bit. -/
@[simp] theorem tail_cons (b : Bool) (x : Stream) : tail (cons b x) = x := rfl

/-- A finite test of successive bits. -/
inductive Test where
  /-- A leaf, accepting or rejecting independently of the unread bits. -/
  | leaf (b : Bool)
  /-- Branch to the left on false and to the right on true. -/
  | fork (left right : Test)

namespace Test

/-- Whether a stream passes a test. -/
def run : Test → Stream → Bool
  | leaf b, _ => b
  | fork l h, x => if x 0 then h.run (tail x) else l.run (tail x)

/-- The probability of passing a test. -/
def mass (r : ℝ) : Test → ℝ
  | leaf b => if b then 1 else 0
  | fork l h => (1 - r) * l.mass r + r * h.mass r

/-- The maximum number of bits a test reads. -/
def depth : Test → ℕ
  | leaf _ => 0
  | fork l h => max l.depth h.depth + 1

/-- Residual test after supplying a bit. -/
def branch : Test → Bool → Test
  | leaf b, _ => leaf b
  | fork l h, b => if b then h else l

/-- Branching reads exactly the supplied bit. -/
theorem run_branch (t : Test) (b : Bool) (x : Stream) :
    (t.branch b).run x = t.run (cons b x) := by cases t <;> cases b <;> rfl

/-- Split the test mass on the first bit, also valid at a leaf. -/
theorem mass_branch (r : ℝ) (t : Test) :
    t.mass r = (1 - r) * (t.branch false).mass r + r * (t.branch true).mass r := by
  cases t with
  | leaf b => cases b <;> simp [mass, branch]
  | fork => rfl

private theorem mass_const (r : ℝ) (t : Test) (b : Bool) (h : ∀ x, t.run x = b) :
    t.mass r = (leaf b).mass r := by
  induction t with
  | leaf c => rw [show c = b from h (fun _ ↦ false)]
  | fork l u il iu =>
    have hl x := h (cons false x)
    have hu x := h (cons true x)
    change (1 - r) * l.mass r + r * u.mass r = _
    rw [il hl, iu hu]
    ring

/-- Tests accepting the same streams have the same Bernoulli mass. -/
theorem mass_congr {t v : Test} (r : ℝ) (h : ∀ x, t.run x = v.run x) :
    t.mass r = v.mass r := by
  induction t generalizing v with
  | leaf b => exact (mass_const r v b fun x ↦ (h x).symm).symm
  | fork l u il iu =>
    rw [mass, mass_branch r v]
    congr 1
    · rw [il (v := v.branch false) fun x ↦ by rw [run_branch]; exact h (cons false x)]
    · rw [iu (v := v.branch true) fun x ↦ by rw [run_branch]; exact h (cons true x)]

/-- A test depends only on its first depth-many coordinates. -/
theorem determined (t : Test) {x y : Stream} (h : ∀ i < t.depth, x i = y i) :
    t.run x = t.run y := by
  induction t generalizing x y with
  | leaf => rfl
  | fork l u il iu =>
    rw [run, run, h 0 (Nat.zero_lt_succ _)]
    split
    · exact iu fun i hi ↦ h (i + 1) (Nat.succ_lt_succ (lt_of_lt_of_le hi (le_max_right ..)))
    · exact il fun i hi ↦ h (i + 1) (Nat.succ_lt_succ (lt_of_lt_of_le hi (le_max_left ..)))

/-- A test on a fixed finite word length which accepts exactly the indicated words. -/
def fromWords : (n : ℕ) → Finset (Word n) → Test
  | 0, E => leaf (decide ((fun i : Fin 0 ↦ i.elim0) ∈ E))
  | n + 1, E => fork (fromWords n (Finset.univ.filter fun w ↦ Fin.cons false w ∈ E))
      (fromWords n (Finset.univ.filter fun w ↦ Fin.cons true w ∈ E))

/-- Evaluation of a fixed-length test. -/
theorem run_fromWords (n : ℕ) (E : Finset (Word n)) (x : Stream) :
    (fromWords n E).run x = true ↔ initial n x ∈ E := by
  induction n generalizing x with
  | zero =>
    simp only [fromWords, run, decide_eq_true_eq]
    rw [Subsingleton.elim (initial 0 x) (fun i : Fin 0 ↦ i.elim0)]
  | succ n ih =>
    have he : Fin.cons (x 0) (initial n (tail x)) = initial (n + 1) x :=
      funext fun i ↦ Fin.cases rfl (fun _ ↦ rfl) i
    cases hb : x 0 <;> simp [fromWords, run, hb, ih, ← he]

private def digit (r : ℝ) (b : Bool) : ℝ := if b then r else 1 - r

private theorem split_sum (n : ℕ) (E : Finset (Word (n + 1))) (r : ℝ) :
    clopenBernoulliWeight r (n + 1) E =
      (1 - r) * clopenBernoulliWeight r n (Finset.univ.filter fun w ↦ Fin.cons false w ∈ E) +
      r * clopenBernoulliWeight r n (Finset.univ.filter fun w ↦ Fin.cons true w ∈ E) := by
  classical
  let f (w : Word (n + 1)) := if w ∈ E then ∏ i, digit r (w i) else 0
  have he : clopenBernoulliWeight r (n + 1) E = ∑ w, f w := by
    simp only [clopenBernoulliWeight, digit, Finset.sum_ite_mem, Finset.subset_univ,
        inf_of_le_right, f]
  rw [he, ← (Fin.consEquiv (fun _ : Fin (n + 1) ↦ Bool)).sum_comp f, Fintype.sum_prod_type,
    Fintype.sum_bool]
  simp only [Fin.consEquiv_apply, f, Fin.prod_univ_succ, Fin.cons_zero, Fin.cons_succ,
    digit, Bool.false_eq_true, ite_false, ite_true, clopenBernoulliWeight, Finset.sum_filter,
    Finset.mul_sum]
  rw [add_comm]
  congr 1 <;> apply Finset.sum_congr rfl <;> intro w _ <;> split <;> simp_all

/-- The recursive test mass is precisely the catalogue's finite-word formula. -/
theorem mass_fromWords (r : ℝ) (n : ℕ) (E : Finset (Word n)) :
    (fromWords n E).mass r = clopenBernoulliWeight r n E := by
  induction n with
  | zero =>
    have h : (Finset.univ : Finset (Word 0)) = {fun i : Fin 0 ↦ i.elim0} :=
      Finset.univ_unique
    by_cases he : (fun i : Fin 0 ↦ i.elim0) ∈ E
    · have heq : E = Finset.univ := by
        ext w
        have hwe : w = (fun i : Fin 0 ↦ i.elim0) := Subsingleton.elim _ _
        exact iff_of_true (hwe ▸ he) (Finset.mem_univ _)
      rw [heq, h]
      simp only [fromWords, Finset.mem_singleton, decide_true, mass, ↓reduceIte,
          clopenBernoulliWeight, Finset.univ_eq_empty, Finset.prod_empty, Finset.sum_const,
          Finset.card_singleton, one_smul]
    · have heq : E = ∅ := by
        ext w
        have hwe : w = (fun i : Fin 0 ↦ i.elim0) := Subsingleton.elim _ _
        simp only [hwe, he, Finset.notMem_empty]
      simp only [fromWords, heq, Finset.notMem_empty, decide_false, mass, Bool.false_eq_true,
          ↓reduceIte, clopenBernoulliWeight, Finset.univ_eq_empty, Finset.prod_empty,
          Finset.sum_const, Finset.card_empty, zero_nsmul]
  | succ n ih => rw [split_sum, fromWords, mass, ih, ih]

/-- Every finite test has a fixed-length presentation. -/
theorem presentation (t : Test) : ∃ (n : ℕ) (E : Finset (Word n)),
    (∀ x, t.run x = true ↔ initial n x ∈ E) ∧
    ∀ r, t.mass r = clopenBernoulliWeight r n E := by
  classical
  let E := Finset.univ.filter fun w : Word t.depth ↦ t.run (extend w) = true
  have h (x : Stream) : t.run x = true ↔ initial t.depth x ∈ E := by
    simp only [E, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [t.determined (y := extend (initial t.depth x)) (fun i hi ↦ by simp [extend, initial, hi])]
  refine ⟨_, E, h, fun r ↦ ?_⟩
  rw [← mass_fromWords]
  apply mass_congr
  intro x
  exact Bool.eq_iff_iff.mpr ((h x).trans (run_fromWords _ _ x).symm)

end Test

end TopologyByExample.OpenProblems.Solutions.TbeOp1750

end
end _Consolidated_002

-- Source: TbeOp2156/Blocks.lean
section _Consolidated_003

/-!
# Continuous maps obtained from independent finite blocks

Applying a Boolean test to successive disjoint blocks of input coordinates gives
an explicit pushforward whenever its single-block distribution is the output bias.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

private def bit (s : ℝ) (v : Bool) := if v then s else 1 - s

private def wt (s : ℝ) {n : ℕ} (w : Fin n → Bool) := ∏ i, bit s (w i)

private def chunks (n k : ℕ) : (Fin (n * k) → Bool) ≃ (Fin n → Fin k → Bool) :=
  (Equiv.arrowCongr finProdFinEquiv.symm (Equiv.refl Bool)).trans (Equiv.curry _ _ _)

private theorem wt_chunks (s : ℝ) (n k : ℕ) (w : Fin (n * k) → Bool) :
    wt s w = ∏ i, wt s (chunks n k w i) := by
  unfold wt
  calc
    _ = ∏ p : Fin n × Fin k, bit s (w (finProdFinEquiv p)) :=
      (Fintype.prod_equiv finProdFinEquiv _ _ (fun _ => rfl)).symm
    _ = _ := Fintype.prod_prod_type _

private theorem block_image (s r : ℝ) (k : ℕ) (φ : (Fin k → Bool) → Bool)
    (hφ : ∀ b, (∑ w : Fin k → Bool with φ w = b, wt s w) = bit r b) :
    BernoulliContinuousImage r s := by
  classical
  let f (x : ℕ → Bool) (i : ℕ) := φ (fun j => x (j.val + k * i))
  refine ⟨f, continuous_pi fun i =>
    (continuous_of_discreteTopology (f := φ)).comp
      (continuous_pi fun j => continuous_apply (j.val + k * i)), fun n E => ?_⟩
  let output (z : Fin n → Fin k → Bool) (i : Fin n) := φ (z i)
  let F := Finset.univ.filter (fun w : Fin (n * k) → Bool => output (chunks n k w) ∈ E)
  refine ⟨n * k, F, fun x => ?_, ?_⟩
  · rw [Finset.mem_filter]
    exact ⟨fun h => ⟨Finset.mem_univ _, h⟩, And.right⟩
  change ∑ e ∈ E, wt r e = ∑ w ∈ F, wt s w
  let weight (z : Fin n → Fin k → Bool) := ∏ i, wt s (z i)
  have fiber (e : Fin n → Bool) :
      wt r e = ∑ z : Fin n → Fin k → Bool with output z = e, weight z := by
    unfold wt
    simp_rw [← hφ]
    rw [Finset.prod_univ_sum]
    apply Finset.sum_congr _ (fun _ _ => rfl)
    ext z
    simp only [Fintype.mem_piFinset, Finset.mem_filter, Finset.mem_univ, true_and, funext_iff,
        output]
  calc
    _ = ∑ e ∈ E, ∑ z : Fin n → Fin k → Bool with output z = e, weight z :=
      Finset.sum_congr rfl fun e _ => fiber e
    _ = ∑ z : Fin n → Fin k → Bool with output z ∈ E, weight z :=
      Finset.sum_fiberwise_eq_sum_filter _ _ _ _
    _ = _ := by
      symm
      simp only [F, Finset.sum_filter]
      apply Fintype.sum_equiv (chunks n k)
      intro w
      simp only [wt_chunks s n k w, weight]

private theorem two_bit (s r : ℝ) (φ : Bool → Bool → Bool)
    (hφ : ∀ b : Bool, (∑ i : Bool, ∑ j : Bool,
      if φ i j = b then bit s i * bit s j else 0) = bit r b) :
    BernoulliContinuousImage r s := by
  apply block_image s r 2 (fun w => φ (w 0) (w 1))
  intro b
  rw [Finset.sum_filter]
  calc
    _ = ∑ p : Bool × Bool, if φ p.1 p.2 = b then bit s p.1 * bit s p.2 else 0 := by
      apply Fintype.sum_equiv (finTwoArrowEquiv Bool)
      intro w
      simp only [Fin.isValue, wt, Fin.prod_univ_two, finTwoArrowEquiv, Equiv.toFun_as_coe,
          piFinTwoEquiv_apply, Equiv.coe_fn_mk]
    _ = _ := (Fintype.sum_prod_type _).trans (hφ b)

/-- Composing continuous maps composes the Bernoulli pushforwards they realize. -/
theorem image_trans {r s t : ℝ} (h₁ : BernoulliContinuousImage r s)
    (h₂ : BernoulliContinuousImage s t) : BernoulliContinuousImage r t := by
  obtain ⟨f, hf, hp⟩ := h₁
  obtain ⟨g, hg, hq⟩ := h₂
  refine ⟨f ∘ g, hf.comp hg, fun n E => ?_⟩
  obtain ⟨m, F, hm, hw⟩ := hp n E
  obtain ⟨k, H, hk, hw'⟩ := hq m F
  exact ⟨k, H, fun x => (hm (g x)).trans (hk x), hw.trans hw'⟩

/-- The identity map realizes the parameter itself. -/
theorem image_self (r : ℝ) : BernoulliContinuousImage r r :=
  ⟨id, continuous_id, fun n E => ⟨n, E, fun _ => Iff.rfl, rfl⟩⟩

/-- Complementing a bit exchanges the two biases. -/
theorem image_complement (s : ℝ) : BernoulliContinuousImage (1 - s) s := by
  apply two_bit s _ (fun i _ => !i)
  intro b
  cases b <;> simp [bit]
  all_goals ring

/-- The conjunction of the two bits in a block has success probability squared. -/
theorem image_square (s : ℝ) : BernoulliContinuousImage (s ^ 2) s := by
  apply two_bit s _ (· && ·)
  intro b
  cases b <;> simp [bit]
  all_goals ring

/-- Accepting every two-bit pattern except true-false gives the complementary mixed weight. -/
theorem image_mixed (s : ℝ) : BernoulliContinuousImage (1 - s * (1 - s)) s := by
  apply two_bit s _ (fun i j => !i || j)
  intro b
  cases b <;> simp [bit]
  ring

end TopologyByExample.OpenProblems.Solutions.TbeOp2156

end
end _Consolidated_003

-- Source: TbeOp0765.lean
section _Consolidated_004

/-!
# A comeager-section Borel relation without a Borel matching

A Borel relation in the unit square can have comeager sections in both directions and still
contain no graph of a Borel automorphism of the interval. Our interval construction gives the
phenomenon exhibited for Cantor space by
Debs and Saint Raymond in *Sélections boréliennes injectives*. See Mauldin and Schlee,
*Borel measurable selections and applications of the boundedness principle*, Section 8,
Theorem 18 and Example 2, for the distinction between comeager sections and dense Gδ sections.

Choose a meagre set of input points with Borel coordinates `(z, a)`, containing every pair
of a real index and a code. At these points the allowed outputs are the dense intersection
coded by `a`. All other inputs allow every output. If a Borel matching existed, images of
the disjoint slices with fixed `z` would be pairwise disjoint Borel sets. Some such image
is meagre. Choosing a code whose set misses it forces the output at `(z, a)` to lie both
inside and outside the image.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0765

open MauldinMatching

private theorem borel_iff {X : Type} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    (S : Set X) : IsBorelSet S ↔ MeasurableSet S := by
  constructor
  · intro hs
    exact hs {A | MeasurableSet A} (fun _ ho ↦ ho.measurableSet)
      (fun A hc ↦ show MeasurableSet Aᶜ from (show MeasurableSet A from hc).compl)
      (fun A hu ↦ show MeasurableSet (⋃ n, A n) from MeasurableSet.iUnion (fun n ↦ hu n))
  · intro hm
    have hB : @MeasurableSet X (borel X) S := by rwa [← BorelSpace.measurable_eq (α := X)]
    intro B ho hc hu
    let m : MeasurableSpace X := ⟨(· ∈ B), ho _ isOpen_empty, hc, hu⟩
    have le : borel X ≤ m := MeasurableSpace.generateFrom_le (fun u ou ↦ ho u ou)
    exact le _ hB

private noncomputable def param : Site ≃ᵐ ℝ × ℝ × Code :=
  PolishSpace.measurableEquivOfNotCountable
    (fun h ↦ (by norm_num : ¬ (1 : ℝ) ≤ 0)
      (Cardinal.Real.Icc_countable_iff.mp (Set.countable_coe_iff.mp h)))
    (fun h ↦ Cardinal.not_countable_real (countable_univ_iff.mpr
      (show Countable ℝ from (show Injective (fun x : ℝ ↦ ((x, 0, 0) : ℝ × ℝ × Code)) from
        (fun _ _ e ↦ congrArg Prod.fst e)).countable)))

private theorem first_meas (i : ℝ) : MeasurableSet {x : Site | (param x).1 = i} := by
  have h : Measurable (fun x : Site ↦ (param x).1) := measurable_fst.comp param.measurable
  exact h (measurableSet_singleton i)

private theorem second_meas (z : ℝ) : MeasurableSet {x : Site | (param x).2.1 = z} := by
  have h : Measurable (fun x : Site ↦ (param x).2.1) :=
    measurable_fst.comp (measurable_snd.comp param.measurable)
  exact h (measurableSet_singleton z)

/-- In a Borel relation with comeager sections in both directions there need not be
even one Borel bijection whose entire graph lies inside the relation. -/
theorem no_matching : ∃ B : Set (Site × Site), MeasurableSet B ∧
    (∀ x : Site, IsMeagre ({y : Site | (x, y) ∈ B}ᶜ)) ∧
    (∀ y : Site, IsMeagre ({x : Site | (x, y) ∈ B}ᶜ)) ∧
    B.Nonempty ∧ ∀ f : Site ≃ Site, IsBorelIso f → ¬ ∀ x, (x, f x) ∈ B := by
  classical
  obtain ⟨i, hi⟩ := some_meagre (fun j ↦ {x : Site | (param x).1 = j}) first_meas
    (fun _ _ h ↦ Set.disjoint_left.mpr fun _ e g ↦ h (e.symm.trans g))
  let B : Set (Site × Site) := {p | (param p.1).1 ≠ i ∨ p.2 ∈ row (param p.1).2.2}
  have bmeas : MeasurableSet B := by
    have hcode : Measurable (fun p : Site × Site ↦ ((param p.1).2.2, p.2)) :=
      (measurable_snd.comp (measurable_snd.comp (param.measurable.comp measurable_fst))).prodMk
        measurable_snd
    exact (measurable_fst (first_meas i).compl).union (hcode row_measurable)
  refine ⟨B, bmeas, fun x ↦ ?_, fun y ↦ ?_, ?_, ?_⟩
  · apply IsMeagre.mono (s := (row (param x).2.2)ᶜ)
    · exact fun y hy h ↦ hy (Or.inr h)
    · simpa only [IsMeagre, compl_compl] using row_residual (param x).2.2
  · apply hi.mono
    intro x hx
    exact not_not.mp (fun h ↦ hx (Or.inl h))
  · refine ⟨(param.symm (i+1, 0, 0), 0), Or.inl ?_⟩
    simp only [param.apply_symm_apply, ne_eq, add_eq_left, one_ne_zero, not_false_eq_true]
  · intro f hf hgraph
    let slice (z : ℝ) : Set Site := {x | (param x).1 = i ∧ (param x).2.1 = z}
    have mh : Measurable f.symm := measurable_of_isOpen fun _ h ↦ (borel_iff _).mp (hf.2 _ h)
    have img (z) : MeasurableSet (f '' slice z) := by
      rw [f.image_eq_preimage_symm]
      exact mh ((first_meas i).inter (second_meas z))
    have dis : Pairwise (fun z w ↦ Disjoint (f '' slice z) (f '' slice w)) := by
      intro z w hn
      apply Set.disjoint_left.mpr
      rintro _ ⟨p, hp, rfl⟩ ⟨q, hq, he⟩
      obtain rfl := f.injective he
      exact hn (hp.2.symm.trans hq.2)
    obtain ⟨z, hz⟩ := some_meagre _ img dis
    obtain ⟨a, ha⟩ := row_refines hz
    let x := param.symm (i, z, a)
    have e : param x = (i, z, a) := param.apply_symm_apply _
    have H := hgraph x
    change (param x).1 ≠ i ∨ f x ∈ row (param x).2.2 at H
    exact ha (by simpa only [e, ne_self_iff_false, false_or] using H)
        (mem_image_of_mem f (show x ∈ slice z from ⟨congrArg Prod.fst e,
          congrArg (fun v : ℝ × ℝ × Code ↦ v.2.1) e⟩))

/-- The negative answer to Mauldin’s stated comeager-section question. -/
theorem disproved : ¬ MauldinComeagerBorelSquareFilledByBorelIsoGraphs := by
  intro H
  obtain ⟨B, hm, hx, hy, ⟨p, hp⟩, hno⟩ := no_matching
  obtain ⟨ι, f, hf, _, H⟩ := H B ((borel_iff _).mpr hm) hx hy
  rw [H] at hp
  obtain ⟨j, _⟩ := mem_iUnion.mp hp
  exact hno (f j) (hf j) (fun x ↦ H ▸ mem_iUnion.mpr ⟨j, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0765

end
end _Consolidated_004

-- Source: TbeOp2157.lean
section _Consolidated_005

/-!
# Compact zero-dimensional partial two-point sets need not extend

We disprove `Opit1MobiOrderedCpMauldin.MauldinCompactZeroDimPartialTwoPointSetExtendable`: some
compact zero-dimensional subset of the plane meeting each line in at most two points lies in no
set meeting each line in exactly two points. The counterexample is the one of
`TbeOp1315.compact_counterexample`, after J. J. Dijkstra and J. van Mill, *Two point set
extensions — a counterexample*, Proc. Amer. Math. Soc. 125 (1997).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2157

/-- The compact version of Mauldin's question also has a negative answer. -/
theorem disproved : ¬ MauldinCompactZeroDimPartialTwoPointSetExtendable := by
  intro h
  obtain ⟨P, hc, hP, hdim, hM⟩ := TbeOp1315.compact_counterexample
  obtain ⟨M, hPM, hM2⟩ := h P hc hP hdim
  exact hM M hPM hM2

end TopologyByExample.OpenProblems.Solutions.TbeOp2157

end
end _Consolidated_005

-- Source: TbeOp1750/Pullback.lean
section _Consolidated_006

/-!
# Finite tests under continuous maps of the Cantor space

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

/-- The pullback of each test has the indicated Bernoulli mass. -/
def Preserves (r s : ℝ) (f : Stream → Stream) : Prop := ∀ t : Test, ∃ u : Test,
  (∀ x, u.run x = t.run (f x)) ∧ u.mass s = t.mass r

/-- Fixed-length cylinder unions and finite tests express the same pushforward condition. -/
theorem pushforward_iff {r s : ℝ} {f : Stream → Stream} :
    IsBernoulliPushforward r s f ↔ Continuous f ∧ Preserves r s f := by
  constructor
  · rintro ⟨hc, h⟩
    refine ⟨hc, fun t ↦ ?_⟩
    obtain ⟨n, E, he, hm⟩ := t.presentation
    obtain ⟨m, F, hf, hp⟩ := h n E
    refine ⟨.fromWords m F, fun x ↦ Bool.eq_iff_iff.mpr ?_, ?_⟩
    · exact (Test.run_fromWords ..).trans ((hf x).symm.trans (he (f x)).symm)
    · rw [Test.mass_fromWords, hm, hp]
  · rintro ⟨hc, h⟩
    refine ⟨hc, fun n E ↦ ?_⟩
    obtain ⟨u, hu, hm⟩ := h (.fromWords n E)
    obtain ⟨m, F, hf, hp⟩ := u.presentation
    refine ⟨m, F, fun x ↦ ?_, ?_⟩
    · exact (Test.run_fromWords n E (f x)).symm.trans ((hu x) ▸ hf x)
    · rw [← Test.mass_fromWords, ← hm, hp]

/-- A clopen subset of the binary stream space has a fixed word-length presentation. -/
theorem clopen_words {S : Set Stream} (hS : IsClopen S) :
    ∃ (n : ℕ) (E : Finset (Word n)), ∀ x, x ∈ S ↔ initial n x ∈ E := by
  classical
  have hc (x : S) : ∃ n, PiNat.cylinder x.val n ⊆ S := by
    obtain ⟨_, ⟨w, n, rfl⟩, hx, hw⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ ↦ Bool)).exists_subset_of_mem_open
        x.property hS.isOpen
    exact ⟨n, (PiNat.mem_cylinder_iff_eq.mp hx).symm ▸ hw⟩
  choose k hk using hc
  obtain ⟨F, hF⟩ := hS.isClosed.isCompact.elim_finite_subcover
    (fun x : S ↦ PiNat.cylinder x.val (k x)) (fun _ ↦ PiNat.isOpen_cylinder ..)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, PiNat.self_mem_cylinder x (k ⟨x, hx⟩)⟩)
  let n := F.sup k
  let E := Finset.univ.filter fun w : Word n ↦ extend w ∈ S
  have trans_mem {x y : Stream} (hx : x ∈ S) (he : initial n x = initial n y) : y ∈ S := by
    obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hF hx)
    apply hk z
    intro i hi
    have hh := congrFun he ⟨i, hi.trans_le (Finset.le_sup hz)⟩
    exact hh.symm.trans (hxz i hi)
  refine ⟨n, E, fun x ↦ ?_⟩
  simp only [E, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun hx ↦ trans_mem hx (prefix_extend _).symm, fun hx ↦ trans_mem hx (prefix_extend _)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1750

end
end _Consolidated_006

-- Source: TbeOp0434.lean
section _Consolidated_007

/-!
# `t`-equivalent compact spaces have the same tightness

Problem TBE-OP-0434 asks whether compact Hausdorff spaces `X` and `Y` with homeomorphic function
spaces `C_p(X)` and `C_p(Y)` must have the same tightness. They must; this is a corollary of a
theorem of Okunev (2002). For infinite spaces the inequality `t(Y) ≤ t(X)` is proved in
`TopologyByExample.OpenProblems.Solutions.TbeOp0434.Cover`, and symmetry gives equality. Finite
compact Hausdorff spaces are discrete, of tightness `0` (empty) or `1`; if `X` is finite then
`C_p(X)` is locally compact, hence so is `C_p(Y)`, which forces `Y` to be finite; and `X` is empty
exactly when `C_p(X)` is a single point.

Okunev's Corollary 1.5 (Comment. Math. Univ. Carolin. 43 (2002), p. 337), with the proofs of
Theorem 1.1 and Proposition 1.2 on which it rests, and Problem 32 of *Open Problems in Topology*
(1990, p. 611) were read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0434

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- An infinite compact `T₁` space has infinite tightness. -/
theorem aleph0_le_topTightness [T1Space X] [CompactSpace X] [Infinite X] :
    ℵ₀ ≤ topTightness X := by
  by_contra hlt
  rw [not_le] at hlt
  have hdisc : DiscreteTopology X := by
    refine discreteTopology_iff_forall_isClosed.2 fun s =>
      closure_subset_iff_isClosed.1 fun x hx => ?_
    obtain ⟨B, hBs, hB, hxB⟩ := topTightness_le_iff.1 le_rfl s x hx
    have hfin : B.Finite := lt_aleph0_iff_set_finite.1 (hB.trans_lt hlt)
    exact hBs (hfin.isClosed.closure_eq ▸ hxB)
  have : Finite X := finite_of_compact_of_discrete
  exact not_finite X

/-- A finite nonempty `T₁` space has tightness `1`. -/
theorem topTightness_eq_one [T1Space X] [Finite X] [Nonempty X] : topTightness X = 1 := by
  refine le_antisymm (topTightness_le_iff.2 fun A x hx => ?_) ?_
  · rw [(isClosed_discrete A).closure_eq] at hx
    exact ⟨{x}, singleton_subset_iff.2 hx, by simp, subset_closure rfl⟩
  · by_contra hlt
    rw [not_le, Cardinal.lt_one_iff] at hlt
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨B, -, hB, hxB⟩ := topTightness_le_iff.1 hlt.le {x} x (subset_closure rfl)
    rw [nonpos_iff_eq_zero, mk_eq_zero_iff, isEmpty_coe_sort] at hB
    simp only [hB, isClosed_discrete, IsClosed.closure_eq, mem_empty_iff_false] at hxB

/-- An empty space has tightness `0`. -/
theorem topTightness_eq_zero [IsEmpty X] : topTightness X = 0 :=
  le_antisymm (topTightness_le_iff.2 fun _ x => isEmptyElim x) (by simp only [zero_le])

/-- If `X` is empty and `C_p(X) ≃ₜ C_p(Y)`, then `Y` is empty. -/
theorem isEmpty_of_homeomorph [IsEmpty X] (h : CpSpace X ≃ₜ CpSpace Y) : IsEmpty Y := by
  by_contra hY
  rw [not_isEmpty_iff] at hY
  obtain ⟨y⟩ := hY
  set c₀ : CpSpace Y := ⟨fun _ => 0, continuous_const⟩
  set c₁ : CpSpace Y := ⟨fun _ => 1, continuous_const⟩
  have hsymm : h.symm c₀ = h.symm c₁ := Subtype.ext (funext fun x => isEmptyElim x)
  have hc := congrArg (fun g : CpSpace Y => g.val y) (h.symm.injective hsymm)
  simp only [zero_ne_one, c₁, c₀] at hc

/-- If `X` is finite and `T₁`, `Y` is compact Hausdorff and `C_p(X) ≃ₜ C_p(Y)`, then `Y` is
finite: `C_p(X)` is locally compact, and `C_p(Y)` is locally compact only for finite `Y`. -/
theorem finite_of_homeomorph [T1Space X] [Finite X] [CompactSpace Y] [T2Space Y]
    (h : CpSpace X ≃ₜ CpSpace Y) : Finite Y := by
  let e : CpSpace X ≃ₜ (X → ℝ) :=
    { toFun := fun f => f.val
      invFun := fun f => ⟨f, continuous_of_discreteTopology⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      continuous_toFun := continuous_subtypeVal
      continuous_invFun := Continuous.subtype_mk continuous_id _ }
  have : LocallyCompactSpace (CpSpace Y) := (h.symm.trans e).isClosedEmbedding.locallyCompactSpace
  obtain ⟨K, hKc, hK⟩ := exists_compact_mem_nhds (cpZero Y)
  obtain ⟨I, hI, t, ht, hsub⟩ := exists_finite_of_mem_nhds hK
  refine Set.finite_univ_iff.1 (hI.subset fun y _ => ?_)
  by_contra hyI
  obtain ⟨M, hM⟩ := (hKc.image (continuous_cpEval y)).bddAbove
  obtain ⟨φ, hφ0, hφ1, -⟩ := exists_continuous_zero_one_of_isClosed hI.isClosed
    isClosed_singleton (disjoint_singleton_right.2 hyI)
  set g : CpSpace Y := ⟨fun z => (M + 1) * φ z, continuous_const.mul φ.continuous⟩
  have hg : g ∈ K := hsub g fun z hz => by
    simpa only [hφ0 hz, Pi.zero_apply, mul_zero, cpZero, g] using mem_of_mem_nhds (ht z)
  have hle : g.val y ≤ M := hM ⟨g, hg, rfl⟩
  simp only [hφ1 (mem_singleton y), Pi.one_apply, mul_one, add_le_iff_nonpos_right, g] at hle
  norm_num at hle

/-- **TBE-OP-0434** holds: `t`-equivalent compact Hausdorff spaces have equal tightness. -/
theorem proved :
    TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.TEquivTwoCompactsTightnessEqual := by
  intro X Y _ _ _ _ _ _ _ _ ⟨h⟩
  rcases finite_or_infinite X with hX | hX
  · have hY : Finite Y := finite_of_homeomorph h
    rcases isEmpty_or_nonempty X with hXe | hXn
    · have := isEmpty_of_homeomorph h
      rw [topTightness_eq_zero, topTightness_eq_zero]
    · rcases isEmpty_or_nonempty Y with hYe | hYn
      · exact absurd (isEmpty_of_homeomorph h.symm) (not_isEmpty_of_nonempty X)
      · rw [topTightness_eq_one, topTightness_eq_one]
  · have hY : Infinite Y := by
      by_contra hY
      rw [not_infinite_iff_finite] at hY
      have : Finite X := finite_of_homeomorph h.symm
      exact not_finite X
    exact le_antisymm (topTightness_le_of_homeomorph h.symm aleph0_le_topTightness le_rfl)
      (topTightness_le_of_homeomorph h aleph0_le_topTightness le_rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp0434

end
end _Consolidated_007

-- Source: TbeOp1750/Codes.lean
section _Consolidated_008

/-!
# Substitution between two ternary prefix codes

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

/-- The three letters represented by either of the two complete binary prefix codes. -/
inductive Tile where
  /-- The source word 1 and the target word 11. -/
  | a
  /-- The source word 01 and the target word 0. -/
  | b
  /-- The source word 00 and the target word 10. -/
  | c

namespace Tile

/-- A codeword, written as its first bit and its optional second bit. -/
def bits : Bool → Tile → Bool × Option Bool
  | false, a => (true, none)
  | false, b => (false, some true)
  | false, c => (false, some false)
  | true, a => (true, some true)
  | true, b => (false, none)
  | true, c => (true, some false)

/-- The first letter of a stream in the chosen code. -/
def read : Bool → Stream → Tile
  | false, x => if x 0 then a else if x 1 then b else c
  | true, x => if x 0 then (if x 1 then a else c) else b

/-- The unread suffix following the first complete letter. -/
def rest (m : Bool) (x : Stream) : Stream :=
  if x 0 == !m then tail x else tail (tail x)

/-- Adjoin a codeword to a stream. -/
def paste (m : Bool) (t : Tile) (x : Stream) : Stream :=
  cons (bits m t).1 (match (bits m t).2 with | none => x | some bit => cons bit x)

/-- The adjoined letter can be read back. -/
@[simp] theorem read_paste (m : Bool) (t : Tile) (x : Stream) :
    read m (paste m t x) = t := by cases m <;> cases t <;> rfl

/-- The suffix of an adjoined letter can be read back. -/
@[simp] theorem rest_paste (m : Bool) (t : Tile) (x : Stream) :
    rest m (paste m t x) = x := by cases m <;> cases t <;> rfl

/-- Reading a letter and retaining its suffix determine the stream. -/
@[simp] theorem paste_read_rest (m : Bool) (x : Stream) : paste m (read m x) (rest m x) = x := by
  have h (a b : Bool) (z : Stream) :
      let y := cons a (cons b z)
      paste m (read m y) (rest m y) = y := by cases m <;> cases a <;> cases b <;> rfl
  simpa only [cons_head_tail] using h (x 0) (tail x 0) (tail (tail x))

/-- A coordinate of the stream obtained by codeword substitution. -/
def out (m k : Bool) : ℕ → Stream → Bool
  | 0, x => (bits k (read m x)).1
  | n + 1, x =>
    match (bits k (read m x)).2, n with
    | none, j => out m k j (rest m x)
    | some bit, 0 => bit
    | some _, j + 1 => out m k j (rest m x)

/-- Read letters in the first code, writing the same letters in the second code. -/
def recode (m k : Bool) (x : Stream) : Stream := fun i ↦ out m k i x

/-- Substitution commutes with adjoining a letter. -/
theorem recode_paste (m k : Bool) (t : Tile) (x : Stream) :
    recode m k (paste m t x) = paste k t (recode m k x) := by
  funext n
  cases n with
  | zero => simp only [recode, out, read_paste]; rfl
  | succ n =>
    cases n <;> cases m <;> cases k <;> cases t <;> rfl

private theorem paste_agree (m : Bool) (t : Tile) (n : ℕ) (x y : Stream)
    (h : ∀ i < n, x i = y i) : paste m t x n = paste m t y n := by
  cases n with
  | zero => rfl
  | succ n =>
    cases n <;> cases m <;> cases t <;> simp only [paste, bits, cons] <;> apply h <;> omega

/-- Substitution in the opposite direction recovers every coordinate. -/
theorem recode_inverse (m k : Bool) (x : Stream) : recode k m (recode m k x) = x := by
  funext n
  induction n using Nat.strong_induction_on generalizing x with
  | ind n ih =>
    let y := rest m x
    let t := read m x
    have he : paste m t y = x := paste_read_rest m x
    calc
      _ = recode k m (recode m k (paste m t y)) n := by rw [he]
      _ = paste m t (recode k m (recode m k y)) n := by rw [recode_paste, recode_paste]
      _ = paste m t y n := paste_agree _ _ _ _ _ fun i hi ↦ ih i hi y
      _ = x n := congrFun he n

end Tile

end TopologyByExample.OpenProblems.Solutions.TbeOp1750

end
end _Consolidated_008

-- Source: TbeOp3116.lean
section _Consolidated_009

/-!
# `C_p(X)` maps continuously onto its square for compact metrizable `X`

Problem TBE-OP-3116 (Arhangel'skii, *Open Problems in Topology* (1990), Ch. 31, Problem 5, compact
metrizable case) asks whether, for every infinite compact metrizable space `X`, the space `C_p(X)`
of continuous real functions with the pointwise topology maps continuously onto
`C_p(X) × C_p(X)`. It does: this is Proposition 5.4 of M. Krupski and W. Marciszewski, *A
metrizable X with C_p(X) not homeomorphic to C_p(X) × C_p(X)* (arXiv:1503.04229; the arXiv
version of the proposition and its proof was read directly). They attribute the result to
W. Marciszewski's doctoral thesis (1987, in Polish), which was not read.

The proof follows theirs. Choose a convergent family `s : ℕ × ℕ → X` of distinct points with limit
`x₀` outside it. The map `R f = (f (s p) - f x₀)_p` is a continuous surjection of `C_p(X)` onto the
space `c₀(ℕ × ℕ)` with the pointwise topology (Tietze). This space contains a closed copy `P` of
the Baire space; the Banach space `E = C(X) × C(X)` (sup norms) is Polish, so it is a continuous
image of `P`, and by Dugundji's theorem that map extends to a continuous `H : c₀(ℕ × ℕ) → E`. Then
`f ↦ H (R f)` is continuous into the norm topology, hence into the pointwise topology, and onto.

Departures from the source: the source uses the function space of the convergent sequence itself
and obtains the closed copy of the irrationals from Hurewicz's theorem; here the space
`c₀(ℕ × ℕ)` with the pointwise topology is used instead, with an explicit closed embedding of the
Baire space (`TbeOp3116.BaireCopy`), which is the agents' own replacement for Hurewicz's theorem.
Dugundji's theorem (for a closed subset of a metrizable space and values in a real normed space)
is proved in `TbeOp3116.Dugundji` by the standard partition-of-unity argument. The map built here
is not linear; by Proposition 5.5 of the same paper, for some compact metrizable `X` (a Cook
continuum) no linear continuous surjection exists.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

open TopologyByExample.OpenProblems

/-- Restriction to a convergent family, normalised at the limit, as a map into `c₀(ℕ × ℕ)`. -/
noncomputable def restrictC0 {X : Type*} [TopologicalSpace X] (x₀ : X) (s : ℕ × ℕ → X)
    (hlim : Tendsto s cofinite (𝓝 x₀)) (f : CpSpace X) : C0 :=
  ⟨fun p => f.val (s p) - f.val x₀, by
    have := ((f.property.tendsto x₀).comp hlim).sub_const (f.val x₀)
    simpa only [c0Set, mem_ofPred_eq, comp_apply, sub_self] using this⟩

/-- The normalised restriction map `restrictC0` is continuous. -/
theorem continuous_restrictC0 {X : Type*} [TopologicalSpace X] (x₀ : X) (s : ℕ × ℕ → X)
    (hlim : Tendsto s cofinite (𝓝 x₀)) : Continuous (restrictC0 x₀ s hlim) := by
  have hv : Continuous fun f : CpSpace X => f.val := continuous_induced_dom
  refine continuous_induced_rng.2 (continuous_pi fun p => ?_)
  exact ((continuous_apply (s p)).comp hv).sub ((continuous_apply x₀).comp hv)

/-- The inclusion of `C(X, ℝ)` (compact-open topology) into `C_p(X)` is continuous. -/
theorem continuous_toCp {X : Type*} [TopologicalSpace X] :
    Continuous fun g : C(X, ℝ) => (⟨g, g.continuous⟩ : CpSpace X) :=
  continuous_induced_rng.2 (continuous_pi fun x => continuous_eval_const x)

/-- For every infinite compact metrizable `X`, `C_p(X)` maps continuously onto `C_p(X)²`. -/
theorem proved : Opit1MobiOrderedCpMauldin.CpContinuousSurjectionOntoSquareCompactMetrizable := by
  intro X _ _ _ _
  obtain ⟨x₀, s, hs, hne, hlim⟩ := exists_injective_tendsto (X := X)
  let _ := TopologicalSpace.metrizableSpaceMetric X
  have : PolishSpace (C(X, ℝ) × C(X, ℝ)) := inferInstance
  obtain ⟨h, hhc, hhs⟩ := PolishSpace.exists_nat_nat_continuous_surjective (C(X, ℝ) × C(X, ℝ))
  let R := restrictC0 x₀ s hlim
  have hRs : Surjective R := by
    intro y
    obtain ⟨f, hf0, hfs⟩ := exists_continuous_interpolate hs hne hlim y.property
    refine ⟨⟨f, f.continuous⟩, Subtype.ext (funext fun p => ?_)⟩
    simp only [restrictC0, hfs, hf0, sub_zero, Subtype.coe_eta, R]
  let φ := isClosedEmbedding_baireEmb.toIsEmbedding.toHomeomorph
  obtain ⟨G, hG, hGe⟩ := exists_continuous_extension_of_isClosed
    isClosedEmbedding_baireEmb.isClosed_range (h ∘ φ.symm) (hhc.comp φ.symm.continuous)
  have hGα : ∀ α, G (baireEmb α) = h α := by
    intro α
    have hφ : φ α = ⟨baireEmb α, mem_range_self α⟩ := rfl
    rw [hGe ⟨baireEmb α, mem_range_self α⟩, comp_apply, ← hφ, φ.symm_apply_apply]
  have hGR : Continuous fun f => G (R f) := hG.comp (continuous_restrictC0 x₀ s hlim)
  refine ⟨fun f => (⟨(G (R f)).1, (G (R f)).1.continuous⟩,
    ⟨(G (R f)).2, (G (R f)).2.continuous⟩), ?_, ?_⟩
  · exact (continuous_toCp.comp (continuous_fst.comp hGR)).prodMk
      (continuous_toCp.comp (continuous_snd.comp hGR))
  · rintro ⟨a, b⟩
    obtain ⟨α, hα⟩ := hhs (⟨a.val, a.property⟩, ⟨b.val, b.property⟩)
    obtain ⟨f, hf⟩ := hRs (baireEmb α)
    refine ⟨f, ?_⟩
    have hfα : G (R f) = (⟨a.val, a.property⟩, ⟨b.val, b.property⟩) := by
      rw [hf, hGα, hα]
    simp only [hfα]
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3116

end
end _Consolidated_009

-- Source: TbeOp1750/CodeMass.lean
section _Consolidated_010

/-!
# Bernoulli masses under codeword substitution

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

namespace Tile

private def join : Bool → (Tile → Test) → Test
  | false, f => .fork (.fork (f c) (f b)) (f a)
  | true, f => .fork (f b) (.fork (f c) (f a))

private theorem run_join (m : Bool) (f : Tile → Test) (t : Tile) (x : Stream) :
    (join m f).run (paste m t x) = (f t).run x := by cases m <;> cases t <;> rfl

private def residual (m : Bool) (u : Test) (t : Tile) : Test :=
  let v := u.branch (bits m t).1
  match (bits m t).2 with | none => v | some bit => v.branch bit

private theorem run_residual (m : Bool) (u : Test) (t : Tile) (x : Stream) :
    (residual m u t).run x = u.run (paste m t x) := by
  cases m <;> cases t <;> simp only [residual, bits, Test.run_branch, paste]

private theorem recover_mass (m : Bool) (u : Test) (r : ℝ) :
    (join m (residual m u)).mass r = u.mass r := by
  apply Test.mass_congr
  intro x
  calc
    _ = (join m (residual m u)).run (paste m (read m x) (rest m x)) := by rw [paste_read_rest]
    _ = _ := by rw [run_join, run_residual, paste_read_rest]

private def score : Bool → ℝ → (Tile → ℝ) → ℝ
  | false, s, f => (1 - s) * ((1 - s) * f c + s * f b) + s * f a
  | true, s, f => (1 - s) * f b + s * ((1 - s) * f c + s * f a)

private theorem mass_join (m : Bool) (f : Tile → Test) (s : ℝ) :
    (join m f).mass s = score m s (fun t ↦ (f t).mass s) := by cases m <;> rfl

private theorem depth_residual {n : ℕ} {u : Test} (h : u.depth ≤ n + 1)
    (m : Bool) (t : Tile) : (residual m u t).depth ≤ n := by
  have hbr {v : Test} {n : ℕ} (hv : v.depth ≤ n + 1) (bit : Bool) : (v.branch bit).depth ≤ n := by
    cases v <;> cases bit <;> simp_all [Test.depth, Test.branch]
  have hfirst := hbr h (bits m t).1
  unfold residual
  split
  · exact hfirst
  · exact hbr (hfirst.trans (Nat.le_succ _)) _

private theorem preserves_of_match (m k : Bool) (r s : ℝ)
    (hw : ∀ f, score m s f = score k r f) : Preserves r s (recode m k) := by
  have aux (n : ℕ) : ∀ u : Test, u.depth ≤ n → ∃ v : Test,
      (∀ x, v.run x = u.run (recode m k x)) ∧ v.mass s = u.mass r := by
    induction n with
    | zero =>
      intro u hu
      cases u with
      | leaf bit => exact ⟨.leaf bit, fun _ ↦ rfl, rfl⟩
      | fork l h => simp only [Test.depth, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, sup_eq_zero,
          one_ne_zero, and_false] at hu
    | succ n ih =>
      intro u hu
      choose v hv hm using fun t : Tile ↦ ih (residual k u t) (depth_residual hu k t)
      refine ⟨join m v, fun x ↦ ?_, ?_⟩
      · let t := read m x
        let z := rest m x
        have he : paste m t z = x := paste_read_rest m x
        calc
          _ = (join m v).run (paste m t z) := by rw [he]
          _ = (residual k u t).run (recode m k z) := by rw [run_join, hv]
          _ = u.run (recode m k x) := by rw [run_residual, ← recode_paste, he]
      · rw [mass_join, hw]
        simp only [hm]
        rw [← mass_join, recover_mass]
  exact fun u ↦ aux u.depth u le_rfl

private def coordTest : ℕ → Test
  | 0 => .fork (.leaf false) (.leaf true)
  | n + 1 => .fork (coordTest n) (coordTest n)

private theorem run_coord (n : ℕ) (x : Stream) : (coordTest n).run x = x n := by
  induction n generalizing x with
  | zero => cases h : x 0 <;> simp [coordTest, Test.run, h]
  | succ n ih => simp only [coordTest, Test.run, ih, tail, ite_self]

private theorem continuous_run (t : Test) : Continuous t.run := by
  obtain ⟨n, E, he, _⟩ := t.presentation
  rw [continuous_bool_rng true]
  have h : t.run ⁻¹' {true} = initial n ⁻¹' (E : Set (Word n)) := Set.ext fun x ↦ he x
  rw [h]
  exact (isClopen_discrete _).preimage (continuous_pi fun i ↦ continuous_apply i.val)

private theorem continuous_of_preserves {f : Stream → Stream} {r s : ℝ} (h : Preserves r s f) :
    Continuous f := by
  apply continuous_pi
  intro n
  obtain ⟨u, hu, _⟩ := h (coordTest n)
  have he : (fun x ↦ f x n) = u.run := funext fun x ↦ by rw [hu, run_coord]
  rw [he]
  exact continuous_run u

/-- Codeword substitution sends the squared parameter to the cubic root parameter. -/
theorem square_homeomorphic {r : ℝ} (hr : r ^ 3 + r ^ 2 - 1 = 0) :
    BernoulliHomeomorphic r (r ^ 2) := by
  have hw (f : Tile → ℝ) : score false (r ^ 2) f = score true r f := by
    unfold score
    linear_combination (1 - r) * (f b - f c) * hr
  have hp := preserves_of_match false true r (r ^ 2) hw
  have hi := preserves_of_match true false (r ^ 2) r (fun f ↦ (hw f).symm)
  let h : Stream ≃ₜ Stream :=
    { toFun := recode false true
      invFun := recode true false
      left_inv := recode_inverse false true
      right_inv := recode_inverse true false
      continuous_toFun := continuous_of_preserves hp
      continuous_invFun := continuous_of_preserves hi }
  exact ⟨h, pushforward_iff.mpr ⟨h.continuous, hp⟩⟩

end Tile

end TopologyByExample.OpenProblems.Solutions.TbeOp1750

end
end _Consolidated_010

-- Source: TbeOp2156/Weights.lean
section _Consolidated_011

/-!
# Cylinder weights and polynomial divisibility

A one-bit cylinder gives an integer weight polynomial whose endpoint values are zero or one.
Its difference from each endpoint value factors in the cubic order.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

private noncomputable def weightPolynomial (n : ℕ) (E : Finset (Fin n → Bool)) : ℤ[X] :=
  ∑ w ∈ E, ∏ i, if w i then X else (1 - X)

private theorem eval_weight (r : ℝ) (n : ℕ) (E : Finset (Fin n → Bool)) :
    aeval r (weightPolynomial n E) = clopenBernoulliWeight r n E := by
  simp only [weightPolynomial, map_sum, map_prod, apply_ite (aeval r), aeval_X, map_sub, map_one]

private theorem eval_weight_endpoint (b : Bool) (n : ℕ) (E : Finset (Fin n → Bool)) :
    (weightPolynomial n E).eval (if b then 1 else 0) =
      if (fun _ : Fin n => b) ∈ E then 1 else 0 := by
  classical
  let y : ℤ := if b then 1 else 0
  have hprod (w : Fin n → Bool) :
      (∏ i, if w i then y else 1 - y) = if (fun _ : Fin n => b) = w then 1 else 0 := by
    split_ifs with he
    · subst w
      cases b <;> simp [y]
    · obtain ⟨i, hi⟩ := Function.ne_iff.mp he
      apply Finset.prod_eq_zero (Finset.mem_univ i)
      cases h : w i <;> cases b <;> simp_all [y]
  change (weightPolynomial n E).eval y = _
  simp only [weightPolynomial, eval_finsetSum, eval_prod, apply_ite (eval y),
    eval_X, eval_sub, eval_one]
  simp_rw [hprod]
  simp only [Finset.sum_ite_eq]

private theorem extract_polynomial {r s : ℝ} (h : BernoulliContinuousImage r s) :
    ∃ p : ℤ[X], aeval s p = r ∧ (p.eval 0 = 0 ∨ p.eval 0 = 1) ∧
      (p.eval 1 = 0 ∨ p.eval 1 = 1) := by
  obtain ⟨f, -, hf⟩ := h
  obtain ⟨m, F, -, hF⟩ := hf 1 {fun _ => true}
  refine ⟨weightPolynomial m F, ?_, ?_, ?_⟩
  · rw [eval_weight]
    simpa only [clopenBernoulliWeight, Finset.univ_unique, Fin.default_eq_zero, Fin.isValue,
        Finset.prod_singleton, Finset.sum_singleton, ↓reduceIte] using hF.symm
  · have e := eval_weight_endpoint false m F
    dsimp only [Bool.false_eq_true, ↓dreduceIte] at e
    rw [e]
    split <;> simp
  · have e := eval_weight_endpoint true m F
    dsimp only [↓dreduceIte] at e
    rw [e]
    split <;> simp

private theorem parameter_inverse {r : ℝ} (he : r ^ 3 + r ^ 2 - 1 = 0) {e : ℤ}
    (h : e = 0 ∨ e = 1) : ∃ v : ℤ[X], (r - e) * aeval r v = 1 := by
  rcases h with rfl | rfl
  · exact ⟨X + X ^ 2, by simp; nlinarith only [he]⟩
  · have h₅ : 1 - r = r ^ 5 := by linear_combination -(r ^ 2 - r + 1) * he
    have h₁ : r * (r + r ^ 2) = 1 := by nlinarith only [he]
    refine ⟨-(X + X ^ 2) ^ 5, ?_⟩
    simp only [Int.cast_one, map_neg, map_pow, map_add, aeval_X]
    rw [show r - 1 = -r ^ 5 by linarith, neg_mul_neg, ← mul_pow, h₁, one_pow]

private theorem bias_factor {r s : ℝ} (he : r ^ 3 + r ^ 2 - 1 = 0)
    (p q : ℤ[X]) (hp : aeval r p = s) (hq : aeval s q = r) (d : ℤ)
    (h : q.eval d = 0 ∨ q.eval d = 1) :
    ∃ v : ℤ[X], (s - d) * aeval r v = 1 := by
  obtain ⟨v, hv⟩ := parameter_inverse he h
  obtain ⟨k, hk⟩ := X_sub_C_dvd_sub_C_eval (p := q) (a := d)
  have e := congrArg (aeval s) hk
  simp only [map_sub, map_mul, aeval_X, aeval_C, hq] at e
  change r - ((q.eval d : ℤ) : ℝ) = (s - (d : ℝ)) * aeval s k at e
  refine ⟨k.comp p * v, ?_⟩
  rw [map_mul, aeval_comp, hp, ← mul_assoc, ← e, hv]

/-- Mutual continuous images at the cubic parameter force one of the four listed biases. -/
theorem classify_images {r s : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) (hs : 0 ≤ s) (hs' : s ≤ 1)
    (hrs : BernoulliContinuousImage r s) (hsr : BernoulliContinuousImage s r) :
    s = r ∨ s = 1 - r ∨ s = r ^ 2 ∨ s = 1 - r ^ 2 := by
  obtain ⟨p, hp, -, -⟩ := extract_polynomial hsr
  obtain ⟨q, hq, h₀, h₁⟩ := extract_polynomial hrs
  obtain ⟨v, hv⟩ := bias_factor he p q hp hq 0 h₀
  obtain ⟨w, hw⟩ := bias_factor he p q hp hq 1 h₁
  exact classify_bias hr hr' he hs hs' p v (-w) hp (by simpa using hv)
    (by simp only [map_neg]; push_cast at hw; linarith)

end TopologyByExample.OpenProblems.Solutions.TbeOp2156

end
end _Consolidated_011

-- Source: TbeOp1750/Upper.lean
section _Consolidated_012

/-!
# Restrictions on Bernoulli parameters topologically equivalent to the cubic root

A homeomorphism carrying `μ(s)` to `μ(r)` makes each of the two measures a continuous image of
the other, so the classification of mutual continuous images at the cubic root
(`TbeOp2156.classify_images`, problem TBE-OP-2156) bounds the topological equivalence class.

The argument was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean; the reduction to `TbeOp2156.classify_images` was made during integration.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

/-- If a homeomorphism `h` pushes `μ(s)` forward to `μ(r)`, then its inverse pushes `μ(r)`
forward to `μ(s)`. -/
theorem preserves_symm {r s : ℝ} (h : Stream ≃ₜ Stream) (hp : Preserves r s h) :
    Preserves s r h.symm := by
  intro t
  obtain ⟨n, E, he, -⟩ := t.presentation
  have hS : IsClopen {x : Stream | t.run (h.symm x) = true} := by
    have hw : IsClopen {y : Stream | initial n y ∈ E} :=
      (isClopen_discrete (E : Set (Word n))).preimage
        (continuous_pi fun i ↦ continuous_apply i.val)
    have : {x : Stream | t.run (h.symm x) = true} = h.symm ⁻¹' {y | initial n y ∈ E} := by
      ext x
      exact he _
    rw [this]
    exact hw.preimage h.symm.continuous
  obtain ⟨m, F, hF⟩ := clopen_words hS
  let u := Test.fromWords m F
  have hu (x : Stream) : u.run x = t.run (h.symm x) :=
    Bool.eq_iff_iff.mpr ((Test.run_fromWords m F x).trans (hF x).symm)
  obtain ⟨v, hv, hm⟩ := hp u
  refine ⟨u, hu, ?_⟩
  rw [← hm]
  exact Test.mass_congr s fun x ↦ (hv x).trans ((hu (h x)).trans (by simp))

/-- Only four parameters can be topologically equivalent to the specified cubic root. -/
theorem upper_bound {r s : ℝ} (hr0 : 0 < r) (hr1 : r < 1) (hr : r ^ 3 + r ^ 2 - 1 = 0)
    (hs0 : 0 ≤ s) (hs1 : s ≤ 1) (he : BernoulliHomeomorphic r s) :
    s = r ∨ s = 1 - r ∨ s = r ^ 2 ∨ s = 1 - r ^ 2 := by
  obtain ⟨h, hp⟩ := he
  obtain ⟨-, hp'⟩ := pushforward_iff.mp hp
  have hsr : BernoulliContinuousImage s r :=
    ⟨h.symm, pushforward_iff.mpr ⟨h.symm.continuous, preserves_symm h hp'⟩⟩
  exact TbeOp2156.classify_images hr0 hr1 hr hs0 hs1 ⟨h, hp⟩ hsr

end TopologyByExample.OpenProblems.Solutions.TbeOp1750

end
end _Consolidated_012

-- Source: TbeOp2156.lean
section _Consolidated_013

/-!
# The mutual continuous images of a cubic Bernoulli measure

Problem TBE-OP-2156 (R. D. Mauldin, *Problems in topology arising from analysis*, Open
Problems in Topology, Ch. 32, Problem 1.7, the continuous-image class) asks, for the root
`r ∈ (0, 1)` of `r³ + r² - 1 = 0`, whether the parameters `s ∈ [0, 1]` for which the Bernoulli
measures `μ(r)` and `μ(s)` on `{0, 1}^ℕ` are continuous images of each other are exactly
`r, 1 - r, r², 1 - r²`. They are. Complementing bits and coding pairs of bits realise the four
values. Conversely, a continuous image gives `s = P(r)` and `r = Q(s)` for integer polynomials
with `P(0), P(1), Q(0), Q(1) ∈ {0, 1}`, so `s` and `1 - s` are units of `ℤ[r]`, in which `r`
and `1 - r = r⁵` are units. Using the two nonreal conjugates of `r`, both units have norm `1`;
a bound on the trace of `s` and a reduction modulo `5` leave only the four listed values.

Niklasch's *Family Portraits of Exceptional Units* (1995), §3, gives another route to the
upper bound through the twelve exceptional units of the cubic field of discriminant −23.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

/-- The Bernoulli parameter satisfying the cubic has precisely four mutually attainable biases. -/
theorem proved : MauldinCantorMeasureContEquivClassPlasticRoot := by
  intro r hr hr' he
  have hr₂ : r ^ 2 < 1 := by nlinarith [mul_pos hr (sub_pos.mpr hr')]
  have eqn : 1 - r ^ 2 * (1 - r ^ 2) = r := by linear_combination (r - 1) * he
  have fromSquare : BernoulliContinuousImage r (r ^ 2) := by
    exact (congrArg (fun x => BernoulliContinuousImage x (r ^ 2)) eqn).mp (image_mixed _)
  have inverseCompl (x : ℝ) : BernoulliContinuousImage x (1 - x) := by
    simpa only [sub_sub_cancel] using image_complement (1 - x)
  ext s
  simp only [mem_ofPred_eq, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hs, hs', h₁, h₂⟩
    exact classify_images hr hr' he hs hs' h₁ h₂
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨hr.le, hr'.le, image_self _, image_self _⟩
    · exact ⟨by linarith, by linarith, inverseCompl r, image_complement r⟩
    · exact ⟨sq_nonneg r, hr₂.le, fromSquare, image_square r⟩
    · exact ⟨by linarith, by nlinarith [sq_nonneg r], image_trans fromSquare (inverseCompl _),
        image_trans (image_complement _) (image_square r)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2156

end
end _Consolidated_013

-- Source: TbeOp1750.lean
section _Consolidated_014

/-!
# The four Bernoulli measures in Mauldin's cubic equivalence class

Problem TBE-OP-1750 (R. D. Mauldin, *Problems in topology arising from analysis*, Open
Problems in Topology, Ch. 32, Problem 1.7) asks, for the root `r ∈ (0, 1)` of
`r³ + r² - 1 = 0`, whether the parameters `s ∈ [0, 1]` for which some homeomorphism of
`{0, 1}^ℕ` carries the Bernoulli measure `μ(s)` to `μ(r)` are exactly `r, 1 - r, r², 1 - r²`.
They are. That these four occur is due to F. J. Navarro-Bermúdez and J. C. Oxtoby; here the
homeomorphism between `μ(r)` and `μ(r²)` substitutes the complete prefix codes
`{11, 0, 10}` and `{1, 01, 00}`, whose words have the same masses `r², r⁵, r⁶` because
`1 - r = r⁵` and `1 - r² = r³`. A homeomorphism makes each measure a continuous image of the
other, so the upper bound follows from the classification of mutual continuous images in
`TbeOp2156` (problem TBE-OP-2156).

The four known homeomorphic measures are due to Navarro-Bermúdez and Oxtoby,
*Four topologically equivalent measures in the Cantor space*, Proc. Amer. Math. Soc.
104 (1988), 859–860. See TBE-OP-2156 for the link to the exceptional-unit classification.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

private def flip (x : Stream) : Stream := fun i ↦ !(x i)

private def reflectTest : Test → Test
  | .leaf b => .leaf b
  | .fork l u => .fork (reflectTest u) (reflectTest l)

private theorem reflect_run (t : Test) (x : Stream) : (reflectTest t).run x = t.run (flip x) := by
  induction t generalizing x with
  | leaf => rfl
  | fork l u hl hu =>
    cases h : x 0 <;> simp [reflectTest, Test.run, flip, h, hu, hl] <;> rfl

private theorem reflect_mass (r : ℝ) (t : Test) : (reflectTest t).mass (1 - r) = t.mass r := by
  induction t with
  | leaf => rfl
  | fork l u hl hu =>
    simp only [reflectTest, Test.mass, hl, hu]
    ring

private theorem complement (r : ℝ) : BernoulliHomeomorphic r (1 - r) := by
  have hc : Continuous flip := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply i)
  have hi (x : Stream) : flip (flip x) = x := funext fun i ↦ Bool.not_not _
  let h : Stream ≃ₜ Stream :=
    { toFun := flip
      invFun := flip
      left_inv := hi
      right_inv := hi
      continuous_toFun := hc
      continuous_invFun := hc }
  exact ⟨h, pushforward_iff.mpr ⟨hc, fun t ↦ ⟨reflectTest t, reflect_run t, reflect_mass r t⟩⟩⟩

private theorem compose {r s p : ℝ} (h₁ : BernoulliHomeomorphic r s)
    (h₂ : BernoulliHomeomorphic s p) : BernoulliHomeomorphic r p := by
  obtain ⟨f, hf⟩ := h₁
  obtain ⟨g, hg⟩ := h₂
  refine ⟨g.trans f, pushforward_iff.mpr ⟨(g.trans f).continuous, fun t ↦ ?_⟩⟩
  obtain ⟨u, hu, hum⟩ := (pushforward_iff.mp hf).2 t
  obtain ⟨v, hv, hvm⟩ := (pushforward_iff.mp hg).2 u
  exact ⟨v, fun x ↦ (hv x).trans (hu (g x)), hvm.trans hum⟩

/-- The root of the cubic has exactly the four specified topologically equivalent parameters. -/
theorem proved : MauldinCantorMeasureEqClassPlasticRoot := by
  intro r hr0 hr1 hr
  have hs0 : 0 ≤ r ^ 2 := sq_nonneg _
  have hs1 : r ^ 2 ≤ 1 := by nlinarith [mul_nonneg hr0.le (sub_nonneg.mpr hr1.le)]
  have hrfl : BernoulliHomeomorphic r r :=
    ⟨Homeomorph.refl _, pushforward_iff.mpr ⟨continuous_id, fun t ↦ ⟨t, fun _ ↦ rfl, rfl⟩⟩⟩
  have hsq := Tile.square_homeomorphic hr
  ext s
  simp only [mem_ofPred_eq, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hs, hs', he⟩
    exact upper_bound hr0 hr1 hr hs hs' he
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨hr0.le, hr1.le, hrfl⟩
    · exact ⟨by linarith, by linarith, complement r⟩
    · exact ⟨hs0, hs1, hsq⟩
    · exact ⟨by linarith, by linarith, compose hsq (complement _)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1750

end
end _Consolidated_014
