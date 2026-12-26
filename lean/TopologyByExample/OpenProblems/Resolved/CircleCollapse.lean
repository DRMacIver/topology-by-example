/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Topology.MetricSpace.Contracting

/-!
# Collapsing arcs of the circle

Let `P = ℝ / ℤ`. For `c ∈ P` and `0 ≤ λ ≤ 1` let `collapse c λ` be the map
`p ↦ p - λ ‖p - c + 1/4‖ + λ/4` of `P` to itself. For `λ < 1` it is a homeomorphism, since
`p ↦ λ ‖p - c + 1/4‖` is a contraction. For `λ = 1` it is constant on the arc of all points at
distance at most `1/4` from `c`, with value `c`. So this map collapses an arc and it is a uniform
limit of homeomorphisms.

We also define a map `code` of the Cantor set `S` onto `P` such that every point `q ∈ P` is the
image of a point of `S` at which `code` is open, and a countable group `Mov` acting on `P` by
homeomorphisms which approximates the maps `collapse (code t) 1` and all rotations.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CircleCollapse

/-- The circle `ℝ / ℤ`. -/
abbrev Cir : Type := UnitAddCircle

/-- The Cantor set. -/
abbrev Seq : Type := ℕ → Bool

/-- The map `p ↦ p - r ‖p - c + 1/4‖ + r/4`. -/
@[expose] noncomputable def collapse (c : Cir) (r : ℝ) (p : Cir) : Cir :=
  p - ((r * ‖p - c + ((1 / 4 : ℝ) : Cir)‖ : ℝ) : Cir) + ((r / 4 : ℝ) : Cir)

theorem norm_coe_le (x : ℝ) : ‖(x : Cir)‖ ≤ |x| := by
  rw [UnitAddCircle.norm_eq]
  simpa using round_le x 0

theorem norm_le_half (p : Cir) : ‖p‖ ≤ 1 / 2 := by
  simpa using AddCircle.norm_le_half_period (p := (1 : ℝ)) one_ne_zero (x := p)

theorem exists_rep (p : Cir) : ∃ x : ℝ, (x : Cir) = p ∧ |x| = ‖p‖ := by
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective p
  refine ⟨x - round x, ?_, (UnitAddCircle.norm_eq).symm⟩
  rw [AddCircle.coe_sub, sub_eq_self, AddCircle.coe_eq_zero_iff]
  exact ⟨round x, by simp⟩

theorem norm_coe_of_le {x : ℝ} (h : |x| ≤ 1 / 2) : ‖(x : Cir)‖ = |x| :=
  (AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by simpa using h)

theorem continuous_collapse (r : ℝ) : Continuous fun q : Cir × Cir ↦ collapse q.1 r q.2 := by
  unfold collapse
  have h : Continuous fun q : Cir × Cir ↦ r * ‖q.2 - q.1 + ((1 / 4 : ℝ) : Cir)‖ := by fun_prop
  exact (continuous_snd.sub ((AddCircle.continuous_mk' (1 : ℝ)).comp h)).add continuous_const

theorem dist_collapse_le (c c' p : Cir) {r r' : ℝ} (hr' : |r'| ≤ 1) :
    dist (collapse c r p) (collapse c' r' p) ≤ |r - r'| + dist c c' := by
  set u := ‖p - c + ((1 / 4 : ℝ) : Cir)‖
  set u' := ‖p - c' + ((1 / 4 : ℝ) : Cir)‖
  have h : collapse c r p - collapse c' r' p
      = ((-(r * u) + r / 4 + r' * u' - r' / 4 : ℝ) : Cir) := by
    simp only [collapse, u, u', AddCircle.coe_add, AddCircle.coe_sub, AddCircle.coe_neg]
    abel
  rw [dist_eq_norm, h]
  refine (norm_coe_le _).trans ?_
  have h1 : -(r * u) + r / 4 + r' * u' - r' / 4 = (r - r') * (1 / 4 - u) + r' * (u' - u) := by ring
  have h2 : |u' - u| ≤ dist c c' := by
    refine (abs_norm_sub_norm_le _ _).trans (le_of_eq ?_)
    rw [dist_eq_norm]
    congr 1
    abel
  have h3 : |1 / 4 - u| ≤ 1 := by
    have h4 : 0 ≤ u := norm_nonneg _
    have h5 : u ≤ 1 / 2 := norm_le_half _
    rw [abs_le]
    constructor <;> linarith
  rw [h1]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_mul]
  have h6 := abs_nonneg (r - r')
  have h7 := abs_nonneg (u' - u)
  have h8 := abs_nonneg r'
  nlinarith

theorem collapse_one {c p : Cir} (h : dist p c ≤ 1 / 4) : collapse c 1 p = c := by
  rw [dist_eq_norm] at h
  obtain ⟨x, hx, hx'⟩ := exists_rep (p - c)
  rw [← hx'] at h
  obtain ⟨h1, h2⟩ := abs_le.1 h
  have h3 : ‖p - c + ((1 / 4 : ℝ) : Cir)‖ = x + 1 / 4 := by
    rw [← hx, ← AddCircle.coe_add, norm_coe_of_le, abs_of_nonneg] <;>
      first | linarith | (rw [abs_le]; constructor <;> linarith)
  rw [collapse, h3, one_mul, AddCircle.coe_add, hx]
  abel

theorem collapse_bijective (c : Cir) {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) :
    Function.Bijective (collapse c r) := by
  let g : Cir → Cir := fun p ↦ ((r * ‖p - c + ((1 / 4 : ℝ) : Cir)‖ : ℝ) : Cir)
  have hg (p q : Cir) : dist (g p) (g q) ≤ r * dist p q := by
    rw [dist_eq_norm, ← AddCircle.coe_sub, ← mul_sub]
    refine (norm_coe_le _).trans ?_
    rw [abs_mul, abs_of_nonneg h0]
    refine mul_le_mul_of_nonneg_left ((abs_norm_sub_norm_le _ _).trans (le_of_eq ?_)) h0
    rw [dist_eq_norm]
    congr 1
    abel
  have hc (p : Cir) : collapse c r p = p - g p + ((r / 4 : ℝ) : Cir) := rfl
  constructor
  · intro p q hpq
    rw [hc, hc] at hpq
    have h2 : p - q = g p - g q := by
      have := add_right_cancel hpq
      rw [sub_eq_sub_iff_add_eq_add] at this ⊢
      rw [this, add_comm]
    have h3 := hg p q
    rw [dist_eq_norm, ← h2, ← dist_eq_norm] at h3
    have h4 : 0 ≤ dist p q := dist_nonneg
    exact dist_eq_zero.1 (by nlinarith)
  · intro q
    let f : Cir → Cir := fun p ↦ q + g p - ((r / 4 : ℝ) : Cir)
    have hf : ContractingWith ⟨r, h0⟩ f := by
      refine ⟨h1, LipschitzWith.of_dist_le_mul fun a b ↦ ?_⟩
      have : dist (f a) (f b) = dist (g a) (g b) := by
        simp only [f, dist_sub_right, dist_add_left]
      rw [this]
      exact hg a b
    have h2 : f (hf.fixedPoint f) = hf.fixedPoint f := hf.fixedPoint_isFixedPt
    refine ⟨hf.fixedPoint f, ?_⟩
    rw [hc]
    nth_rewrite 1 [← h2]
    simp only [f]
    abel

private theorem continuous_collapse_right (c : Cir) (r : ℝ) : Continuous (collapse c r) := by
  unfold collapse
  have h : Continuous fun p : Cir ↦ r * ‖p - c + ((1 / 4 : ℝ) : Cir)‖ := by fun_prop
  exact (continuous_id.sub ((AddCircle.continuous_mk' (1 : ℝ)).comp h)).add continuous_const

/-- For `0 ≤ r < 1` the map `collapse c r` is a homeomorphism. -/
noncomputable def collapseHomeo (c : Cir) (r : ℝ) (h0 : 0 ≤ r) (h1 : r < 1) : Cir ≃ₜ Cir :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ (collapse_bijective c h0 h1))
    (continuous_collapse_right c r)

theorem collapseHomeo_apply (c : Cir) (r : ℝ) (h0 : 0 ≤ r) (h1 : r < 1) (p : Cir) :
    collapseHomeo c r h0 h1 p = collapse c r p := by
  rfl

/-! ### The coding of the circle by the Cantor set -/

/-- The digits `0, 1, 2` of a point of the Cantor set. -/
def digit (t : Seq) (i : ℕ) : ℕ := (t (2 * i)).toNat + (t (2 * i + 1)).toNat

private theorem digit_le (t : Seq) (i : ℕ) : digit t i ≤ 2 := by
  have h1 := Bool.toNat_le (t (2 * i))
  have h2 := Bool.toNat_le (t (2 * i + 1))
  unfold digit
  omega

/-- The rational number given by the first `n` digits. -/
def part (n : ℕ) (t : Seq) : ℚ := ∑ i ∈ Finset.range n, digit t i * (1 / 2) ^ (i + 1)

/-- The real number with given digits. -/
noncomputable def val (t : Seq) : ℝ := ∑' i, digit t i * (1 / 2 : ℝ) ^ (i + 1)

private theorem term_le (t : Seq) (i : ℕ) :
    ‖(digit t i * (1 / 2 : ℝ) ^ (i + 1) : ℝ)‖ ≤ (1 / 2 : ℝ) ^ i := by
  have h1 : (digit t i : ℝ) ≤ 2 := by exact_mod_cast digit_le t i
  rw [Real.norm_of_nonneg (by positivity), pow_succ]
  have h2 : (0 : ℝ) < (1 / 2) ^ i := by positivity
  nlinarith

private theorem summable_val (t : Seq) : Summable fun i ↦ (digit t i * (1 / 2 : ℝ) ^ (i + 1) : ℝ) :=
  .of_norm_bounded (summable_geometric_of_lt_one (by norm_num) (by norm_num)) (term_le t)

theorem continuous_digit (i : ℕ) : Continuous fun t : Seq ↦ digit t i := by
  have h : Continuous Bool.toNat := continuous_of_discreteTopology
  exact (h.comp (continuous_apply _)).add (h.comp (continuous_apply _))

theorem continuous_val : Continuous val := by
  refine continuous_tsum (fun i ↦ ?_)
    (summable_geometric_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)) fun i t ↦
      term_le t i
  exact ((continuous_of_discreteTopology (f := fun n : ℕ ↦ (n : ℝ))).comp
    (continuous_digit i)).mul continuous_const

private theorem val_nonneg (t : Seq) : 0 ≤ val t := tsum_nonneg fun i ↦ by positivity

private theorem val_le (t : Seq) : val t ≤ 2 := by
  refine (Summable.tsum_le_tsum (fun i ↦ (le_abs_self _).trans (term_le t i)) (summable_val t)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num))).trans (le_of_eq ?_)
  exact tsum_geometric_two

private theorem val_eq (n : ℕ) (t : Seq) :
    val t = part n t + (1 / 2 : ℝ) ^ n * val fun j ↦ t (2 * n + j) := by
  rw [val, ← (summable_val t).sum_add_tsum_nat_add n, val, ← tsum_mul_left, part]
  push_cast
  congr 1
  refine tsum_congr fun i ↦ ?_
  have : digit t (i + n) = digit (fun j ↦ t (2 * n + j)) i := by
    simp only [digit]
    congr 3 <;> ring
  rw [this]
  ring

private theorem val_sub_part (n : ℕ) (t : Seq) : |val t - part n t| ≤ 2 * (1 / 2 : ℝ) ^ n := by
  have h1 := val_nonneg fun j ↦ t (2 * n + j)
  have h2 := val_le fun j ↦ t (2 * n + j)
  have h3 : (0 : ℝ) < (1 / 2) ^ n := by positivity
  rw [val_eq n t, add_sub_cancel_left, abs_of_nonneg (by positivity)]
  nlinarith

private theorem exists_step (x : ℝ) (hx : x ∈ Ioo (0 : ℝ) 2) :
    ∃ b : Bool × Bool, 2 * x - (b.1.toNat + b.2.toNat : ℕ) ∈ Ioo (0 : ℝ) 2 := by
  obtain ⟨h0, h2⟩ := hx
  rcases lt_or_ge x 1 with h | h
  · exact ⟨(false, false), by simp; constructor <;> linarith⟩
  · rcases lt_or_ge x (3 / 2) with h' | h'
    · exact ⟨(true, false), by simp; constructor <;> linarith⟩
    · exact ⟨(true, true), by simp; constructor <;> linarith⟩

private theorem exists_greedy (x : ℝ) (hx : x ∈ Ioo (0 : ℝ) 2) :
    ∃ t : Seq, ∀ n, 2 ^ n * (x - part n t) ∈ Ioo (0 : ℝ) 2 := by
  choose b hb using exists_step
  let step : Ioo (0 : ℝ) 2 → Ioo (0 : ℝ) 2 := fun y ↦ ⟨_, hb y y.property⟩
  let y : ℕ → Ioo (0 : ℝ) 2 := fun n ↦ step^[n] ⟨x, hx⟩
  let t : Seq := fun j ↦ if j % 2 = 0 then (b (y (j / 2)) (y (j / 2)).property).1
    else (b (y (j / 2)) (y (j / 2)).property).2
  have ht (i : ℕ) : digit t i =
      (b (y i) (y i).property).1.toNat + (b (y i) (y i).property).2.toNat := by
    have h1 : (2 * i + 1) / 2 = i := by omega
    have h2 : (2 * i + 1) % 2 = 1 := by omega
    simp [digit, t, h1, h2]
  refine ⟨t, fun n ↦ ?_⟩
  suffices h : 2 ^ n * (x - part n t) = y n by
    rw [h]
    exact (y n).property
  induction n with
  | zero => simp [part, y]
  | succ n ih =>
    have h1 : (y (n + 1) : ℝ) = 2 * y n - digit t n := by
      rw [ht]
      simp only [y, Function.iterate_succ_apply', step]
    rw [h1, ← ih, part, Finset.sum_range_succ, ← part]
    push_cast
    have h2 : (2 : ℝ) ^ (n + 1) * (1 / 2) ^ (n + 1) = 1 := by
      rw [← mul_pow]
      norm_num
    linear_combination -(digit t n : ℝ) * h2

private theorem val_of_greedy {x : ℝ} {t : Seq}
    (h : ∀ n, 2 ^ n * (x - part n t) ∈ Ioo (0 : ℝ) 2) : val t = x := by
  have h1 : Tendsto (fun n : ℕ ↦ 4 * (1 / 2 : ℝ) ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
      (by norm_num)).const_mul 4
  have h2 (n : ℕ) : |val t - x| ≤ 4 * (1 / 2 : ℝ) ^ n := by
    have h3 := abs_le.1 (val_sub_part n t)
    obtain ⟨h4, h5⟩ := h n
    have h6 : (2 : ℝ) ^ n * (1 / 2) ^ n = 1 := by
      rw [← mul_pow]
      norm_num
    have h7 : (0 : ℝ) < (1 / 2) ^ n := by positivity
    have h8 : x - part n t = (1 / 2) ^ n * (2 ^ n * (x - part n t)) := by
      linear_combination -(x - part n t) * h6
    rw [abs_le]
    constructor <;> nlinarith
  have h3 := ge_of_tendsto' h1 h2
  exact sub_eq_zero.1 (abs_eq_zero.1 (le_antisymm h3 (abs_nonneg _)))

private theorem part_congr {n : ℕ} {t t' : Seq} (h : ∀ i < 2 * n, t i = t' i) :
    part n t = part n t' := by
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  have := Finset.mem_range.1 hi
  rw [digit, digit, h _ (by omega), h _ (by omega)]

private theorem exists_val_open {x : ℝ} (hx : x ∈ Ioo (0 : ℝ) 2) :
    ∃ t : Seq, val t = x ∧ ∀ N ∈ 𝓝 t, val '' N ∈ 𝓝 x := by
  obtain ⟨t, ht⟩ := exists_greedy x hx
  refine ⟨t, val_of_greedy ht, fun N hN ↦ ?_⟩
  obtain ⟨n, hn⟩ : ∃ n, ∀ t' : Seq, (∀ i < 2 * n, t i = t' i) → t' ∈ N := by
    rw [nhds_pi, Filter.mem_pi] at hN
    obtain ⟨I, hI, s, hs, hsN⟩ := hN
    obtain ⟨n, hn⟩ := hI.bddAbove
    refine ⟨n + 1, fun t' h ↦ hsN fun i hi ↦ ?_⟩
    rw [← h i (by have := hn hi; omega)]
    exact mem_of_mem_nhds (hs i)
  have h1 : (fun x' : ℝ ↦ 2 ^ n * (x' - part n t)) ⁻¹' Ioo (0 : ℝ) 2 ∈ 𝓝 x :=
    (by fun_prop : Continuous fun x' : ℝ ↦ 2 ^ n * (x' - part n t)).continuousAt.preimage_mem_nhds
      (isOpen_Ioo.mem_nhds (ht n))
  refine mem_of_superset h1 fun x' hx' ↦ ?_
  obtain ⟨t₁, ht₁⟩ := exists_greedy _ hx'
  have h2 := val_of_greedy ht₁
  let t' : Seq := fun i ↦ if i < 2 * n then t i else t₁ (i - 2 * n)
  have h3 : ∀ i < 2 * n, t i = t' i := fun i hi ↦ by simp [t', hi]
  refine ⟨t', hn t' h3, ?_⟩
  have h4 : (fun j ↦ t' (2 * n + j)) = t₁ := by
    funext j
    simp [t']
  rw [val_eq n t', h4, h2, ← part_congr h3]
  have h6 : (2 : ℝ) ^ n * (1 / 2) ^ n = 1 := by
    rw [← mul_pow]
    norm_num
  linear_combination (x' - part n t) * h6

/-- A map of the Cantor set onto the circle. -/
@[expose] noncomputable def code (t : Seq) : Cir := (val t : Cir)

theorem continuous_code : Continuous code := (AddCircle.continuous_mk' (1 : ℝ)).comp continuous_val

/-- Every point of the circle is the image of a point at which the map `code` is open. -/
theorem exists_code_open (q : Cir) : ∃ t : Seq, code t = q ∧ ∀ N ∈ 𝓝 t, code '' N ∈ 𝓝 q := by
  obtain ⟨x, rfl, hx⟩ := exists_rep q
  have hx2 : |x| ≤ 1 / 2 := hx ▸ norm_le_half _
  obtain ⟨h1, h2⟩ := abs_le.1 hx2
  obtain ⟨t, ht, ht'⟩ := exists_val_open (x := x + 1) ⟨by linarith, by linarith⟩
  have h3 : ((x + 1 : ℝ) : Cir) = x := by
    rw [AddCircle.coe_add, add_eq_left]
    exact AddCircle.coe_period 1
  refine ⟨t, by rw [code, ht, h3], fun N hN ↦ ?_⟩
  have h4 := (QuotientAddGroup.isOpenMap_coe (N := AddSubgroup.zmultiples (1 : ℝ))).image_mem_nhds
    (ht' N hN)
  rw [image_image] at h4
  rw [← h3]
  exact h4

/-! ### The group -/

/-- The index set of the generators. -/
abbrev Gen : Type := (ℚ × ℕ) ⊕ ℚ

/-- The generators: homeomorphisms close to collapses, and rational rotations. -/
noncomputable def gen : Gen → (Cir ≃ₜ Cir)
  | .inl a => collapseHomeo ((a.1 : ℝ) : Cir) (1 - 1 / (a.2 + 1))
      (sub_nonneg.2 ((div_le_one (by positivity)).2 (by linarith [a.2.cast_nonneg (α := ℝ)])))
      (sub_lt_self _ (by positivity))
  | .inr q => Homeomorph.addRight ((q : ℝ) : Cir)

/-- A countable group of homeomorphisms of the circle. -/
abbrev Mov : Type := FreeGroup Gen

instance : Countable Mov := inferInstanceAs (Countable (Quot _))

/-- The action of `Mov` on the circle. -/
noncomputable def act : Mov →* (Cir ≃ₜ Cir) := FreeGroup.lift gen

/-- The map which collapses the arc around `code t`. -/
@[expose] noncomputable def lay (x : Seq × Cir) : Cir := collapse (code x.1) 1 x.2

theorem continuous_lay : Continuous lay := by
  unfold lay collapse
  have h1 : Continuous fun x : Seq × Cir ↦ code x.1 := continuous_code.comp continuous_fst
  have h : Continuous fun x : Seq × Cir ↦ 1 * ‖x.2 - code x.1 + ((1 / 4 : ℝ) : Cir)‖ := by fun_prop
  exact (continuous_snd.sub ((AddCircle.continuous_mk' (1 : ℝ)).comp h)).add continuous_const

theorem lay_eq {t : Seq} {p : Cir} (h : dist p (code t) ≤ 1 / 4) : lay (t, p) = code t :=
  collapse_one h

theorem exists_act_near_lay {ε : ℝ} (hε : 0 < ε) :
    ∃ θ : Seq → Mov, IsLocallyConstant θ ∧ ∀ t p, dist (act (θ t) p) (lay (t, p)) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 4 by positivity)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  refine ⟨fun t ↦ FreeGroup.of (.inl (part m t, n)), ?_, fun t p ↦ ?_⟩
  · have h1 : IsLocallyConstant fun (t : Seq) (i : Fin (2 * m)) ↦ t i :=
      (IsLocallyConstant.iff_continuous _).2 (continuous_pi fun i ↦ continuous_apply _)
    let e : (Fin (2 * m) → Bool) → Seq := fun u i ↦ if h : i < 2 * m then u ⟨i, h⟩ else false
    have h2 : (fun t : Seq ↦ FreeGroup.of (Sum.inl (part m t, n) : Gen)) =
        (fun u ↦ FreeGroup.of (Sum.inl (part m (e u), n))) ∘
          fun (t : Seq) (i : Fin (2 * m)) ↦ t i := by
      funext t
      simp only [Function.comp_apply]
      rw [part_congr (n := m) (t := t) (t' := e fun i ↦ t i) fun i hi ↦ by simp [e, hi]]
    rw [h2]
    exact h1.comp _
  · rw [act, FreeGroup.lift_apply_of]
    change dist (collapse _ _ p) (collapse _ _ p) < ε
    refine (dist_collapse_le _ _ _ (by simp)).trans_lt ?_
    have h1 : |1 - 1 / ((n : ℝ) + 1) - 1| < ε / 2 := by
      rw [sub_sub_cancel_left, abs_neg, abs_of_pos (by positivity)]
      exact hn
    have h2 : dist (((part m t : ℚ) : ℝ) : Cir) (code t) ≤ 2 * (1 / 2 : ℝ) ^ m := by
      rw [code, dist_comm, dist_eq_norm, ← AddCircle.coe_sub]
      exact (norm_coe_le _).trans (val_sub_part m t)
    linarith

theorem exists_act_near_rotation (a : Cir) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : Mov, ∀ p, dist (act g p) (p + a) < ε := by
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective a
  obtain ⟨q, hq⟩ := exists_rat_near x hε
  refine ⟨FreeGroup.of (.inr q), fun p ↦ ?_⟩
  rw [act, FreeGroup.lift_apply_of]
  simp only [gen, Homeomorph.coe_addRight, dist_add_left]
  rw [dist_comm, dist_eq_norm]
  exact (norm_coe_le (x - q)).trans_lt hq

end TopologyByExample.OpenProblems.Resolved.CircleCollapse
