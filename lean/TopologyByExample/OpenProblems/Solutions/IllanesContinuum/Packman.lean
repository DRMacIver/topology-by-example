/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Model
public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Circle

/-!
# Illanes's continuum: Properties (e)–(h) of the preprint

This file proves the properties of the continuum `X` (defined in `Defs`) that the argument of
A. Illanes, *A continuum whose hyperspace of subcontinua is not its continuous image*, Proc. Amer.
Math. Soc. 135 (2007), no. 12, 4019–4022, requires of its packman continua. The published version
was not read; the argument follows the author's preprint of the same title (dated 7 April 2005),
whose numbering of properties we use. Nothing here is claimed as new.

* `terminal`, Property (h): a closed connected set meeting the circle `S` and not contained in it
  contains `S`. As in the preprint, an initial segment of a ray would otherwise be relatively
  clopen in the set.
* `local_arc_ray`, `local_arc_circle`: nearby points are joined by small connected sets (arcs of
  a ray, or the short arc of `S`).
* `approx`, Property (g): an arc `z n + [y₁, y₂]` of `S` is a Hausdorff limit of arcs of the
  `n`-th ray, here explicitly the images of `[2k + y₁, 2k + y₂]`.
* `lift`, Property (e): paths `t ↦ c₀ ± t` of `S` staying away from the peak `z N` lift to the
  `N`-th ray from any point close to their endpoint, along the monotone branch of the triangle
  wave through that point. The explicit model and the explicit lift (with closeness bound
  independent of `N`) are our own.
* `oneSide`: a closed subset of `S` that is a limit of connected subsets of the `n`-th ray
  cannot contain points on both sides (in the chart at `z n`) of a point it misses. This
  one-sided form of Property (f), proved by the intermediate value theorem along the ray, is
  our own replacement for the preprint's description of such limits.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

namespace Packman

/-- The norm of `r` on the circle is at most the distance from `r` to any integer. -/
theorem norm_coe_le_abs_sub_int (r : ℝ) (m : ℤ) : ‖(r : Circ)‖ ≤ |r - m| := by
  rw [UnitAddCircle.norm_eq]; exact round_le r m

/-- A real number which is small on the circle and not too large is small. -/
theorem abs_lt_of_norm_coe_lt {r ε : ℝ} (h : ‖(r : Circ)‖ < ε) (hr : |r| < 1 - ε) : |r| < ε := by
  rw [UnitAddCircle.norm_eq] at h
  by_cases h0 : round r = 0
  · simpa [h0] using h
  · have h1 : (1 : ℝ) ≤ |((round r : ℤ) : ℝ)| := by
      exact_mod_cast Int.one_le_abs h0
    have := abs_sub_abs_le_abs_sub ((round r : ℤ) : ℝ) r
    rw [abs_sub_comm] at this
    linarith

/-- The angular distance between `u + a` and `u + b`. -/
theorem norm_add_sub_add (u : Circ) (a b : ℝ) :
    ‖u + (a : Circ) - (u + (b : Circ))‖ = ‖((a - b : ℝ) : Circ)‖ := by
  rw [add_sub_add_left_eq_sub, AddCircle.coe_sub]

/-- Uniform intervals are connected. -/
theorem isConnected_uIcc' {a b : ℝ} : IsConnected (uIcc a b) :=
  ⟨⟨a, left_mem_uIcc⟩, isPreconnected_uIcc⟩

/-- A point of the ray near a point `σ (u + y)` of the circle with `y` away from `0` and `1`:
the triangle wave at its parameter is close to `y`. -/
theorem abs_tri_sub_lt {n : ℕ} {s y ε : ℝ} (hs : 0 ≤ s) (hy₀ : ε < y) (hy₁ : y < 1 - ε)
    (h : dist (PX n s) (σ (z n + (y : Circ))) < ε) : |tri s - y| < ε ∧ hgt n s < ε := by
  rw [dist_PX_σ n hs, max_lt_iff, norm_add_sub_add] at h
  refine ⟨abs_lt_of_norm_coe_lt h.1 ?_, h.2⟩
  have h0 := tri_nonneg s
  have h1 := tri_le_one s
  rw [abs_lt]; constructor <;> linarith

/-- The monotone branch of the triangle wave through a parameter `s₀ ≥ 0`: an affine map
`u ↦ c + ε' u` (`ε' = ±1`) inverting `tri` on `[0, 1]`, sending `tri s₀` to `s₀`, with values
at least `max 0 (s₀ - 1)`. -/
theorem exists_branch {s₀ : ℝ} (hs₀ : 0 ≤ s₀) :
    ∃ c ε' : ℝ, (ε' = 1 ∨ ε' = -1) ∧ c + ε' * tri s₀ = s₀ ∧
      ∀ u ∈ Icc (0 : ℝ) 1, tri (c + ε' * u) = u ∧ 0 ≤ c + ε' * u ∧ s₀ - 1 ≤ c + ε' * u := by
  set j := ⌊s₀⌋
  have hj0 : 0 ≤ j := Int.floor_nonneg.2 hs₀
  have hf0 := Int.fract_nonneg s₀
  have hf1 := Int.fract_lt_one s₀
  have hs : s₀ = j + Int.fract s₀ := (Int.floor_add_fract s₀).symm
  rcases Int.even_or_odd' j with ⟨k, hk | hk⟩
  · have hk' : (j : ℝ) = 2 * (k : ℝ) := by rw [hk]; push_cast; ring
    have htri : tri s₀ = Int.fract s₀ := by
      have := tri_even k hf0 hf1.le
      rwa [← hk', ← hs] at this
    refine ⟨2 * k, 1, Or.inl rfl, by rw [htri]; linarith, fun u hu => ⟨?_, ?_, ?_⟩⟩
    · rw [one_mul]; exact tri_even k hu.1 hu.2
    · have : (0 : ℝ) ≤ j := by exact_mod_cast hj0
      linarith [hu.1]
    · linarith [hu.1]
  · have hk' : (j : ℝ) = 2 * (k : ℝ) + 1 := by rw [hk]; push_cast; ring
    have htri : tri s₀ = 1 - Int.fract s₀ := by
      have := tri_odd k hf0 hf1.le
      rwa [← hk', ← hs] at this
    refine ⟨2 * k + 2, -1, Or.inr rfl, by rw [htri]; linarith, fun u hu => ⟨?_, ?_, ?_⟩⟩
    · have := tri_odd k (y := 1 - u) (by linarith [hu.2]) (by linarith [hu.1])
      rw [show (2 * (k : ℝ) + 2 + -1 * u) = 2 * k + 1 + (1 - u) by ring, this]; ring
    · have : (0 : ℝ) ≤ j := by exact_mod_cast hj0
      linarith [hu.2]
    · linarith [hu.2]

/-- The height at a parameter not much smaller than `s₀` is at most twice the height at `s₀`. -/
theorem hgt_le_two_mul (n : ℕ) {s s₀ : ℝ} (hs₀ : 0 ≤ s₀) (hs : 0 ≤ s) (h : s₀ - 1 ≤ s) :
    hgt n s ≤ 2 * hgt n s₀ := by
  unfold hgt
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith

/-- A path of the circle at angular distance at least `μ` from `z N`, written in the chart
`y ↦ z N + y`, stays in `[μ, 1 - μ]`. -/
theorem chart_bounds (N : ℕ) (c₀ : Circ) {e : ℝ} {a b : ℝ} (hab : a ≤ b)
    {μ : ℝ} (hμ : 0 < μ) (hz : ∀ t ∈ Icc a b, μ ≤ ‖c₀ + ((e * t : ℝ) : Circ) - z N‖) {y : ℝ}
    (hy0 : 0 ≤ y) (hy1 : y < 1) (hy : z N + (y : Circ) = c₀ + ((e * b : ℝ) : Circ)) :
    ∀ t ∈ Icc a b, μ ≤ y + e * (t - b) ∧ y + e * (t - b) ≤ 1 - μ := by
  set Y : ℝ → ℝ := fun t => y + e * (t - b)
  have hYc : Continuous Y := by fun_prop
  have hYn : ∀ t ∈ Icc a b, μ ≤ ‖((Y t : ℝ) : Circ)‖ := by
    intro t ht
    have : ((Y t : ℝ) : Circ) = c₀ + ((e * t : ℝ) : Circ) - z N := by
      have hy' : (y : Circ) = c₀ + ((e * b : ℝ) : Circ) - z N := eq_sub_of_add_eq' hy
      simp only [Y, mul_sub, AddCircle.coe_add, AddCircle.coe_sub, hy']; abel
    rw [this]; exact hz t ht
  have hb : b ∈ Icc a b := ⟨hab, le_rfl⟩
  have hYb : Y b = y := by simp [Y]
  intro t ht
  have hsub : uIcc t b ⊆ Icc a b := uIcc_subset_Icc ht hb
  have hval : ∀ v : ℤ, (v : ℝ) ∈ uIcc (Y t) (Y b) → False := by
    intro v hv
    obtain ⟨t', ht', hYt'⟩ := intermediate_value_uIcc hYc.continuousOn hv
    have := hYn t' (hsub ht')
    rw [hYt', coe_intCast_eq_zero, norm_zero] at this
    linarith
  have hnt := hYn t ht
  constructor
  · by_contra h
    rcases le_or_gt 0 (Y t) with h0 | h0
    · have := norm_coe_le_abs_sub_int (Y t) 0
      rw [Int.cast_zero, sub_zero, abs_of_nonneg h0] at this
      exact h (by simp only [Y] at this hnt ⊢; linarith)
    · exact hval 0 (mem_uIcc.2 (Or.inl ⟨by simp; linarith, by simp [hYb, hy0]⟩))
  · by_contra h
    rcases le_or_gt (Y t) 1 with h1 | h1
    · have := norm_coe_le_abs_sub_int (Y t) 1
      rw [Int.cast_one, abs_of_nonpos (by linarith)] at this
      exact h (by simp only [Y] at this hnt ⊢; linarith)
    · exact hval 1 (mem_uIcc.2 (Or.inr ⟨by simp [hYb, hy1.le], by simp; linarith⟩))

/-- `c₀ + e t` in the chart at `z N`. -/
theorem chart_path {N : ℕ} {c₀ : Circ} {e b y : ℝ}
    (hy : z N + (y : Circ) = c₀ + ((e * b : ℝ) : Circ)) (t : ℝ) :
    c₀ + ((e * t : ℝ) : Circ) = z N + ((y + e * (t - b) : ℝ) : Circ) := by
  rw [mul_sub, AddCircle.coe_add, AddCircle.coe_sub, ← add_assoc, hy]; abel

end Packman

open Packman

/-- Property (h): the circle is a terminal subcontinuum of `X`. -/
theorem terminal {A : Set X} (hA : IsClosed A) (hAc : IsConnected A) (hAS : (A ∩ SX).Nonempty)
    (hAS' : ¬ A ⊆ SX) : SX ⊆ A := by
  obtain ⟨x, hxA, hxS⟩ := not_subset.1 hAS'
  obtain ⟨n, hxn⟩ := (mem_SX_or_RX x).resolve_left hxS
  set s₀ := sOf n x
  have hs₀ : 0 ≤ s₀ := sOf_nonneg n hxn
  have hxP : PX n s₀ = x := PX_sOf n hxn
  have key : ∀ s₁, s₀ ≤ s₁ → PX n s₁ ∈ A := by
    intro s₁ hs₁
    by_contra hnot
    have hlt : s₀ < s₁ := lt_of_le_of_ne hs₁ (by rintro rfl; exact hnot (hxP ▸ hxA))
    set U : Set X := RX n ∩ sOf n ⁻¹' Iio s₁
    set K : Set X := PX n '' Icc 0 s₁
    have hUo : IsOpen U := (continuousOn_sOf n).isOpen_inter_preimage (isOpen_RX n) isOpen_Iio
    have hKc : IsClosed K := (isCompact_Icc.image (continuous_PX n)).isClosed
    have hUK : U ⊆ K := by
      rintro u ⟨hu, hu'⟩
      exact ⟨sOf n u, ⟨sOf_nonneg n hu, le_of_lt hu'⟩, PX_sOf n hu⟩
    have hsub : A ⊆ U ∪ Kᶜ := by
      intro a ha
      by_cases haK : a ∈ K
      · left
        obtain ⟨t, ⟨ht0, ht1⟩, rfl⟩ := haK
        have hts : t ≠ s₁ := by rintro rfl; exact hnot ha
        refine ⟨⟨t, ht0, rfl⟩, ?_⟩
        change sOf n (PX n t) < s₁
        rw [sOf_PX n ht0]; exact lt_of_le_of_ne ht1 hts
      · right; exact haK
    obtain ⟨y, hyA, hyS⟩ := hAS
    have hyK : y ∉ K := by
      rintro ⟨t, ⟨ht0, _⟩, rfl⟩
      exact Set.disjoint_left.1 (disjoint_RX_SX n) ⟨t, ht0, rfl⟩ hyS
    obtain ⟨w, _, hwU, hwK⟩ := hAc.isPreconnected U Kᶜ hUo hKc.isOpen_compl hsub
      ⟨x, hxA, hxn, by change sOf n x < s₁; exact hlt⟩ ⟨y, hyA, hyK⟩
    exact hwK (hUK hwU)
  have : PX n '' Ici s₀ ⊆ A := by
    rintro _ ⟨s, hs, rfl⟩; exact key s hs
  exact (SX_subset_closure_tail n s₀).trans (hA.closure_subset_iff.2 this)

/-- Small connected sets join a point of a ray to nearby points. -/
theorem local_arc_ray {x : X} (hx : x ∉ SX) {δ : ℝ} (hδ : 0 < δ) :
    ∃ δ' > 0, ∀ y : X, dist x y < δ' →
      ∃ B : Set X, IsCompact B ∧ IsConnected B ∧ x ∈ B ∧ y ∈ B ∧ B ⊆ ball x δ := by
  obtain ⟨n, hxn⟩ := (mem_SX_or_RX x).resolve_left hx
  set s := sOf n x
  obtain ⟨η, hη, hP⟩ := Metric.continuous_iff.1 (continuous_PX n) s δ hδ
  have hca : ContinuousAt (sOf n) x :=
    (continuousOn_sOf n).continuousAt ((isOpen_RX n).mem_nhds hxn)
  obtain ⟨δ₁, hδ₁, hs⟩ := Metric.continuousAt_iff.1 hca η hη
  obtain ⟨δ₂, hδ₂, hball⟩ := Metric.isOpen_iff.1 (isOpen_RX n) x hxn
  refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun y hy => ?_⟩
  rw [dist_comm] at hy
  have hyn : y ∈ RX n := hball (lt_of_lt_of_le hy (min_le_right _ _))
  have hys : dist (sOf n y) s < η := hs (lt_of_lt_of_le hy (min_le_left _ _))
  refine ⟨PX n '' uIcc s (sOf n y), isCompact_uIcc.image (continuous_PX n),
    (isConnected_uIcc' (a := s) (b := sOf n y)).image _ (continuous_PX n).continuousOn,
    ⟨s, left_mem_uIcc, PX_sOf n hxn⟩, ⟨sOf n y, right_mem_uIcc, PX_sOf n hyn⟩, ?_⟩
  rintro _ ⟨t, ht, rfl⟩
  rw [mem_ball, ← PX_sOf n hxn]
  apply hP
  rw [Real.dist_eq] at hys ⊢
  exact lt_of_le_of_lt (abs_sub_left_of_mem_uIcc ht) hys

/-- Two points of the circle are joined by an arc of the circle of diameter their distance. -/
theorem local_arc_circle {x y : X} (hx : x ∈ SX) (hy : y ∈ SX) :
    ∃ B : Set X, IsCompact B ∧ IsConnected B ∧ x ∈ B ∧ y ∈ B ∧ B ⊆ closedBall x (dist x y) := by
  obtain ⟨a, rfl⟩ := hx
  obtain ⟨b, rfl⟩ := hy
  obtain ⟨d, hd, had⟩ := exists_short_lift a b
  set f : ℝ → X := fun s => σ (a + ((s * d : ℝ) : Circ))
  have hf : Continuous f :=
    continuous_σ.comp (continuous_const.add
      ((AddCircle.continuous_mk' 1).comp (continuous_id.mul continuous_const)))
  refine ⟨f '' Icc 0 1, isCompact_Icc.image hf, (isConnected_Icc zero_le_one).image _
    hf.continuousOn, ⟨0, ⟨le_refl _, zero_le_one⟩, by simp [f]⟩,
    ⟨1, ⟨zero_le_one, le_refl _⟩, by simp [f, had]⟩, ?_⟩
  rintro _ ⟨s, ⟨hs0, hs1⟩, rfl⟩
  rw [mem_closedBall, dist_σ, dist_σ, add_sub_cancel_left, norm_sub_rev, ← hd]
  refine (norm_coe_le_abs _).trans ?_
  rw [abs_mul, abs_of_nonneg hs0]
  exact mul_le_of_le_one_left (abs_nonneg _) hs1

/-- Property (g): an arc of `S` not containing `z n` in its interior (angles `z n + [y₁, y₂]`)
is a limit of subcontinua of the `n`-th ray. -/
theorem approx (n : ℕ) {y₁ y₂ : ℝ} (h₀ : 0 ≤ y₁) (h₁₂ : y₁ ≤ y₂) (h₂ : y₂ ≤ 1) {ε : ℝ}
    (hε : 0 < ε) :
    ∃ L : Set X, IsCompact L ∧ IsConnected L ∧ L ⊆ RX n ∧
      L ⊆ thickening ε (arcX (z n) y₁ y₂) ∧ arcX (z n) y₁ y₂ ⊆ thickening ε L := by
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / ε)
  have key : ∀ y ∈ Icc y₁ y₂, dist (PX n (2 * k + y)) (σ (z n + (y : Circ))) < ε := by
    intro y ⟨hy₁, hy₂⟩
    have hy0 : 0 ≤ y := h₀.trans hy₁
    have hs : (0 : ℝ) ≤ 2 * k + y := by positivity
    have htri : tri (2 * k + y) = y := by
      have := tri_even (k : ℤ) hy0 (hy₂.trans h₂)
      simpa using this
    rw [dist_PX_σ n hs, htri, sub_self, norm_zero, max_eq_right (hgt_pos n hs).le]
    refine lt_of_le_of_lt (hgt_le n hs) ?_
    rw [div_lt_iff₀ (by positivity)]
    rw [div_lt_iff₀ hε] at hk
    nlinarith
  refine ⟨PX n '' Icc (2 * k + y₁) (2 * k + y₂),
    isCompact_Icc.image (continuous_PX n),
    (isConnected_Icc (by linarith)).image _ (continuous_PX n).continuousOn, ?_, ?_, ?_⟩
  · rintro _ ⟨t, ⟨ht, _⟩, rfl⟩; have := (Nat.cast_nonneg k : (0 : ℝ) ≤ k)
    exact ⟨t, mem_Ici.2 (by linarith), rfl⟩
  · rintro _ ⟨t, ⟨ht₁, ht₂⟩, rfl⟩
    rw [mem_thickening_iff]
    refine ⟨σ (z n + ((t - 2 * k : ℝ) : Circ)), ⟨_, ⟨t - 2 * k, ⟨by linarith, by linarith⟩, rfl⟩,
      rfl⟩, ?_⟩
    have := key (t - 2 * k) ⟨by linarith, by linarith⟩
    simpa using this
  · rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    rw [mem_thickening_iff]
    exact ⟨_, ⟨2 * k + y, ⟨by linarith [hy.1], by linarith [hy.2]⟩, rfl⟩,
      by rw [dist_comm]; exact key y hy⟩

/-- Property (e), path lifting, for the paths `t ↦ c₀ + e t` of the circle (applied with
`e = ±1`) staying at angular distance at least `μ` from the peak `z N`: a point of the `N`-th ray
close enough to the endpoint (closer than `min (μ/2) (δ/2)`, independently of `N`) is the
endpoint of a lift along the ray which stays within `δ` of the path. -/
theorem lift (N : ℕ) (c₀ : Circ) {e : ℝ} {a b : ℝ} (hab : a ≤ b)
    {μ : ℝ} (hμ : 0 < μ) (hz : ∀ t ∈ Icc a b, μ ≤ ‖c₀ + ((e * t : ℝ) : Circ) - z N‖)
    {δ : ℝ} {q : X} (hq : q ∈ RX N)
    (hqd : dist q (σ (c₀ + ((e * b : ℝ) : Circ))) < min (μ / 2) (δ / 2)) :
    ∃ ψ : ℝ → X, ContinuousOn ψ (Icc a b) ∧ ψ b = q ∧
      ∀ t ∈ Icc a b, ψ t ∈ RX N ∧ dist (ψ t) (σ (c₀ + ((e * t : ℝ) : Circ))) < δ := by
  obtain ⟨y, hy0, hy1, hy⟩ := exists_chart (z N) (c₀ + ((e * b : ℝ) : Circ))
  have hY := chart_bounds N c₀ hab hμ hz hy0 hy1 hy
  have hYb := hY b ⟨hab, le_rfl⟩
  simp only [sub_self, mul_zero, add_zero] at hYb
  set s₀ := sOf N q
  have hs₀ : 0 ≤ s₀ := sOf_nonneg N hq
  have hq' : PX N s₀ = q := PX_sOf N hq
  set m := min (μ / 2) (δ / 2)
  have hmμ : m ≤ μ / 2 := min_le_left _ _
  have hmδ : m ≤ δ / 2 := min_le_right _ _
  rw [← hq', dist_PX_σ N hs₀, ← hy, norm_add_sub_add, max_lt_iff] at hqd
  have h0 := tri_nonneg s₀
  have h1 := tri_le_one s₀
  have habs : |tri s₀ - y| < m := abs_lt_of_norm_coe_lt hqd.1 (by
    rw [abs_lt]; constructor <;> linarith)
  have habs' := abs_lt.1 habs
  obtain ⟨c, ε', -, hcb, hbr⟩ := exists_branch hs₀
  refine ⟨fun t => PX N (c + ε' * (tri s₀ + e * (t - b))),
    ((continuous_PX N).comp (by fun_prop)).continuousOn, ?_, fun t ht => ?_⟩
  · simp only [sub_self, mul_zero, add_zero, hcb, hq']
  have hYt := hY t ht
  have hτ : tri s₀ + e * (t - b) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  obtain ⟨htri, hp0, hp1⟩ := hbr _ hτ
  refine ⟨⟨_, hp0, rfl⟩, ?_⟩
  rw [dist_PX_σ N hp0, htri, chart_path hy t, norm_add_sub_add, max_lt_iff]
  constructor
  · refine lt_of_le_of_lt (norm_coe_le_abs _) ?_
    rw [show tri s₀ + e * (t - b) - (y + e * (t - b)) = tri s₀ - y by ring]
    linarith
  · have := hgt_le_two_mul N hs₀ hp0 hp1
    linarith [hqd.2]

/-- Property (f), in the form used for the final step: a closed subset of the circle which is a
limit of connected subsets of the `n`-th ray satisfies the one-side condition at `z n`. -/
theorem oneSide (n : ℕ) {A : Set X} (hA : IsClosed A) (hAS : A ⊆ SX)
    (happrox : ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX n ∧ L ⊆ thickening ε A ∧
      A ⊆ thickening ε L) :
    OneSide (θX '' A) (z n) := by
  intro y₁ y y₂ hy₁ hy₁y hyy₂ hy₂ ⟨a₁, ha₁, ha₁θ⟩ ⟨a₂, ha₂, ha₂θ⟩
  by_contra hnot
  set p := σ (z n + (y : Circ))
  have hpA : p ∉ A := fun h => hnot ⟨p, h, rfl⟩
  have hd : 0 < infDist p A := (hA.notMem_iff_infDist_pos ⟨a₁, ha₁⟩).1 hpA
  set ε := min (infDist p A / 2) (min (y₁ / 2) (min ((y - y₁) / 2)
    (min ((y₂ - y) / 2) ((1 - y₂) / 2))))
  have hε : 0 < ε := by
    simp only [ε, lt_min_iff]; refine ⟨by linarith, by linarith, by linarith, by linarith,
      by linarith⟩
  have hεd : ε ≤ infDist p A / 2 := min_le_left _ _
  have hε1 : ε ≤ y₁ / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have hε2 : ε ≤ (y - y₁) / 2 :=
    (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have hε3 : ε ≤ (y₂ - y) / 2 :=
    (min_le_right _ _).trans ((min_le_right _ _).trans ((min_le_right _ _).trans
      (min_le_left _ _)))
  have hε4 : ε ≤ (1 - y₂) / 2 :=
    (min_le_right _ _).trans ((min_le_right _ _).trans ((min_le_right _ _).trans
      (min_le_right _ _)))
  obtain ⟨L, hLc, hLR, hLA, hAL⟩ := happrox ε hε
  -- points of `L` near `a₁` and `a₂`
  have near : ∀ {a : X} {w : ℝ}, a ∈ A → θX a = z n + (w : Circ) → ε < w → w < 1 - ε →
      ∃ l ∈ L, |tri (sOf n l) - w| < ε := by
    intro a w ha haθ hw₀ hw₁
    obtain ⟨l, hl, hal⟩ := mem_thickening_iff.1 (hAL ha)
    have hl0 := sOf_nonneg n (hLR hl)
    have ha' : a = σ (z n + (w : Circ)) := by rw [← haθ, σ_θX (hAS ha)]
    refine ⟨l, hl, (abs_tri_sub_lt (n := n) hl0 hw₀ hw₁ ?_).1⟩
    rw [PX_sOf n (hLR hl), ← ha', dist_comm]; exact hal
  obtain ⟨l₁, hl₁, h₁⟩ := near ha₁ ha₁θ (by linarith) (by linarith)
  obtain ⟨l₂, hl₂, h₂⟩ := near ha₂ ha₂θ (by linarith) (by linarith)
  rw [abs_lt] at h₁ h₂
  -- the intermediate value theorem
  have hsub : uIcc (sOf n l₁) (sOf n l₂) ⊆ sOf n '' L := by
    have hpc := hLc.isPreconnected.image _ ((continuousOn_sOf n).mono hLR)
    rcases le_total (sOf n l₁) (sOf n l₂) with h | h
    · rw [uIcc_of_le h]; exact hpc.Icc_subset ⟨l₁, hl₁, rfl⟩ ⟨l₂, hl₂, rfl⟩
    · rw [uIcc_of_ge h]; exact hpc.Icc_subset ⟨l₂, hl₂, rfl⟩ ⟨l₁, hl₁, rfl⟩
  have hyI : y ∈ uIcc (tri (sOf n l₁)) (tri (sOf n l₂)) :=
    mem_uIcc.2 (Or.inl ⟨by linarith, by linarith⟩)
  obtain ⟨s, hs, hts⟩ := intermediate_value_uIcc continuous_tri.continuousOn hyI
  obtain ⟨l, hl, rfl⟩ := hsub hs
  have hl0 := sOf_nonneg n (hLR hl)
  obtain ⟨a, ha, hla⟩ := mem_thickening_iff.1 (hLA hl)
  have hh : hgt n (sOf n l) < ε := by
    have := hgt_le_dist n hl0 (hAS ha)
    rw [PX_sOf n (hLR hl)] at this
    linarith
  have hlp : dist l p < ε := by
    rw [← PX_sOf n (hLR hl), dist_PX_σ n hl0, hts, sub_self, norm_zero,
      max_eq_right (hgt_pos n hl0).le]
    exact hh
  have := infDist_le_dist_of_mem (x := p) ha
  have := dist_triangle p l a
  rw [dist_comm] at hlp
  linarith

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum
