/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.WageSup

/-!
# Inf-convolutions of the supremum function

On the Cantor space `ℕ → Bool` with the first-difference distance `cdist`, the inf-convolution
`convS t y = ⨅ z, sup01 z + cdist y z / t` (for `t > 0`) is a continuous approximation of the
lower semicontinuous function `sup01` from below:

* `convS_le_sup01`, `convS_nonneg`: `0 ≤ convS t y ≤ sup01 y`;
* `abs_convS_sub_le`: an explicit modulus of continuity in `(t, y)` for `t` bounded below;
* `exists_lt_convS`: as `y → x` and `t → 0⁺`, `convS t y` is eventually above `sup01 x - ε`
  (this uses only lower semicontinuity of `sup01`).

These are the ingredients for the continuous function on Wage's product whose two level sets
cannot be separated by a clopen set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-! ### The first-difference distance -/

/-- The first-difference distance `(1/2)^n` on the Cantor space, `n` the first index of
disagreement. -/
def cdist (x y : ℕ → Bool) : ℝ := @dist _ PiNat.dist x y

theorem cdist_self (x : ℕ → Bool) : cdist x x = 0 := PiNat.dist_self x

theorem cdist_comm (x y : ℕ → Bool) : cdist x y = cdist y x := PiNat.dist_comm x y

theorem cdist_nonneg (x y : ℕ → Bool) : 0 ≤ cdist x y := PiNat.dist_nonneg x y

theorem cdist_le_one (x y : ℕ → Bool) : cdist x y ≤ 1 := PiNat.dist_le_one x y

theorem cdist_triangle (x y z : ℕ → Bool) : cdist x z ≤ cdist x y + cdist y z :=
  PiNat.dist_triangle x y z

theorem cdist_pos {x y : ℕ → Bool} (h : x ≠ y) : 0 < cdist x y :=
  lt_of_le_of_ne (cdist_nonneg x y) fun h' => h (PiNat.eq_of_dist_eq_zero x y h'.symm)

/-- Small `cdist`-balls are Cantor neighbourhoods. -/
theorem eventually_cdist_lt (x : ℕ → Bool) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ y in 𝓝 x, cdist y x < ε := by
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  refine Filter.mem_of_superset ((PiNat.isOpen_cylinder (fun _ : ℕ => Bool) x N).mem_nhds
    (PiNat.self_mem_cylinder x N)) fun y hy => ?_
  exact lt_of_le_of_lt (PiNat.mem_cylinder_iff_dist_le.mp hy) hN

/-- `cdist`-balls refine Cantor neighbourhoods. -/
theorem exists_cdist_lt_subset {x : ℕ → Bool} {U : Set (ℕ → Bool)} (hU : U ∈ 𝓝 x) :
    ∃ δ > 0, ∀ y, cdist y x < δ → y ∈ U := by
  obtain ⟨N, hN⟩ := mem_nhds_cantor_iff.mp hU
  refine ⟨(1 / 2) ^ N, by positivity, fun y hy => hN ?_⟩
  exact PiNat.mem_cylinder_iff_dist_le.mpr hy.le

theorem continuous_cdist : Continuous fun p : (ℕ → Bool) × (ℕ → Bool) => cdist p.1 p.2 := by
  rw [continuous_iff_continuousAt]
  rintro ⟨x, y⟩
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  have h1 := (eventually_cdist_lt x (half_pos hε)).prod_nhds (eventually_cdist_lt y (half_pos hε))
  filter_upwards [h1] with p hp
  obtain ⟨hp1, hp2⟩ := hp
  rw [Real.dist_eq, abs_lt]
  have t1 := cdist_triangle p.1 x p.2
  have t2 := cdist_triangle x y p.2
  have t3 := cdist_triangle x p.1 y
  have t4 := cdist_triangle p.1 p.2 y
  have c1 := cdist_comm p.2 y
  have c2 := cdist_comm x p.1
  constructor <;> linarith

/-! ### The inf-convolution -/

/-- The inf-convolution of `sup01` at scale `t`. -/
def convS (t : ℝ) (y : ℕ → Bool) : ℝ := ⨅ z, (sup01 z + cdist y z / t)

theorem bddBelow_convS {t : ℝ} (ht : 0 < t) (y : ℕ → Bool) :
    BddBelow (range fun z => sup01 z + cdist y z / t) :=
  ⟨0, by rintro _ ⟨z, rfl⟩; exact add_nonneg (sup01_nonneg z) (div_nonneg (cdist_nonneg _ _)
    ht.le)⟩

theorem convS_le {t : ℝ} (ht : 0 < t) (y z : ℕ → Bool) :
    convS t y ≤ sup01 z + cdist y z / t :=
  ciInf_le (bddBelow_convS ht y) z

theorem convS_le_sup01 {t : ℝ} (ht : 0 < t) (y : ℕ → Bool) : convS t y ≤ sup01 y := by
  simpa [cdist_self] using convS_le ht y y

theorem le_convS {t c : ℝ} {y : ℕ → Bool} (h : ∀ z, c ≤ sup01 z + cdist y z / t) :
    c ≤ convS t y :=
  le_ciInf h

theorem convS_nonneg {t : ℝ} (ht : 0 < t) (y : ℕ → Bool) : 0 ≤ convS t y :=
  le_convS fun z => add_nonneg (sup01_nonneg z) (div_nonneg (cdist_nonneg _ _) ht.le)

/-- One-sided modulus of continuity of the inf-convolution. -/
theorem convS_le_convS_add {t t' : ℝ} (ht : 0 < t) (y y' : ℕ → Bool) :
    convS t y ≤ convS t' y' + cdist y y' / t + |1 / t - 1 / t'| := by
  have key : ∀ z, convS t y - cdist y y' / t - |1 / t - 1 / t'| ≤ sup01 z + cdist y' z / t' := by
    intro z
    have h1 := convS_le ht y z
    have htri : cdist y z / t ≤ cdist y y' / t + cdist y' z / t := by
      rw [← add_div]; exact div_le_div_of_nonneg_right (cdist_triangle _ _ _) ht.le
    have h2 : cdist y' z / t ≤ cdist y' z / t' + |1 / t - 1 / t'| := by
      have hd := cdist_nonneg y' z
      have hd1 := cdist_le_one y' z
      have e : cdist y' z / t - cdist y' z / t' = cdist y' z * (1 / t - 1 / t') := by ring
      have : cdist y' z * (1 / t - 1 / t') ≤ |1 / t - 1 / t'| := by
        calc cdist y' z * (1 / t - 1 / t') ≤ cdist y' z * |1 / t - 1 / t'| :=
              mul_le_mul_of_nonneg_left (le_abs_self _) hd
          _ ≤ 1 * |1 / t - 1 / t'| := mul_le_mul_of_nonneg_right hd1 (abs_nonneg _)
          _ = |1 / t - 1 / t'| := one_mul _
      linarith
    linarith
  have := le_convS (t := t') key
  linarith

/-- Two-sided modulus of continuity of the inf-convolution. -/
theorem abs_convS_sub_le {t t' : ℝ} (ht : 0 < t) (ht' : 0 < t') (y y' : ℕ → Bool) :
    |convS t y - convS t' y'| ≤ cdist y y' / t + cdist y y' / t' + |1 / t - 1 / t'| := by
  have h1 := convS_le_convS_add (t' := t') ht y y'
  have h2 := convS_le_convS_add (t' := t) ht' y' y
  rw [cdist_comm y' y, abs_sub_comm (1 / t') (1 / t)] at h2
  have p1 : 0 ≤ cdist y y' / t := div_nonneg (cdist_nonneg _ _) ht.le
  have p2 : 0 ≤ cdist y y' / t' := div_nonneg (cdist_nonneg _ _) ht'.le
  rw [abs_le]; constructor <;> linarith

/-- Joint continuity of the inf-convolution in the scale and the point, along any filter, for a
positive limiting scale. -/
theorem tendsto_convS {α : Type*} {l : Filter α} {t : α → ℝ} {y : α → ℕ → Bool} {t₀ : ℝ}
    {y₀ : ℕ → Bool} (ht₀ : 0 < t₀) (ht : Tendsto t l (𝓝 t₀)) (hy : Tendsto y l (𝓝 y₀)) :
    Tendsto (fun a => convS (t a) (y a)) l (𝓝 (convS t₀ y₀)) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hpos : ∀ᶠ a in l, t₀ / 2 < t a := ht.eventually (lt_mem_nhds (half_lt_self ht₀))
  have hinv : Tendsto (fun a => 1 / t a) l (𝓝 (1 / t₀)) :=
    (tendsto_const_nhds.div ht ht₀.ne')
  have hinv' : ∀ᶠ a in l, |1 / t a - 1 / t₀| < ε / 3 := by
    have := hinv.eventually (Metric.ball_mem_nhds _ (by positivity : 0 < ε / 3))
    filter_upwards [this] with a ha
    rwa [Real.dist_eq] at ha
  have δpos : 0 < ε * t₀ / 12 := by positivity
  have hd : ∀ᶠ a in l, cdist (y a) y₀ < ε * t₀ / 12 :=
    hy.eventually (eventually_cdist_lt y₀ δpos)
  filter_upwards [hpos, hinv', hd] with a hta hia hda
  have hta0 : 0 < t a := by linarith
  have key := abs_convS_sub_le hta0 ht₀ (y a) y₀
  rw [Real.dist_eq]
  have e1 : cdist (y a) y₀ / t a ≤ ε / 6 := by
    rw [div_le_iff₀ hta0]
    have : ε / 6 * (t₀ / 2) ≤ ε / 6 * t a := by
      apply mul_le_mul_of_nonneg_left hta.le; positivity
    nlinarith
  have e2 : cdist (y a) y₀ / t₀ ≤ ε / 6 := by
    rw [div_le_iff₀ ht₀]; nlinarith
  rw [abs_sub_comm (1 / t a) (1 / t₀)] at key
  rw [abs_sub_comm (1 / t₀) (1 / t a)] at key
  linarith

/-- **Lower bound near the diagonal.** As `y → x` and `t → 0⁺`, the inf-convolution at `y` is
eventually above `sup01 x - ε`. -/
theorem exists_lt_convS (x : ℕ → Bool) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y t, cdist y x < δ → 0 < t → t < δ → sup01 x - ε < convS t y := by
  have hlsc := lowerSemicontinuous_sup01 x (sup01 x - ε / 2) (by linarith)
  obtain ⟨δ, hδ, hball⟩ := exists_cdist_lt_subset hlsc
  refine ⟨min (δ / 2) (δ / 4), by positivity, fun y t hy ht htδ => ?_⟩
  have hy' : cdist y x < δ / 2 := hy.trans_le (min_le_left _ _)
  have ht' : t < δ / 4 := htδ.trans_le (min_le_right _ _)
  have key : ∀ z, sup01 x - ε / 2 ≤ sup01 z + cdist y z / t := by
    intro z
    by_cases hz : cdist z x < δ
    · have := hball z hz
      have : 0 ≤ cdist y z / t := div_nonneg (cdist_nonneg _ _) ht.le
      simp only [mem_ofPred_eq] at *
      linarith
    · push Not at hz
      have hyz : δ / 2 ≤ cdist y z := by
        have := cdist_triangle z y x
        rw [cdist_comm z y] at this
        linarith
      have h2 : 1 ≤ cdist y z / t := by
        rw [le_div_iff₀ ht]; linarith
      have := sup01_le_one x
      have := sup01_nonneg z
      linarith
  have := le_convS key
  linarith

end TopologyByExample.Dimension.Wage
