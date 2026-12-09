/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.BaseDyn

/-!
# Observables on the punctured fibre, part 1: depth, index, renormalisation

On the punctured fibre `E' = E ∖ {e}` of the base continuum we study the restriction `gE` of the
base map. A thread `y ∈ E'` has a depth `d` (its coordinates vanish up to level `d`) and an index
`j = jIdx y` with `y (d + 1) = 2 j / deg d`, `1 ≤ j ≤ deg d / 2`. The depth and the index are
locally constant on `E'` (`eventually_depth_jIdx_eq`), because the coordinates of the threads of
`E` at a fixed level form a discrete set (`coord_eq_of_abs_sub_lt`).

The set `R⁻ = {j = deg d / 2}` is where the coordinate above the depth equals `1`: there the base
map raises the depth by one (`depth_gmap_of_isRm`). On its complement `R⁺` the base map keeps the
depth and sends `j` to `2 j` or `deg d - 2 j` (`depth_gmap_of_not_isRm`, `jIdx_gmap_of_not_isRm`).

The renormalisation `theta d` moves a thread down by `d` levels, recomputing its coordinates with
the bonds of the shifted levels; it commutes with the base map (`theta_gmap`) and sends a thread of
depth `d` into `E`. On `R⁺` the witness prime `wit` (the least prime factor of the odd part
`deg d / 2` not dividing `j`) is invariant under the base map (`wit_gmap_of_not_isRm`), and the
level-`p` index of the renormalised thread is prime to the witness prime `p`
(`not_dvd_Jlev_theta`).

The construction is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real Filter Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Generalities -/

/-- A locally constant function is continuous. -/
theorem continuous_of_eventually_eq {X β : Type*} [TopologicalSpace X] [TopologicalSpace β]
    {f : X → β} (h : ∀ x, ∀ᶠ x' in 𝓝 x, f x' = f x) : Continuous f :=
  continuous_iff_continuousAt.mpr fun x ↦ by
    exact tendsto_nhds_of_eventually_eq (h x)

/-- The real-valued coordinate functions of the base are continuous. -/
theorem continuous_coord (k : ℕ) : Continuous fun x : Base ↦ (x.val k : ℝ) :=
  continuous_subtypeVal.comp ((continuous_apply k).comp continuous_subtypeVal)

/-- The fold equals `2 - y` on `[1, 2]`. -/
theorem fold_of_one_le {y : ℝ} (h1 : 1 ≤ y) (h2 : y ≤ 2) : fold y = 2 - y := by
  rw [← fold_neg, ← fold_add_two, show -y + 2 = 2 - y by ring]
  exact fold_of_mem ⟨by linarith, by linarith⟩

/-- `fold` at an even multiple of an integer over a number is that number when in range. -/
theorem fold_two_mul_div {m n : ℕ} (hn : 0 < n) (hm : 2 * m ≤ n) :
    fold (2 * m / n) = 2 * m / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  refine fold_of_mem ⟨by positivity, ?_⟩
  rw [div_le_one hn']
  exact_mod_cast hm

/-! ### The punctured fibre -/

/-- The punctured fibre `E ∖ {e}`. -/
abbrev E' : Type := {y : Base // y ∈ E ∧ y ≠ e}

/-- The base map preserves `E`. -/
theorem gmap_mem_E {x : Base} (hx : x ∈ E) : gmap x ∈ E := by
  change (fold (2 * (x.val 0 : ℝ))) = 0
  rw [show (x.val 0 : ℝ) = 0 from hx, mul_zero, fold_zero]

/-- The point `e` lies in `E`. -/
theorem e_mem_E : e ∈ E := rfl

/-- `E` is closed. -/
theorem isClosed_E : IsClosed E := isClosed_eq (continuous_coord 0) continuous_const

/-- The restriction of the base map to the punctured fibre. -/
def gE : C(E', E') where
  toFun y := ⟨gmap y.val, gmap_mem_E y.property.1,
    fun h ↦ y.property.2 ((gmap_eq_e_iff _).mp h)⟩
  continuous_toFun := (gmap.continuous.comp continuous_subtypeVal).subtype_mk _

/-- The values of `gE`. -/
@[simp] theorem gE_val (y : E') : (gE y).val = gmap y.val := rfl

/-- The iterates of `gE` are the iterates of the base map. -/
theorem iterate_gE_val (t : ℕ) (y : E') : (gE^[t] y).val = gmap^[t] y.val := by
  induction t generalizing y with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply, ih, Function.iterate_succ_apply, gE_val]

/-! ### Integer coordinates on `E` -/

/-- The level-`k` index of a thread: `⌊N k x_k / 2⌋`. For `x ∈ E`, `x_k = 2 Jlev k x / N k`. -/
def Jlev (k : ℕ) (x : Base) : ℕ := ⌊(N k : ℝ) * (x.val k : ℝ) / 2⌋₊

/-- The coordinates of a thread of `E` in terms of its level index. -/
theorem coord_eq_Jlev {x : Base} (hx : x ∈ E) (k : ℕ) :
    (x.val k : ℝ) = 2 * Jlev k x / N k ∧ 2 * Jlev k x ≤ N k := by
  obtain ⟨J, hJ, hxJ⟩ := exists_nat_coord_of_mem_E hx k
  have hN : (0 : ℝ) < N k := by exact_mod_cast N_pos k
  have : Jlev k x = J := by
    rw [Jlev, hxJ, show (N k : ℝ) * (2 * J / N k) / 2 = J by field_simp, Nat.floor_natCast]
  rw [this]
  exact ⟨hxJ, hJ⟩

/-- Two threads of `E` with the same level index have the same coordinate there. -/
theorem coord_eq_of_Jlev_eq {x x' : Base} (hx : x ∈ E) (hx' : x' ∈ E) {k : ℕ}
    (h : Jlev k x = Jlev k x') : x.val k = x'.val k := by
  apply Subtype.ext
  rw [(coord_eq_Jlev hx k).1, (coord_eq_Jlev hx' k).1, h]

/-- The coordinates of the threads of `E` at a fixed level form a discrete set. -/
theorem coord_eq_of_abs_sub_lt {x x' : Base} (hx : x ∈ E) (hx' : x' ∈ E) {k : ℕ}
    (h : |(x.val k : ℝ) - x'.val k| < 2 / N k) : x.val k = x'.val k := by
  apply coord_eq_of_Jlev_eq hx hx'
  have hN : (0 : ℝ) < N k := by exact_mod_cast N_pos k
  rw [(coord_eq_Jlev hx k).1, (coord_eq_Jlev hx' k).1, ← sub_div, abs_div, abs_of_pos hN,
    div_lt_div_iff_of_pos_right hN, ← mul_sub, abs_mul, abs_two] at h
  have h1 : |(Jlev k x : ℝ) - Jlev k x'| < 1 := by linarith
  rw [abs_lt] at h1
  have a : (Jlev k x : ℤ) < Jlev k x' + 1 := by
    exact_mod_cast (by linarith : (Jlev k x : ℝ) < Jlev k x' + 1)
  have b : (Jlev k x' : ℤ) < Jlev k x + 1 := by
    exact_mod_cast (by linarith : (Jlev k x' : ℝ) < Jlev k x + 1)
  omega

/-- Equal coordinates at a level give equal coordinates at every lower level. -/
theorem coord_eq_of_le {x x' : Base} {k : ℕ} (h : x.val k = x'.val k) {ℓ : ℕ} (hℓ : ℓ ≤ k) :
    x.val ℓ = x'.val ℓ := by
  rw [coord_eq_gfold_Nrel x ℓ (k - ℓ), coord_eq_gfold_Nrel x' ℓ (k - ℓ),
    Nat.add_sub_cancel' hℓ, h]

/-- Near a thread of `E`, the threads of `E` agree with it up to any given level. -/
theorem eventually_coord_eq (x : Base) (hx : x ∈ E) (k : ℕ) :
    ∀ᶠ x' in 𝓝 x, x' ∈ E → ∀ ℓ ≤ k, x'.val ℓ = x.val ℓ := by
  have hN : (0 : ℝ) < 2 / N k := by have := N_pos k; positivity
  filter_upwards [(continuous_coord k).tendsto x (Metric.ball_mem_nhds _ hN)] with x' hx' hE
  intro ℓ hℓ
  refine coord_eq_of_le (coord_eq_of_abs_sub_lt hE hx ?_) hℓ
  simpa [Real.dist_eq] using hx'

/-- Near a point of `E'`, the points of `E'` agree with it up to any given level. -/
theorem eventually_coord_eq' (y : E') (k : ℕ) :
    ∀ᶠ y' in 𝓝 y, ∀ ℓ ≤ k, y'.val.val ℓ = y.val.val ℓ := by
  have := (continuous_subtypeVal.tendsto y).eventually (eventually_coord_eq y.val y.property.1 k)
  filter_upwards [this] with y' hy'
  exact hy' y'.property.1

/-! ### Depth and index -/

/-- Characterisation of the depth by the first nonzero coordinate. -/
theorem depth_eq_of {x : Base} {d : ℕ} (hd : (x.val (d + 1) : ℝ) ≠ 0)
    (hlow : ∀ n < d, (x.val (n + 1) : ℝ) = 0) : depth x = d := by
  have h : ∃ ℓ : ℕ, (x.val (ℓ + 1) : ℝ) ≠ 0 := ⟨d, hd⟩
  simp only [depth, h, ↓reduceDIte]
  rw [Nat.find_eq_iff]
  exact ⟨hd, fun n hn hne ↦ hne (hlow n hn)⟩

/-- The depth is determined by the coordinates up to one level above it. -/
theorem depth_eq_of_coord_eq {x x' : Base} (hx : x ∈ E) (hne : x ≠ e)
    (h : ∀ i ≤ depth x + 1, x'.val i = x.val i) : depth x' = depth x := by
  apply depth_eq_of
  · rw [h _ le_rfl]
    exact (coord_depth_succ_pos hx hne).ne'
  · intro n hn
    rw [h (n + 1) (by omega)]
    exact coord_eq_zero_of_le_depth hx hne (by omega)

/-- The index of a thread: `⌊deg d * x (d + 1) / 2⌋` where `d` is its depth. -/
def jIdx (x : Base) : ℕ := ⌊(deg (depth x) : ℝ) * (x.val (depth x + 1) : ℝ) / 2⌋₊

/-- The index is determined by the coordinates up to one level above the depth. -/
theorem jIdx_eq_of_coord_eq {x x' : Base} (hx : x ∈ E) (hne : x ≠ e)
    (h : ∀ i ≤ depth x + 1, x'.val i = x.val i) : jIdx x' = jIdx x := by
  rw [jIdx, jIdx, depth_eq_of_coord_eq hx hne h, h _ le_rfl]

/-- The index of a thread whose coordinate above its depth is `2 m / deg d`. -/
theorem jIdx_eq_of {x : Base} {m : ℕ} (h : (x.val (depth x + 1) : ℝ) = 2 * m / deg (depth x)) :
    jIdx x = m := by
  have hD : (0 : ℝ) < deg (depth x) := by exact_mod_cast deg_pos _
  rw [jIdx, h, show (deg (depth x) : ℝ) * (2 * m / deg (depth x)) / 2 = m by field_simp,
    Nat.floor_natCast]

/-- The coordinate of a thread of `E'` above its depth is `2 j / deg d` with
`1 ≤ j ≤ deg d / 2`. -/
theorem coord_depth_succ_eq {x : Base} (hx : x ∈ E) (hne : x ≠ e) :
    (x.val (depth x + 1) : ℝ) = 2 * jIdx x / deg (depth x) ∧ 1 ≤ jIdx x ∧
      2 * jIdx x ≤ deg (depth x) := by
  set d := depth x
  have hpos := coord_depth_succ_pos hx hne
  have hle : (x.val (d + 1) : ℝ) ≤ 1 := (x.val (d + 1)).property.2
  have hD : (0 : ℝ) < deg d := by exact_mod_cast deg_pos _
  have h0 : fold (deg d * (x.val (d + 1) : ℝ)) = 0 := by
    have h1 := congrArg Subtype.val (x.property d)
    have h2 := coord_eq_zero_of_le_depth hx hne (le_refl d)
    simp only [bond, coe_gfold] at h1
    rw [h1, h2]
  obtain ⟨k, hk⟩ := fold_eq_zero_iff.mp h0
  have hk0 : (0 : ℝ) < k := by nlinarith
  have hk0' : 0 < k := by exact_mod_cast hk0
  have hkn : ((k.toNat : ℕ) : ℝ) = k := by exact_mod_cast Int.toNat_of_nonneg hk0'.le
  have hx' : (x.val (d + 1) : ℝ) = 2 * (k.toNat : ℕ) / deg d := by
    rw [hkn, eq_div_iff hD.ne']
    linarith
  have hj := jIdx_eq_of hx'
  rw [hj]
  refine ⟨hx', by omega, ?_⟩
  have : (2 * (k.toNat : ℕ) : ℝ) ≤ deg d := by rw [hkn]; nlinarith
  exact_mod_cast this

/-- Near a point of `E'`, the depth and the index are constant. -/
theorem eventually_depth_jIdx_eq (y : E') :
    ∀ᶠ y' in 𝓝 y, depth y'.val = depth y.val ∧ jIdx y'.val = jIdx y.val := by
  filter_upwards [eventually_coord_eq' y (depth y.val + 1)] with y' hy'
  exact ⟨depth_eq_of_coord_eq y.property.1 y.property.2 hy',
    jIdx_eq_of_coord_eq y.property.1 y.property.2 hy'⟩

/-- The depth is locally constant on `E'`. -/
theorem continuous_depth : Continuous fun y : E' ↦ depth y.val :=
  continuous_of_eventually_eq fun y ↦ (eventually_depth_jIdx_eq y).mono fun _ h ↦ h.1

/-- The index is locally constant on `E'`. -/
theorem continuous_jIdx : Continuous fun y : E' ↦ jIdx y.val :=
  continuous_of_eventually_eq fun y ↦ (eventually_depth_jIdx_eq y).mono fun _ h ↦ h.2

/-- The part `R⁻` of `E'`: the coordinate above the depth is `1`, i.e. `j = deg d / 2`. -/
def IsRm (x : Base) : Prop := jIdx x = deg (depth x) / 2

/-- On `E'`, `R⁻` is where the coordinate above the depth equals `1`. -/
theorem isRm_iff {x : Base} (hx : x ∈ E) (hne : x ≠ e) :
    IsRm x ↔ (x.val (depth x + 1) : ℝ) = 1 := by
  obtain ⟨h1, -, h3⟩ := coord_depth_succ_eq hx hne
  have hD : (0 : ℝ) < deg (depth x) := by exact_mod_cast deg_pos _
  have h2 := Nat.two_mul_div_two_of_even (even_deg (depth x))
  rw [IsRm, h1, div_eq_one_iff_eq hD.ne']
  constructor
  · intro h
    rw [h]
    exact_mod_cast h2
  · intro h
    have : 2 * jIdx x = deg (depth x) := by exact_mod_cast h
    omega

/-- The split `R⁻`/`R⁺` is locally constant on `E'`. -/
theorem continuous_isRm :
    Continuous fun y : E' ↦ decide (jIdx y.val = deg (depth y.val) / 2) :=
  continuous_of_eventually_eq fun y ↦ (eventually_depth_jIdx_eq y).mono fun y' h ↦ by
    simp only [h.1, h.2]

/-! ### The base map on `R⁻` and `R⁺` -/

/-- The coordinates of the base map vanish wherever the thread's do. -/
theorem gmap_coord_eq_zero {x : Base} {ℓ : ℕ} (h : (x.val ℓ : ℝ) = 0) :
    ((gmap x).val ℓ : ℝ) = 0 := by
  rw [gmap_apply, coe_gfold, h, mul_zero, fold_zero]

/-- On `R⁻` the base map raises the depth by one. -/
theorem depth_gmap_of_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : IsRm x) :
    depth (gmap x) = depth x + 1 := by
  have h1 := (isRm_iff hx hne).mp h
  set d := depth x
  apply depth_eq_of
  · intro h0
    rw [gmap_apply, coe_gfold, Nat.cast_ofNat] at h0
    have hev : Even (deg (d + 1)) := even_deg _
    have hb := congrArg Subtype.val (x.property (d + 1))
    simp only [bond, coe_gfold] at hb
    rcases eq_zero_or_one_of_fold_two_mul (x.val (d + 1 + 1)).property h0 with h2 | h2
    · rw [h2, mul_zero, fold_zero, h1] at hb
      norm_num at hb
    · rw [h2, mul_one, h1] at hb
      have := fold_natCast_mul_intCast_of_even hev 1
      push_cast at this
      rw [mul_one] at this
      rw [this] at hb
      norm_num at hb
  · intro n hn
    rcases (show n + 1 ≤ d ∨ n = d by omega) with hn' | rfl
    · exact gmap_coord_eq_zero (coord_eq_zero_of_le_depth hx hne hn')
    · rw [gmap_apply, coe_gfold, h1, Nat.cast_ofNat, mul_one]
      simpa using fold_intCast_mul_two 1

/-- The odd part of a bonding degree. -/
theorem two_mul_deg_div_two (d : ℕ) : 2 * (deg d / 2) = deg d :=
  Nat.two_mul_div_two_of_even (even_deg d)

/-- On `E'`, `R⁺` means `j < deg d / 2`. -/
theorem jIdx_lt_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    jIdx x < deg (depth x) / 2 := by
  have := (coord_depth_succ_eq hx hne).2.2
  unfold IsRm at h
  have := two_mul_deg_div_two (depth x)
  omega

/-- The new index under the base map on `R⁺`. -/
def jNext (q j : ℕ) : ℕ := if 2 * j ≤ q then 2 * j else 2 * q - 2 * j

/-- The coordinate above the depth on `R⁺`, after the base map. -/
theorem gmap_coord_depth_succ_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e)
    (h : ¬ IsRm x) :
    ((gmap x).val (depth x + 1) : ℝ) = 2 * jNext (deg (depth x) / 2) (jIdx x) / deg (depth x) := by
  obtain ⟨h1, h2, h3⟩ := coord_depth_succ_eq hx hne
  set d := depth x
  set j := jIdx x
  set q := deg d / 2
  have hq : 2 * q = deg d := two_mul_deg_div_two d
  have hjq : j < q := jIdx_lt_of_not_isRm hx hne h
  have hD : (0 : ℝ) < deg d := by exact_mod_cast deg_pos _
  rw [gmap_apply, coe_gfold, h1, Nat.cast_ofNat, jNext]
  have hqR : (deg d : ℝ) = 2 * q := by rw [← hq]; push_cast; ring
  split_ifs with hj
  · rw [show (2 : ℝ) * (2 * j / deg d) = 2 * ((2 * j : ℕ) : ℝ) / deg d by push_cast; ring]
    exact fold_two_mul_div (deg_pos d) (by omega)
  · rw [fold_of_one_le]
    · rw [Nat.cast_sub (by omega)]
      push_cast
      rw [hqR]
      have : (0 : ℝ) < q := by rw [hqR] at hD; linarith
      field_simp
    · rw [hqR]
      have hq0 : (0 : ℝ) < q := by rw [hqR] at hD; linarith
      rw [show (2 : ℝ) * (2 * j / (2 * q)) = 2 * j / q by field_simp, le_div_iff₀ hq0]
      have : q ≤ 2 * j := by omega
      have : (q : ℝ) ≤ 2 * j := by exact_mod_cast this
      linarith
    · rw [hqR]
      have hq0 : (0 : ℝ) < q := by rw [hqR] at hD; linarith
      rw [show (2 : ℝ) * (2 * j / (2 * q)) = 2 * j / q by field_simp, div_le_iff₀ hq0]
      have : 2 * j ≤ 2 * q := by omega
      exact_mod_cast this

/-- The new index on `R⁺` stays in `[1, q)` (the odd part `q` is odd). -/
theorem jNext_bounds {q j : ℕ} (hq : Odd q) (h1 : 1 ≤ j) (h2 : j < q) :
    1 ≤ jNext q j ∧ jNext q j < q := by
  obtain ⟨r, rfl⟩ := hq
  unfold jNext
  split_ifs <;> omega

/-- On `R⁺` the base map keeps the depth. -/
theorem depth_gmap_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    depth (gmap x) = depth x := by
  obtain ⟨-, h2, -⟩ := coord_depth_succ_eq hx hne
  have hjq : jIdx x < deg (depth x) / 2 := by
    have := (coord_depth_succ_eq hx hne).2.2
    unfold IsRm at h
    have := two_mul_deg_div_two (depth x)
    omega
  have hb := jNext_bounds (odd_deg_div_two (depth x)) h2 hjq
  apply depth_eq_of
  · rw [gmap_coord_depth_succ_of_not_isRm hx hne h]
    have : (0 : ℝ) < jNext (deg (depth x) / 2) (jIdx x) := by exact_mod_cast hb.1
    have hD : (0 : ℝ) < deg (depth x) := by exact_mod_cast deg_pos _
    positivity
  · intro n hn
    exact gmap_coord_eq_zero (coord_eq_zero_of_le_depth hx hne (by omega))

/-- On `R⁺` the base map sends the index `j` to `jNext q j`. -/
theorem jIdx_gmap_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    jIdx (gmap x) = jNext (deg (depth x) / 2) (jIdx x) := by
  apply jIdx_eq_of
  rw [depth_gmap_of_not_isRm hx hne h]
  exact gmap_coord_depth_succ_of_not_isRm hx hne h

/-- `R⁺` is forward invariant under the base map. -/
theorem not_isRm_gmap {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    ¬ IsRm (gmap x) := by
  have hb := jNext_bounds (odd_deg_div_two (depth x)) (coord_depth_succ_eq hx hne).2.1
    (jIdx_lt_of_not_isRm hx hne h)
  unfold IsRm
  rw [jIdx_gmap_of_not_isRm hx hne h, depth_gmap_of_not_isRm hx hne h]
  omega

/-! ### Renormalisation -/

/-- The total degree divides the relative degree at any shift. -/
theorem N_dvd_Nrel (d i : ℕ) : N i ∣ Nrel d i := by
  rw [N_eq_Nrel, Nrel, Nrel]
  exact Finset.prod_dvd_prod_of_dvd _ _ fun k _ ↦ deg_dvd_deg (by omega)

/-- Peeling off the top bond of a relative degree. -/
theorem Nrel_succ (d i : ℕ) : Nrel d (i + 1) = Nrel d i * deg (d + i) :=
  Finset.prod_range_succ _ _

/-- Peeling off the bottom bond of a relative degree. -/
theorem Nrel_succ' (d i : ℕ) : Nrel d (i + 1) = deg d * Nrel (d + 1) i := by
  rw [Nrel, Finset.prod_range_succ', Nrel, mul_comm]
  simp only [add_zero]
  congr 1
  exact Finset.prod_congr rfl fun k _ ↦ by rw [add_assoc, add_comm k 1]

/-- The degree identity behind the compatibility of the renormalisation. -/
theorem deg_mul_Nrel_div (d i : ℕ) :
    deg i * (Nrel d (i + 1) / N (i + 1)) = Nrel d i / N i * deg (d + i) := by
  obtain ⟨a, ha⟩ := N_dvd_Nrel d i
  obtain ⟨b, hb⟩ := deg_dvd_deg (Nat.le_add_left i d)
  have hNi := N_pos i
  have hdi := deg_pos i
  have e1 : Nrel d i / N i = a := by rw [ha, Nat.mul_div_cancel_left _ hNi]
  have e2 : Nrel d (i + 1) / N (i + 1) = a * b := by
    rw [Nrel_succ, ha, hb, N, show N i * a * (deg i * b) = N i * deg i * (a * b) by ring,
      Nat.mul_div_cancel_left _ (Nat.mul_pos hNi hdi)]
  rw [e1, e2, hb]
  ring

/-- The renormalisation by `d` levels: `(theta d x)_i = gfold (Nrel d i / N i) (x_(d+i))`. -/
def theta (d : ℕ) : C(Base, Base) where
  toFun x := ⟨fun i ↦ gfold (Nrel d i / N i) (x.val (d + i)), fun i ↦ by
    change gfold (deg i) (gfold (Nrel d (i + 1) / N (i + 1)) (x.val (d + (i + 1)))) =
      gfold (Nrel d i / N i) (x.val (d + i))
    rw [gfold_comp, deg_mul_Nrel_div, ← gfold_comp, ← add_assoc]
    congr 1
    exact x.property (d + i)⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦
      (gfold _).continuous.comp ((continuous_apply _).comp continuous_subtypeVal)

/-- The coordinates of the renormalisation. -/
theorem theta_apply (d : ℕ) (x : Base) (i : ℕ) :
    (theta d x).val i = gfold (Nrel d i / N i) (x.val (d + i)) := rfl

/-- The renormalisation commutes with the base map. -/
theorem theta_gmap (d : ℕ) (x : Base) : theta d (gmap x) = gmap (theta d x) := by
  apply Subtype.ext
  funext i
  change gfold _ (gfold 2 _) = gfold 2 (gfold _ _)
  exact gfold_comm _ _ _

/-- The renormalisation commutes with the iterates of the base map. -/
theorem theta_iterate_gmap (d t : ℕ) (x : Base) :
    theta d (gmap^[t] x) = gmap^[t] (theta d x) := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply, ih, theta_gmap, ← Function.iterate_succ_apply,
      Function.iterate_succ_apply']

/-- Coordinate `0` of the renormalisation by `d` is coordinate `d`. -/
theorem theta_apply_zero (d : ℕ) (x : Base) : ((theta d x).val 0 : ℝ) = x.val d := by
  rw [theta_apply, coe_gfold]
  simp only [Nrel, Finset.range_zero, Finset.prod_empty, N, Nat.div_one, Nat.cast_one, one_mul,
    add_zero]
  exact fold_of_mem (x.val d).property

/-- A thread of `E'`, renormalised by its depth, lies in `E`. -/
theorem theta_depth_mem_E {x : Base} (hx : x ∈ E) (hne : x ≠ e) : theta (depth x) x ∈ E := by
  change ((theta (depth x) x).val 0 : ℝ) = 0
  rw [theta_apply_zero]
  exact coord_eq_zero_of_le_depth hx hne le_rfl

/-! ### The witness prime -/

open Classical in
/-- The least natural number with a property (`0` if there is none). -/
def leastWith (P : ℕ → Prop) : ℕ := if h : ∃ n, P n then Nat.find h else 0

/-- If some number has the property, `leastWith` has it. -/
theorem leastWith_spec {P : ℕ → Prop} (h : ∃ n, P n) : P (leastWith P) := by
  classical
  simp only [leastWith, h, ↓reduceDIte]
  exact Nat.find_spec h

/-- The witness prime: the least prime factor of `q` not dividing `j`. -/
def wit (q j : ℕ) : ℕ := leastWith fun p ↦ p.Prime ∧ p ∣ q ∧ ¬ p ∣ j

/-- For squarefree `q` and `1 ≤ j < q`, the witness prime is a prime factor of `q` not dividing
`j`. -/
theorem wit_spec {q j : ℕ} (hq : Squarefree q) (h1 : 1 ≤ j) (h2 : j < q) :
    (wit q j).Prime ∧ wit q j ∣ q ∧ ¬ wit q j ∣ j := by
  unfold wit
  apply leastWith_spec (P := fun p ↦ p.Prime ∧ p ∣ q ∧ ¬ p ∣ j)
  by_contra hne
  push Not at hne
  have hqj : q ∣ j ^ q := dvd_pow_self_of_prime_dvd (by omega) (by omega) fun p hp hpq ↦
    hne p hp hpq
  have := (hq.dvd_pow_iff_dvd (by omega)).mp hqj
  have := Nat.le_of_dvd (by omega) this
  omega

/-- The witness prime only depends on which prime factors of `q` divide `j`. -/
theorem wit_congr {q j j' : ℕ} (h : ∀ p, p.Prime → p ∣ q → (p ∣ j' ↔ p ∣ j)) :
    wit q j' = wit q j := by
  unfold wit
  congr 1
  funext p
  apply propext
  constructor
  · rintro ⟨hp, hpq, hpj⟩
    exact ⟨hp, hpq, fun h' ↦ hpj ((h p hp hpq).mpr h')⟩
  · rintro ⟨hp, hpq, hpj⟩
    exact ⟨hp, hpq, fun h' ↦ hpj ((h p hp hpq).mp h')⟩

/-- An odd prime factor of `q` divides `jNext q j` iff it divides `j`. -/
theorem dvd_jNext_iff {q j p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hpq : p ∣ q) (hj : j < q) :
    p ∣ jNext q j ↔ p ∣ j := by
  have hc : Nat.Coprime p 2 := (Nat.coprime_primes hp Nat.prime_two).mpr hp2
  have h2j : p ∣ 2 * j ↔ p ∣ j := ⟨fun h ↦ hc.dvd_of_dvd_mul_left h, fun h ↦ h.mul_left 2⟩
  unfold jNext
  split_ifs
  · exact h2j
  · rw [← h2j]
    have h2q : p ∣ 2 * q := hpq.mul_left 2
    constructor
    · intro h
      have := Nat.dvd_sub h2q h
      rwa [Nat.sub_sub_self (by omega)] at this
    · intro h
      exact Nat.dvd_sub h2q h

/-- The odd part of a bonding degree is squarefree. -/
theorem squarefree_deg_div_two (d : ℕ) : Squarefree (deg d / 2) :=
  (squarefree_deg d).squarefree_of_dvd (Nat.div_dvd_of_dvd (even_iff_two_dvd.mp (even_deg d)))

/-- A prime factor of the odd part of a bonding degree is odd. -/
theorem ne_two_of_dvd_deg_div_two {p d : ℕ} (h : p ∣ deg d / 2) : p ≠ 2 := by
  rintro rfl
  exact (Nat.not_even_iff_odd.mpr (odd_deg_div_two d)) (even_iff_two_dvd.mpr h)

/-- On `R⁺` the witness prime is invariant under the base map. -/
theorem wit_gmap_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    wit (deg (depth (gmap x)) / 2) (jIdx (gmap x)) = wit (deg (depth x) / 2) (jIdx x) := by
  rw [depth_gmap_of_not_isRm hx hne h, jIdx_gmap_of_not_isRm hx hne h]
  exact wit_congr fun p hp hpq ↦ dvd_jNext_iff hp (ne_two_of_dvd_deg_div_two hpq) hpq
    (jIdx_lt_of_not_isRm hx hne h)

/-- On `R⁺` the witness prime is a prime factor of `deg d / 2` not dividing the index. -/
theorem wit_spec_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    (wit (deg (depth x) / 2) (jIdx x)).Prime ∧ wit (deg (depth x) / 2) (jIdx x) ∣ deg (depth x) / 2
      ∧ ¬ wit (deg (depth x) / 2) (jIdx x) ∣ jIdx x :=
  wit_spec (squarefree_deg_div_two _) (coord_depth_succ_eq hx hne).2.1
    (jIdx_lt_of_not_isRm hx hne h)

/-! ### The mod-`p` property of the renormalised thread -/

/-- **The mod-`p` fact.** Let `x ∈ E'` have depth `d` and index `j`, let `p` be a prime dividing
`deg d` and `N i` (for some level `i ≥ 1`), and suppose `p ∤ j`. Then the level-`i` index of the
renormalised thread `theta d x` is prime to `p`. (Its level-`i` index is congruent to
`± (j + u deg d)` modulo `N i`.) -/
theorem not_dvd_Jlev_theta {x : Base} (hx : x ∈ E) (hne : x ≠ e) {i p : ℕ} (hi : 1 ≤ i)
    (hpd : p ∣ deg (depth x)) (hpN : p ∣ N i) (hpj : ¬ p ∣ jIdx x) :
    ¬ p ∣ Jlev i (theta (depth x) x) := by
  set d := depth x
  set j := jIdx x
  obtain ⟨i, rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
  set y : ℝ := ((x.val (d + (i + 1)) : unitInterval) : ℝ)
  have hD : (0 : ℝ) < deg d := by exact_mod_cast deg_pos _
  have hNi : (0 : ℝ) < N (i + 1) := by exact_mod_cast N_pos _
  -- `x_d = 0` gives `Nrel d (i+1) * y = 2 K`.
  have hK : fold ((Nrel d (i + 1) : ℝ) * y) = 0 := by
    have h1 := congrArg Subtype.val (coord_eq_gfold_Nrel x d (i + 1))
    rw [coe_gfold, coord_eq_zero_of_le_depth hx hne le_rfl] at h1
    exact h1.symm
  obtain ⟨K, hK⟩ := fold_eq_zero_iff.mp hK
  -- `x_(d+1) = 2 j / deg d` gives `K ≡ ± j (mod deg d)`.
  have hj : fold ((Nrel (d + 1) i : ℝ) * y) = 2 * j / deg d := by
    have h1 := congrArg Subtype.val (coord_eq_gfold_Nrel x (d + 1) i)
    rw [coe_gfold, (coord_depth_succ_eq hx hne).1, show d + 1 + i = d + (i + 1) by ring] at h1
    exact h1.symm
  have hNrel : (Nrel d (i + 1) : ℝ) = deg d * Nrel (d + 1) i := by
    rw [Nrel_succ']; push_cast; ring
  have hy : (Nrel (d + 1) i : ℝ) * y = 2 * K / deg d := by
    rw [eq_div_iff hD.ne', ← hK, hNrel]; ring
  rw [hy] at hj
  have hjI : (2 * j / deg d : ℝ) ∈ unitInterval :=
    ⟨by positivity, by
      rw [div_le_one hD]; exact_mod_cast (coord_depth_succ_eq hx hne).2.2⟩
  obtain ⟨m, hm⟩ := (fold_eq_iff hjI).mp hj
  -- the level-`(i+1)` coordinate of `theta d x` is `fold (2 K / N (i+1))`.
  have hth : ((theta d x).val (i + 1) : ℝ) = fold (2 * K / N (i + 1)) := by
    rw [theta_apply, coe_gfold]
    congr 1
    obtain ⟨a, ha⟩ := N_dvd_Nrel d (i + 1)
    rw [ha, Nat.mul_div_cancel_left _ (N_pos _)]
    rw [eq_div_iff hNi.ne', ← hK]
    rw [ha]
    push_cast
    ring
  obtain ⟨hJ1, hJ2⟩ := coord_eq_Jlev (theta_depth_mem_E hx hne) (i + 1)
  set J := Jlev (i + 1) (theta d x)
  have hJI : (2 * J / N (i + 1) : ℝ) ∈ unitInterval :=
    ⟨by positivity, by rw [div_le_one hNi]; exact_mod_cast hJ2⟩
  rw [hth] at hJ1
  obtain ⟨m', hm'⟩ := (fold_eq_iff hJI).mp hJ1
  -- integer relations
  have hp : (p : ℤ) ∣ (deg d : ℤ) := by exact_mod_cast hpd
  have hpN' : (p : ℤ) ∣ (N (i + 1) : ℤ) := by exact_mod_cast hpN
  intro hpJ
  have hpJ' : (p : ℤ) ∣ (J : ℤ) := by exact_mod_cast hpJ
  apply hpj
  have hK1 : (p : ℤ) ∣ K := by
    rcases hm' with h | h
    · have : (K : ℤ) = m' * N (i + 1) + J := by
        have : (K : ℝ) = m' * N (i + 1) + J := by
          field_simp at h; linarith
        exact_mod_cast this
      rw [this]
      exact dvd_add (dvd_mul_of_dvd_right hpN' _) hpJ'
    · have : (K : ℤ) = m' * N (i + 1) - J := by
        have : (K : ℝ) = m' * N (i + 1) - J := by
          field_simp at h; linarith
        exact_mod_cast this
      rw [this]
      exact dvd_sub (dvd_mul_of_dvd_right hpN' _) hpJ'
  have : (p : ℤ) ∣ (j : ℤ) := by
    rcases hm with h | h
    · have : (j : ℤ) = K - m * deg d := by
        have : (j : ℝ) = K - m * deg d := by
          field_simp at h; linarith
        exact_mod_cast this
      rw [this]
      exact dvd_sub hK1 (dvd_mul_of_dvd_right hp _)
    · have : (j : ℤ) = m * deg d - K := by
        have : (j : ℝ) = m * deg d - K := by
          field_simp at h; linarith
        exact_mod_cast this
      rw [this]
      exact dvd_sub (dvd_mul_of_dvd_right hp _) hK1
  exact_mod_cast this

/-- A prime `p` divides `N p`. -/
theorem prime_dvd_N_self {p : ℕ} (hp : p.Prime) : p ∣ N p := by
  obtain ⟨i, hi⟩ : ∃ i, p = i + 1 := ⟨p - 1, by have := hp.two_le; omega⟩
  rw [hi, N]
  exact Dvd.dvd.mul_left (prime_dvd_deg (hi ▸ hp) (by omega)) _

/-- On `R⁺`, the level-`p` index of the renormalised thread is prime to the witness prime `p`;
in particular the level-`p` coordinate is at least `2 / N p`. -/
theorem coord_theta_wit_ge {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    2 / (N (wit (deg (depth x) / 2) (jIdx x)) : ℝ) ≤
      (theta (depth x) x).val (wit (deg (depth x) / 2) (jIdx x)) := by
  obtain ⟨hp, hpq, hpj⟩ := wit_spec_of_not_isRm hx hne h
  set p := wit (deg (depth x) / 2) (jIdx x)
  have hpd : p ∣ deg (depth x) := hpq.trans (Nat.div_dvd_of_dvd (even_iff_two_dvd.mp (even_deg _)))
  have hJ := not_dvd_Jlev_theta hx hne (i := p) hp.one_lt.le hpd (prime_dvd_N_self hp) hpj
  have hJ0 : 1 ≤ Jlev p (theta (depth x) x) := by
    rcases Nat.eq_zero_or_pos (Jlev p (theta (depth x) x)) with h0 | h0
    · rw [h0] at hJ; exact absurd (dvd_zero p) hJ
    · exact h0
  rw [(coord_eq_Jlev (theta_depth_mem_E hx hne) p).1]
  have hN : (0 : ℝ) < N p := by exact_mod_cast N_pos _
  have : (1 : ℝ) ≤ Jlev p (theta (depth x) x) := by exact_mod_cast hJ0
  gcongr
  linarith

end TopologyByExample.TreeLike.PeriodicPointFree
