/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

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
  · simpa using hVU hz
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
  have hp2 : p.2 = 0 := by simpa using hp.2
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
