/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.RayChains
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Tactic

/-!
# No ambiently universal chainable plane continuum

Following the strategy of M. Sobolewski, *Chainable continua and homeomorphisms
of the plane onto itself* (1984), we construct a family for which two sufficiently
close plane homeomorphisms cannot carry distinct members into one chainable continuum.
We use two graphs of a common wave, offset vertically, approaching a common segment.
The heights of successive pulses encode the members of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Filter Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0913

noncomputable section

private abbrev Code := ℕ → Bool
private abbrev P := ℝ × ℝ

private def amp (a : Code) (n : ℕ) : ℝ :=
  if n % 3 = 0 then 12 else if n % 6 = 1 then (if a (n / 6) then 9 else 6)
  else if n % 6 = 2 then (if a (n / 6) then 6 else 9) else 6

private def sign (n : ℕ) : ℝ := if n % 2 = 0 then 1 else -1

private def wave (a : Code) (t : ℝ) : ℝ :=
  let n := ⌊t⌋₊
  sign n * amp a n * (1 - |2 * (t - n) - 1|)

private def mid (n : ℕ) : ℝ := n + 1/2

private theorem sign_cases (n : ℕ) : sign n = 1 ∨ sign n = -1 := by
  unfold sign
  split <;> simp

private theorem sign_succ (n : ℕ) : sign (n + 1) = -sign n := by
  unfold sign
  split_ifs <;> first | omega | norm_num

private theorem amp_bounds (a : Code) (n : ℕ) :
    6 ≤ amp a n ∧ amp a n ≤ 12 ∧ (9 < amp a n → n % 3 = 0) := by
  unfold amp
  split_ifs <;> norm_num ; assumption

private theorem wave_eq (a : Code) {n : ℕ} {t : ℝ} (h : t ∈ Icc (n : ℝ) (n + 1)) :
    wave a t = sign n * amp a n * (1 - |2 * (t - n) - 1|) := by
  rcases h.2.eq_or_lt with rfl | ht
  · norm_num [wave, show ⌊(n : ℝ) + 1⌋₊ = n + 1 by
      rw [← Nat.cast_succ, Nat.floor_natCast]]
  · simp only [wave, (Nat.floor_eq_iff ((Nat.cast_nonneg n).trans h.1)).mpr ⟨h.1, ht⟩]

private theorem cont_wave (a : Code) : Continuous (wave a) := by
  have step (n : ℕ) : ContinuousOn (wave a) (Icc (n : ℝ) (n + 1)) :=
    (show Continuous (fun t : ℝ ↦ sign n * amp a n * (1 - |2 * (t - n) - 1|)) by
      fun_prop).continuousOn.congr fun _ h ↦ wave_eq a h
  have chain (n : ℕ) : ContinuousOn (wave a) (Iic (n : ℝ)) := by
    induction n with
    | zero =>
      rw [Nat.cast_zero]
      refine (show Continuous (fun t : ℝ ↦ sign 0 * amp a 0 * (1 - |2 * (t - 0) - 1|)) by
        fun_prop).continuousOn.congr fun t ht ↦ ?_
      simp [wave, Nat.floor_of_nonpos (show t ≤ 0 from ht)]
    | succ n ih =>
      rw [Nat.cast_succ, ← Iic_union_Icc_eq_Iic (a := (n : ℝ)) (by linarith)]
      exact ih.union_of_isClosed (step n) isClosed_Iic isClosed_Icc
  refine continuous_iff_continuousAt.mpr fun t ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_gt t
  exact (chain n).continuousAt (Iic_mem_nhds hn)

private theorem pulse (a : Code) {n : ℕ} {t : ℝ} (h : t ∈ Icc (n : ℝ) (n + 1)) :
    0 ≤ sign n * wave a t ∧ sign n * wave a t ≤ amp a n := by
  rw [wave_eq a h]
  have h1 : 0 ≤ 1 - |2 * (t - n) - 1| := sub_nonneg.mpr (abs_le.mpr
    ⟨by linarith [h.1], by linarith [h.2]⟩)
  have h2 : 0 ≤ amp a n := by linarith [(amp_bounds a n).1]
  rcases sign_cases n with hs | hs <;> rw [hs] <;>
    constructor <;> nlinarith [abs_nonneg (2 * (t - n) - 1)]

private theorem abs_wave (a : Code) {t : ℝ} (ht : 0 ≤ t) : |wave a t| ≤ amp a ⌊t⌋₊ := by
  have hp := pulse a (n := ⌊t⌋₊) ⟨Nat.floor_le ht, (Nat.lt_floor_add_one t).le⟩
  rcases sign_cases ⌊t⌋₊ with hs | hs <;> rw [hs] at hp <;>
    rw [abs_le] <;> constructor <;> linarith

private theorem peak (a : Code) (n : ℕ) : wave a (mid n) = sign n * amp a n := by
  unfold mid
  rw [wave_eq a (n := n) ⟨by linarith, by linarith⟩, add_sub_cancel_left]
  norm_num

private theorem high (a : Code) (n : ℕ) : wave a (mid (6*n)) = 12 := by
  rw [peak, sign, amp, ite_eq_left (by omega), ite_eq_left (by omega), one_mul]

private theorem low (a : Code) (n : ℕ) : wave a (mid (6*n+3)) = -12 := by
  rw [peak, sign, amp, ite_eq_right (by omega), ite_eq_left (by omega), neg_one_mul]

private theorem near_low (a : Code) {t : ℝ} (ht : 0 ≤ t) (h : wave a t < -10) :
    ∃ n : ℕ, 6 * (n : ℝ) + 3 ≤ t ∧ t < 6 * (n : ℝ) + 4 := by
  let k := ⌊t⌋₊
  have h3 := (amp_bounds a k).2.2 (by linarith [(abs_le.mp (abs_wave a ht)).1])
  have h2 : k % 2 ≠ 0 := by
    intro h2
    have hp := (pulse a (n := k) ⟨Nat.floor_le ht, (Nat.lt_floor_add_one t).le⟩).1
    rw [sign, ite_eq_left h2] at hp
    linarith
  refine ⟨k / 6, ?_⟩
  have he : (k : ℝ) = 6 * (↑(k / 6) : ℝ) + 3 := by exact_mod_cast (show k = 6*(k/6)+3 by omega)
  have hl : (k : ℝ) ≤ t := Nat.floor_le ht
  have hu : t < (k : ℝ) + 1 := Nat.lt_floor_add_one _
  constructor <;> linarith

private theorem near_high (a : Code) {t : ℝ} (ht : 0 ≤ t) (h : 10 < wave a t) :
    ∃ n : ℕ, 6 * (n : ℝ) ≤ t ∧ t < 6 * (n : ℝ) + 1 := by
  let k := ⌊t⌋₊
  have h3 := (amp_bounds a k).2.2 (by linarith [(abs_le.mp (abs_wave a ht)).2])
  have h2 : k % 2 = 0 := by
    by_contra h2
    have hp := (pulse a (n := k) ⟨Nat.floor_le ht, (Nat.lt_floor_add_one t).le⟩).1
    rw [sign, ite_eq_right h2] at hp
    linarith
  refine ⟨k / 6, ?_⟩
  have he : (k : ℝ) = 6 * (↑(k / 6) : ℝ) := by exact_mod_cast (show k = 6*(k/6) by omega)
  have hl : (k : ℝ) ≤ t := Nat.floor_le ht
  have hu : t < (k : ℝ) + 1 := Nat.lt_floor_add_one _
  constructor <;> linarith

private def coord (t : ℝ) := 1 / (1 + t)

private def time (x : ℝ) := 1 / x - 1

private theorem coord_pos {t : ℝ} (ht : 0 ≤ t) : 0 < coord t := by
  unfold coord
  positivity

private theorem coord_le {t : ℝ} (ht : 0 ≤ t) : coord t ≤ 1 := by
  rw [coord, div_le_one (by linarith)]
  linarith

private theorem time_pos {x : ℝ} (hx : 0 < x) (hx' : x ≤ 1) : 0 ≤ time x := by
  rw [time, sub_nonneg, le_div_iff₀ hx]
  linarith

private theorem time_coord (t : ℝ) : time (coord t) = t := by
  rw [time, coord, one_div_one_div]
  ring

private theorem coord_time (x : ℝ) : coord (time x) = x := by
  rw [time, coord, add_sub_cancel, one_div_one_div]

private theorem coord_small {δ : ℝ} (hd : 0 < δ) {t : ℝ} (ht : 1 / δ < t) : coord t < δ := by
  have h0 := (show (0 : ℝ) < 1 / δ by positivity).trans ht
  rw [coord, div_lt_iff₀ (by linarith)]
  rw [div_lt_iff₀ hd] at ht
  nlinarith

private def point (a : Code) (e t : ℝ) : P := (coord t, wave a t + e)

private def box : Set P := Icc (0,-13) (1,13)

private def line : Set P := {p ∈ box | p.1 = 0}

private def half (a : Code) (e : ℝ) : Set P :=
  {p ∈ box | 0 < p.1 → p.2 = wave a (time p.1) + e}

private def snake (a : Code) := half a 1 ∪ half a (-1)

private theorem line_mem (a : Code) (e : ℝ) : line ⊆ half a e :=
  fun _ h ↦ ⟨h.1, fun hp ↦ (hp.ne h.2.symm).elim⟩

private theorem vert {y : ℝ} (hy : |y| ≤ 13) : ((0 : ℝ), y) ∈ line :=
  ⟨⟨⟨le_rfl, (abs_le.mp hy).1⟩, ⟨zero_le_one, (abs_le.mp hy).2⟩⟩, rfl⟩

private theorem ray_mem (a : Code) {e t : ℝ} (he : |e| ≤ 1) (ht : 0 ≤ t) :
    point a e t ∈ half a e := by
  have h := abs_le.mp ((abs_wave a ht).trans (amp_bounds _ _).2.1)
  refine ⟨⟨⟨(coord_pos ht).le, ?_⟩, ⟨coord_le ht, ?_⟩⟩, fun _ ↦ ?_⟩
  · change -13 ≤ wave a t + e
    linarith [(abs_le.mp he).1]
  · change wave a t + e ≤ 13
    linarith [(abs_le.mp he).2]
  · simp [point, time_coord]

private theorem snake_box (a : Code) : snake a ⊆ box := union_subset
  (fun _ h ↦ h.1) (fun _ h ↦ h.1)

private theorem ray_cont (a : Code) (e : ℝ) : ContinuousOn (point a e) (Ici 0) :=
  (continuousOn_const.div (continuousOn_const.add continuousOn_id)
    fun _ ht ↦ by dsimp; linarith [show (0 : ℝ) ≤ _ from ht]).prodMk
      ((cont_wave a).add continuous_const).continuousOn

private theorem half_compact (a : Code) (e : ℝ) : IsCompact (half a e) := by
  have ho : IsOpen {p : P | 0 < p.1 ∧ p.2 ≠ wave a (time p.1) + e} := by
    refine isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
    have ht : ContinuousAt (fun p : P ↦ time p.1) p :=
      (continuousAt_const.div continuousAt_fst hp.1.ne').sub continuousAt_const
    exact inter_mem (continuousAt_fst.preimage_mem_nhds (lt_mem_nhds hp.1))
      ((continuousAt_snd.sub (((cont_wave a).continuousAt.comp ht).add
        continuousAt_const)).eventually_ne (sub_ne_zero.mpr hp.2) |>.mono
          fun _ h ↦ sub_ne_zero.mp h)
  have he : half a e = box ∩ {p : P | 0 < p.1 ∧ p.2 ≠ wave a (time p.1) + e}ᶜ := by
    ext
    simp [half]
  rw [he]
  exact isCompact_Icc.inter_right ho.isClosed_compl

private theorem half_connected (a : Code) {e : ℝ} (he : |e| ≤ 1) :
    IsConnected (half a e) := by
  have hc : IsConnected line := by
    have heq : line = (fun y : ℝ ↦ ((0 : ℝ), y)) '' Icc (-13) 13 := by
      ext ⟨x,y⟩
      simp [line, box, Prod.le_def]
      grind
    rw [heq]
    exact (isConnected_Icc (by norm_num : (-13 : ℝ) ≤ 13)).image _ (by fun_prop)
  have hr := (isConnected_Ici (a := (0 : ℝ))).image _ (ray_cont a e)
  have h0 : ((0 : ℝ), e) ∈ closure (point a e '' Ici 0) := by
    have ht : Tendsto (fun n : ℕ ↦ 1 + (n : ℝ)) atTop atTop :=
      tendsto_atTop_add_const_left _ _ tendsto_natCast_atTop_atTop
    have hlim : Tendsto (fun n : ℕ ↦ (coord n, e)) atTop (𝓝 (0,e)) :=
      (tendsto_inv_atTop_zero.comp ht |>.congr fun _ ↦ (one_div _).symm).prodMk_nhds
        tendsto_const_nhds
    refine mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ ⟨n, Nat.cast_nonneg n, ?_⟩)
    simp [point, wave]
  have hsub : point a e '' Ici 0 ⊆ half a e := by
    rintro _ ⟨t, ht, rfl⟩
    exact ray_mem _ he ht
  have hu : half a e = line ∪ closure (point a e '' Ici 0) := by
    refine Subset.antisymm ?_ (union_subset (line_mem _ _)
      (closure_minimal hsub (half_compact a e).isClosed))
    intro p hp
    rcases (show 0 ≤ p.1 from hp.1.1.1).eq_or_lt with hh | hh
    · exact Or.inl ⟨hp.1, hh.symm⟩
    exact Or.inr (subset_closure ⟨time p.1, time_pos hh hp.1.2.1,
      Prod.ext (coord_time _) (hp.2 hh).symm⟩)
  rw [hu]
  exact hc.union ⟨(0,e), vert (by linarith), h0⟩ hr.closure

private theorem snake_connected (a : Code) : IsConnected (snake a) :=
  (half_connected a (e := 1) (by norm_num)).union
    ⟨(0,0), line_mem _ _ (vert (by norm_num)), line_mem _ _ (vert (by norm_num))⟩
    (half_connected _ (by norm_num))


private def cut (a : Code) (e δ : ℝ) (p : P) :=
  if p.1 ≤ δ then 0 else
    max 0 (e * (p.2 - wave a (time (max p.1 δ)))) *
      (13*e + e*(p.1 - δ) - (wave a (time (max p.1 δ)) + e))

private theorem cut_cont (a : Code) {e δ : ℝ} (hd : 0 < δ)
    (hw : wave a (time δ) = 12 * e) : Continuous (cut a e δ) := by
  have hwc : Continuous (fun p : P ↦ wave a (time (max p.1 δ))) :=
    (cont_wave a).comp ((continuous_const.div (continuous_fst.max continuous_const)
      fun _ ↦ (hd.trans_le (le_max_right _ _)).ne').sub continuous_const)
  unfold cut
  refine Continuous.if_le continuous_const ?_ continuous_fst continuous_const ?_
  · fun_prop
  · intro p hp
    rw [hp, max_self, hw, show 13 * e + e * (δ - δ) - (12 * e + e) = 0 by ring, mul_zero]

private theorem cut_val (a : Code) {e δ : ℝ} (hd : 0 < δ)
    {p : P} (hp : p ∈ half a e) (he : e * e = 1) :
    cut a e δ p = if p.1 ≤ δ then 0 else 13*e + e*(p.1 - δ) - p.2 := by
  unfold cut
  split
  · rfl
  next h =>
    have h' := lt_of_not_ge h
    rw [max_eq_left h'.le, hp.2 (hd.trans h'), add_sub_cancel_left, he,
      max_eq_right zero_le_one, one_mul]

private theorem cut_zero (a : Code) {e δ : ℝ} (hd : 0 < δ)
    {p : P} (hp : p ∈ half a e) (he : e * e = 1) : cut a (-e) δ p = 0 := by
  unfold cut
  split
  · rfl
  next h =>
    have h' := lt_of_not_ge h
    rw [max_eq_left h'.le, hp.2 (hd.trans h'), add_sub_cancel_left, neg_mul, he,
      max_eq_left (by norm_num), zero_mul]

private theorem cuts {ε : ℝ} (hε : 0 < ε) (a : Code) :
    ∃ d f : ℝ, 0 < d ∧ d < ε ∧ 0 < f ∧ f < ε ∧
      wave a (time d) = 12 ∧ wave a (time f) = -12 := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨coord (mid (6*n)), coord (mid (6*n+3)), coord_pos ?_, coord_small hε ?_,
    coord_pos ?_, coord_small hε ?_, by rw [time_coord, high], by rw [time_coord, low]⟩
  all_goals unfold mid; push_cast; linarith [Nat.cast_nonneg (α := ℝ) n]

/-- Cut both graphs at abscissas below ε. Keep height on the tails, extending
linearly beyond the two height extremes on the initial arcs. -/
private theorem chainable (a : Code) :
    TopologyByExample.OpenProblems.IsChainableContinuum ↥(snake a) := by
  refine TopologyByExample.RayChains.isChainableContinuum_of_maps
    ((half_compact a _).union (half_compact a _)) (snake_connected a)
    ⟨(0,0), Or.inl (line_mem _ _ (vert (by norm_num))),
      (0,1), Or.inl (line_mem _ _ (vert (by norm_num))), by norm_num⟩ ?_
  intro ε hε
  obtain ⟨d, f, hd, hd', hf, hf', hw, hw'⟩ := cuts hε a
  let φ : P → ℝ := fun p ↦ p.2 + cut a 1 d p + cut a (-1) f p
  have cases (p : P) (hp : p ∈ snake a) :
      (p.1 < ε ∧ φ p = p.2 ∧ -13 ≤ φ p ∧ φ p ≤ 13) ∨
      (13 < φ p ∧ φ p = 13 + (p.1 - d) ∧ p.2 = wave a (time p.1) + 1) ∨
      (φ p < -13 ∧ φ p = -13 - (p.1 - f) ∧ p.2 = wave a (time p.1) + -1) := by
    have hb := snake_box a hp
    have hl : -13 ≤ p.2 := hb.1.2
    have hu : p.2 ≤ 13 := hb.2.2
    unfold φ
    rcases hp with hp | hp
    · rw [cut_val a hd hp (by norm_num), cut_zero a hf hp (by norm_num)]
      split
      · left; exact ⟨by linarith, by ring, by linarith, by linarith⟩
      · right; left; exact ⟨by linarith, by ring, hp.2 (by linarith)⟩
    · have hz := cut_zero a hd hp (by norm_num)
      rw [neg_neg] at hz
      rw [hz, cut_val a hf hp (by norm_num)]
      split
      · left; exact ⟨by linarith, by ring, by linarith, by linarith⟩
      · right; right; exact ⟨by linarith, by ring, hp.2 (by linarith)⟩
  refine ⟨φ, (continuous_snd.add (cut_cont a hd (by simpa using hw))).add
    (cut_cont a hf (by simpa using hw')), ?_⟩
  intro p hp q hq heq
  have h0 : 0 ≤ p.1 := (snake_box a hp).1.1
  have h1 : 0 ≤ q.1 := (snake_box a hq).1.1
  have same (hx : p.1 = q.1) (hy : p.2 = q.2) : dist p q < ε := by
    rwa [Prod.ext hx hy, dist_self]
  rcases cases p hp with ⟨_, _, _, _⟩ | ⟨_, _, h⟩ | ⟨_, _, h⟩ <;>
    rcases cases q hq with ⟨_, _, _, _⟩ | ⟨_, _, h'⟩ | ⟨_, _, h'⟩ <;>
    try exfalso; linarith
  · rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq, max_lt_iff, abs_lt, abs_lt]
    constructor <;> constructor <;> linarith
  all_goals
    have hx : p.1 = q.1 := by linarith
    exact same hx (by rw [h, h', hx])


private def Close (h : P ≃ₜ P) := ∀ p ∈ box, dist (h p) p < 1/10

private theorem close_xy {h : P ≃ₜ P} (hh : Close h) {p : P} (hp : p ∈ box) :
    (-(1/10) < (h p).1 - p.1 ∧ (h p).1 - p.1 < 1/10) ∧
    (-(1/10) < (h p).2 - p.2 ∧ (h p).2 - p.2 < 1/10) := by
  simpa only [Prod.dist_eq, max_lt_iff, Real.dist_eq, abs_lt] using hh p hp

private abbrev J : Set ℝ := Icc (-12.5) 12.5

/-- A path threading between the graphs cannot track a vertical segment. -/
private theorem no_pass (a : Code) (t : ℝ → ℝ) (ht : ContinuousOn t J)
    (ht0 : ∀ y ∈ J, 0 ≤ t y) (hw : ∀ y ∈ J, |wave a (t y) - y| < 2) : False := by
  have ha : (-12.5 : ℝ) ∈ J := by norm_num [J]
  have hb : (12.5 : ℝ) ∈ J := by norm_num [J]
  obtain ⟨k, hkl, hku⟩ := near_low a (ht0 _ ha)
    (by linarith [(abs_lt.mp (hw _ ha)).2])
  obtain ⟨l, hll, hlu⟩ := near_high a (ht0 _ hb)
    (by linarith [(abs_lt.mp (hw _ hb)).1])
  have hbad (u v : ℝ) (hu : u ∈ J) (hv : v ∈ J) (huv : u ≤ v)
      (i j : ℕ) (hi : i % 2 = 0) (hj : j % 2 ≠ 0)
      (h1 : t u = mid i) (h2 : t v = mid j) : False := by
    have hw1 := (abs_lt.mp (hw _ hu)).2
    have hw2 := (abs_lt.mp (hw _ hv)).1
    rw [h1, peak, sign, ite_eq_left hi] at hw1
    rw [h2, peak, sign, ite_eq_right hj] at hw2
    linarith only [hw1, hw2, huv, (amp_bounds a i).1, (amp_bounds a j).1]
  rcases le_or_gt l k with h | h
  · have he : (l : ℝ) ≤ k := by exact_mod_cast h
    obtain ⟨v,hv,h2⟩ := intermediate_value_Icc' ha.2 ht
      (show mid (6*k+1) ∈ Icc (t 12.5) (t (-12.5)) by
        unfold mid; push_cast; constructor <;> linarith)
    obtain ⟨u,hu,h1⟩ := intermediate_value_Icc' hv.1
      (ht.mono (Icc_subset_Icc_right hv.2))
      (show mid (6*k+2) ∈ Icc (t v) (t (-12.5)) by
        unfold mid at *; push_cast at *; constructor <;> linarith)
    exact hbad u v ⟨hu.1, hu.2.trans hv.2⟩ hv hu.2 _ _ (by omega) (by omega) h1 h2
  · have he : (k : ℝ) + 1 ≤ l := by exact_mod_cast h
    obtain ⟨v,hv,h2⟩ := intermediate_value_Icc ha.2 ht
      (show mid (6*k+5) ∈ Icc (t (-12.5)) (t 12.5) by
        unfold mid; push_cast; constructor <;> linarith)
    obtain ⟨u,hu,h1⟩ := intermediate_value_Icc hv.1
      (ht.mono (Icc_subset_Icc_right hv.2))
      (show mid (6*k+4) ∈ Icc (t (-12.5)) (t v) by
        unfold mid at *; push_cast at *; constructor <;> linarith)
    exact hbad u v ⟨hu.1, hu.2.trans hv.2⟩ hv hu.2 _ _ (by omega) (by omega) h1 h2

private theorem crossing (a : Code) {h : P ≃ₜ P} (hh : Close h)
    (hr : ∃ y ∈ J, 0 ≤ (h (0, y)).1) : (h '' line ∩ snake a).Nonempty := by
  by_contra hn
  let p : ℝ → P := fun y ↦ h (0, y)
  have hc : Continuous p := h.continuous.comp (continuous_const.prodMk continuous_id)
  have hv (y) (hy : y ∈ J) : ((0 : ℝ),y) ∈ line :=
    vert (abs_le.mpr ⟨by linarith [hy.1], by linarith [hy.2]⟩)
  have hb (y) (hy : y ∈ J) : (p y).1 < 1 ∧ |(p y).2 - y| < 1/10 ∧ |(p y).2| ≤ 13 := by
    have he := close_xy hh (hv y hy).1
    change (-(1/10) < (p y).1 - 0 ∧ (p y).1 - 0 < 1/10) ∧
      (-(1/10) < (p y).2 - y ∧ (p y).2 - y < 1/10) at he
    exact ⟨by linarith, abs_lt.mpr he.2, abs_le.mpr
      ⟨by linarith [hy.1], by linarith [hy.2]⟩⟩
  have hn' (y) (hy : y ∈ J) : p y ∉ snake a := fun hm ↦ hn ⟨_, ⟨_, hv y hy, rfl⟩, hm⟩
  have hx (y) (hy : y ∈ J) : 0 < (p y).1 := by
    by_contra! hz
    obtain ⟨z,hz',hr⟩ := hr
    obtain ⟨w,hw,hw'⟩ := isPreconnected_Icc.intermediate_value hy hz' hc.fst.continuousOn
      ⟨hz,hr⟩
    apply hn' _ hw
    left
    apply line_mem
    rw [← (show ((p w).1,(p w).2) = p w from rfl), show (p w).1 = 0 from hw']
    exact vert (hb w hw).2.2
  let t := fun y ↦ time (p y).1
  have ht : ContinuousOn t J :=
    (continuousOn_const.div hc.fst.continuousOn (fun y hy ↦ (hx y hy).ne')).sub continuousOn_const
  have ht0 (y) (hy : y ∈ J) : 0 ≤ t y := time_pos (hx _ hy) (hb _ hy).1.le
  let d := fun y ↦ (p y).2 - wave a (t y)
  have hd : ContinuousOn d J := hc.snd.continuousOn.sub ((cont_wave a).comp_continuousOn ht)
  have hd' (y) (hy : y ∈ J) : d y ≠ 1 ∧ d y ≠ -1 := by
    have hb' : p y ∈ box :=
      ⟨⟨(hx _ hy).le, (abs_le.mp (hb _ hy).2.2).1⟩,
       ⟨(hb _ hy).1.le, (abs_le.mp (hb _ hy).2.2).2⟩⟩
    unfold d
    constructor
    · exact fun h1 ↦ hn' _ hy (Or.inl ⟨hb', fun _ ↦ by unfold t at h1; linarith⟩)
    · exact fun h1 ↦ hn' _ hy (Or.inr ⟨hb', fun _ ↦ by unfold t at h1; linarith⟩)
  have ha : (-12.5 : ℝ) ∈ J := by norm_num [J]
  have hc' : (12.5 : ℝ) ∈ J := by norm_num [J]
  have h1 : d (-12.5) < 1 := by
    unfold d
    linarith [(abs_lt.mp (hb _ ha).2.1).2,
      (abs_le.mp ((abs_wave a (ht0 _ ha)).trans (amp_bounds _ _).2.1)).1]
  have h2 : -1 < d 12.5 := by
    unfold d
    linarith [(abs_lt.mp (hb _ hc').2.1).1,
      (abs_le.mp ((abs_wave a (ht0 _ hc')).trans (amp_bounds _ _).2.1)).2]
  apply no_pass a t ht ht0
  intro y hy
  have h3 : d y < 1 := by
    by_contra! h3
    obtain ⟨z,hz,he⟩ := isPreconnected_Icc.intermediate_value ha hy hd ⟨h1.le,h3⟩
    exact (hd' z hz).1 he
  have h4 : -1 < d y := by
    by_contra! h4
    obtain ⟨z,hz,he⟩ := isPreconnected_Icc.intermediate_value hy hc' hd ⟨h4,h2.le⟩
    exact (hd' z hz).2 he
  unfold d at h3 h4
  apply abs_lt.mpr
  constructor <;> linarith [abs_lt.mp (hb y hy).2.1]

private theorem either_right {h : P ≃ₜ P} (hh : Close h) :
    (∃ y ∈ J, 0 ≤ (h (0, y)).1) ∨ (∃ y ∈ J, 0 ≤ (h.symm (0, y)).1) := by
  rcases le_or_gt 0 (h (0,0)).1 with hr | hr
  · exact Or.inl ⟨0, by norm_num [J], hr⟩
  right
  have hc : Continuous (fun x : ℝ ↦ (h (x,0)).1) :=
    (h.continuous.comp (continuous_id.prodMk continuous_const)).fst
  have hb (x : ℝ) (hx : x ∈ Icc (0 : ℝ) 1) : (x,(0 : ℝ)) ∈ box :=
    ⟨⟨hx.1, by norm_num⟩, ⟨hx.2, by norm_num⟩⟩
  have hx := (close_xy hh (hb 1 (by simp))).1.1
  obtain ⟨x, hx', he⟩ := intermediate_value_Icc zero_le_one hc.continuousOn
    ⟨hr.le, show 0 ≤ (h (1,0)).1 by norm_num at hx; linarith⟩
  refine ⟨(h (x,0)).2, ?_, ?_⟩
  · have hy := (close_xy hh (hb _ hx')).2
    norm_num at hy
    constructor <;> linarith
  · rw [show ((0 : ℝ), (h (x,0)).2) = h (x,0) from Prod.ext he.symm rfl, h.symm_apply_apply]
    exact hx'.1


/-- A path starting off the central segment cannot reach it in finite time. -/
private theorem ray_pos (b : Code) (p : ℝ → P) (hc : ContinuousOn p (Ici 0))
    (hp : ∀ t ≥ 0, p t ∈ snake b) (h0 : 0 < (p 0).1) :
    ∀ t ≥ 0, 0 < (p t).1 := by
  intro t ht
  by_contra! hn
  have hz : (p t).1 = 0 := le_antisymm hn (snake_box b (hp t ht)).1.1
  have hcc := hc.mono (Icc_subset_Ici_self (b := 0) (a := t))
  have hk : IsCompact (Icc 0 t ∩ (fun s ↦ (p s).1) ⁻¹' {0}) :=
    by
      let : CompactSpace (Icc (0 : ℝ) t) := isCompact_iff_compactSpace.mp isCompact_Icc
      have hcl := (isClosed_singleton (x := (0 : ℝ))).preimage
        (continuousOn_iff_continuous_domRestrict.mp hcc.fst)
      have he : Icc 0 t ∩ (fun s ↦ (p s).1) ⁻¹' {0} = Subtype.val ''
          ((Icc (0 : ℝ) t).domRestrict fun x ↦ (p x).1) ⁻¹' {0} := by
        ext v
        exact ⟨fun h ↦ ⟨⟨v,h.1⟩,h.2,rfl⟩, by rintro ⟨x,hx,rfl⟩; exact ⟨x.property,hx⟩⟩
      rw [he]
      exact hcl.isCompact.image continuous_subtypeVal
  obtain ⟨u,⟨hu,hu'⟩,hmin⟩ := hk.exists_isLeast ⟨t, ⟨ht,le_rfl⟩, hz⟩
  change (p u).1 = 0 at hu'
  have hu0 := hu.1.lt_of_ne (by rintro he; rw [← he] at hu'; exact h0.ne' hu')
  obtain ⟨δ,hd,hδ⟩ := Metric.continuousWithinAt_iff.mp (hc.snd _ hu.1) 1 zero_lt_one
  let s := max (u/2) (u-δ/2)
  have hs : 0 ≤ s := le_trans (by linarith : 0 ≤ u/2) (le_max_left _ _)
  have hsu : s < u := max_lt (by linarith) (by linarith)
  have hsx : 0 < (p s).1 := by
    refine lt_of_le_of_ne (snake_box b (hp s hs)).1.1 ?_
    exact fun he ↦ hsu.not_ge (hmin ⟨⟨hs, hsu.le.trans hu.2⟩, he.symm⟩)
  have hw (x : ℝ) (hx : 0 < x) (hxs : x < (p s).1) :
      |wave b (time x) - (p u).2| < 2 := by
    obtain ⟨v,hv,he⟩ := intermediate_value_Icc' hsu.le
      (hc.fst.mono (Icc_subset_Ici_self.trans (Ici_subset_Ici.mpr hs)))
      (show x ∈ Icc (p u).1 (p s).1 from ⟨hu'.symm ▸ hx.le,hxs.le⟩)
    have hv0 := hs.trans hv.1
    have hδ' := hδ hv0 (by
      rw [Real.dist_eq, abs_lt]
      constructor <;> linarith [le_max_right (u/2) (u-δ/2), hv.1, hv.2])
    rw [Real.dist_eq, abs_lt] at hδ'
    change (p v).1 = x at he
    rw [← he] at hx ⊢
    rcases hp v hv0 with hm | hm <;> rw [hm.2 hx] at hδ' <;>
      rw [abs_lt] <;> constructor <;> linarith
  obtain ⟨d,f,hd,hd',hf,hf',hw1,hw2⟩ := cuts hsx b
  linarith [abs_lt.mp (hw d hd hd'), abs_lt.mp (hw f hf hf')]

private theorem match_time (a b : Code) {h : P ≃ₜ P} (hh : Close h)
    {e : ℝ} (he : |e| ≤ 1) (hr : ∀ t ≥ 0, h (point a e t) ∈ snake b) :
    ∃ σ : ℝ → ℝ, ContinuousOn σ (Ici 0) ∧ StrictMonoOn σ (Ici 0) ∧
    σ 0 < 1 / 2 ∧ ∀ t ≥ 0, 0 ≤ σ t ∧ |wave a t - wave b (σ t)| < 5 / 2 := by
  let p := fun t ↦ h (point a e t)
  have hc : ContinuousOn p (Ici 0) := h.continuous.comp_continuousOn (ray_cont a e)
  have hc' (t) (ht : 0 ≤ t) : |(p t).1 - coord t| < 1/10 ∧
      |(p t).2 - (wave a t + e)| < 1/10 := by
    exact ⟨abs_lt.mpr (close_xy hh (ray_mem a he ht).1).1,
      abs_lt.mpr (close_xy hh (ray_mem a he ht).1).2⟩
  have h0 : 9/10 < (p 0).1 := by
    have h' := abs_lt.mp (hc' 0 le_rfl).1
    norm_num [coord] at h'
    linarith
  have hx := ray_pos b p hc hr (by linarith)
  let σ := fun t ↦ time (p t).1
  have hσ : ContinuousOn σ (Ici 0) :=
    (continuousOn_const.div hc.fst (fun t ht ↦ (hx t ht).ne')).sub continuousOn_const
  let d := fun t ↦ (p t).2 - wave b (σ t)
  have hd : ContinuousOn d (Ici 0) := hc.snd.sub ((cont_wave b).comp_continuousOn hσ)
  have hd' (t) (ht : 0 ≤ t) : d t = 1 ∨ d t = -1 := by
    have hm : p t ∈ snake b := hr _ ht
    rcases hm with hm | hm <;> simp [d, σ, hm.2 (hx _ ht)]
  have hinj : InjOn σ (Ici 0) := by
    have hno (t u) (ht : t ∈ Ici 0) (hu : u ∈ Ici 0) (h1 : d t = -1) (h2 : d u = 1) :
        False := by
      obtain ⟨s,hs,hs'⟩ := isPreconnected_Ici.intermediate_value ht hu hd
        (show 0 ∈ Icc (d t) (d u) by rw [h1,h2]; norm_num)
      rcases hd' s hs with hs'' | hs'' <;> linarith
    intro t ht u hu heq
    have hz : d t = d u := by
      rcases hd' t ht with h1 | h1 <;> rcases hd' u hu with h2 | h2
      · exact h1.trans h2.symm
      · exact (hno _ _ hu ht h2 h1).elim
      · exact (hno _ _ ht hu h1 h2).elim
      · exact h1.trans h2.symm
    have hp : p t = p u := by
      apply Prod.ext
      · simpa only [σ, coord_time] using congrArg coord heq
      · unfold d at hz
        rw [heq] at hz
        exact by linarith
    simpa only [point, time_coord] using congrArg (fun q : P ↦ time q.1) (h.injective hp)
  have hσ0 : σ 0 < 1 / 2 := by
    rw [show σ 0 = 1 / (p 0).1 - 1 from rfl, sub_lt_iff_lt_add, div_lt_iff₀ (hx 0 le_rfl)]
    linarith
  have hσ1 : 1 / 2 < σ 1 := by
    have h' := abs_lt.mp (hc' 1 zero_le_one).1
    unfold coord at h'
    rw [show σ 1 = 1 / (p 1).1 - 1 from rfl, lt_sub_iff_add_lt, lt_div_iff₀ (hx 1 zero_le_one)]
    linarith
  refine ⟨σ,hσ,?_,hσ0,?_⟩
  · intro t ht u hu htu
    have hu' : 0 ≤ max 1 u := zero_le_one.trans (le_max_left _ _)
    rcases ContinuousOn.strictMonoOn_of_injOn_Icc' hu'
      (hσ.mono Icc_subset_Ici_self) (hinj.mono Icc_subset_Ici_self) with h' | h'
    · exact h' ⟨ht,htu.le.trans (le_max_right _ _)⟩ ⟨hu,le_max_right _ _⟩ htu
    · exact (hσ0.trans hσ1).asymm
        (h' ⟨le_rfl,hu'⟩ ⟨zero_le_one,le_max_left _ _⟩ zero_lt_one) |>.elim
  · intro t ht
    refine ⟨time_pos (hx _ ht) (snake_box b (hr _ ht)).2.1, ?_⟩
    have h' := abs_lt.mp (hc' _ ht).2
    have he' := abs_le.mp he
    rcases hd' t ht with hd | hd <;> unfold d at hd <;> apply abs_lt.mpr <;>
      constructor <;> linarith


private theorem mid_pos (n : ℕ) : 0 ≤ mid n := by
  unfold mid
  positivity

private theorem signal (a b : Code) (n : ℕ) {t : ℝ}
    (ht : |wave a (mid n) - wave b t| < 5 / 2) :
    amp a n - 5 / 2 < sign n * wave b t ∧ 0 < sign n * wave b t := by
  rw [peak, abs_lt] at ht
  rcases sign_cases n with hs | hs <;> rw [hs] at ht ⊢ <;>
    constructor <;> linarith [(amp_bounds a n).1]

private theorem advance (a : Code) (n : ℕ) {t : ℝ} (ht : n ≤ t)
    (hs : 0 < sign (n + 1) * wave a t) : (↑(n+1 : ℕ) : ℝ) ≤ t := by
  rw [Nat.cast_succ]
  by_contra! hn
  rw [sign_succ, neg_mul] at hs
  linarith [(pulse a (n := n) ⟨ht, hn.le⟩).1]

/-- Track pulse indices in both directions using the alternating signs. -/
private theorem compare_amp (a b : Code) (σ : ℝ → ℝ)
    (hc : ContinuousOn σ (Ici 0)) (hm : StrictMonoOn σ (Ici 0)) (h0 : σ 0 < 1 / 2)
    (hw : ∀ t ≥ 0, 0 ≤ σ t ∧ |wave a t - wave b (σ t)| < 5 / 2) (n : ℕ) :
    amp a n - 5 / 2 < amp b n := by
  have h1 (m : ℕ) := signal a b m (hw _ (mid_pos m)).2
  have h2 (m : ℕ) (t : ℝ) (ht : 0 ≤ t) (he : σ t = mid m) : 0 < sign m * wave a t := by
    refine (signal b a m ?_).2
    rw [← he, abs_sub_comm]
    exact (hw _ ht).2
  have lower (m : ℕ) : (m : ℝ) ≤ σ (mid m) := by
    induction m with
    | zero => simpa using (hw _ (mid_pos 0)).1
    | succ m ih =>
      exact advance b m (ih.trans (hm.monotoneOn (mid_pos _) (mid_pos _)
        (by simp [mid]))) (h1 _).2
  have back (m : ℕ) (t : ℝ) (ht : 0 ≤ t) (he : σ t = mid m) : (m : ℝ) ≤ t := by
    induction m generalizing t with
    | zero => simpa using ht
    | succ m ih =>
      obtain ⟨u,hu,hu'⟩ := intermediate_value_Icc ht (hc.mono Icc_subset_Ici_self)
        (show mid m ∈ Icc (σ 0) (σ t) by
          rw [he]
          unfold mid
          push_cast
          constructor <;> linarith [Nat.cast_nonneg (α := ℝ) m])
      exact advance a m ((ih _ hu.1 hu').trans hu.2) (h2 _ _ ht he)
  have upper : σ (mid n) ≤ (n : ℝ) + 1 := by
    have h3 : σ (mid n) < mid (n+1) := by
      by_contra! h3
      obtain ⟨t,ht,he⟩ := intermediate_value_Icc (mid_pos n) (hc.mono Icc_subset_Ici_self)
        (show mid (n+1) ∈ Icc (σ 0) (σ (mid n)) from
          ⟨by unfold mid; push_cast; linarith [Nat.cast_nonneg (α := ℝ) n], h3⟩)
      have h4 := back (n+1) _ ht.1 he
      have h5 := ht.2
      unfold mid at h5
      push_cast at h4
      linarith
    by_contra! hn
    have hp := (pulse b (n := n+1) (t := σ (mid n)) (by
      unfold mid at h3 hn ⊢
      push_cast at h3 ⊢
      constructor <;> linarith)).1
    rw [sign_succ, neg_mul] at hp
    linarith [(h1 n).2]
  exact (h1 n).1.trans_le (pulse b (n := n) ⟨lower n, upper⟩).2

private theorem ray_equal (a b : Code) {h : P ≃ₜ P} (hh : Close h)
    {e : ℝ} (he : |e| ≤ 1) (hr : ∀ t ≥ 0, h (point a e t) ∈ snake b) : a = b := by
  obtain ⟨σ,hc,hm,h0,hw⟩ := match_time a b hh he hr
  funext k
  have h1 := compare_amp a b σ hc hm h0 hw (6*k+1)
  have h2 := compare_amp a b σ hc hm h0 hw (6*k+2)
  simp only [amp, show (6*k+1) % 3 = 1 by omega, show (6*k+1) % 6 = 1 by omega,
    show (6*k+1) / 6 = k by omega, show (6*k+2) % 3 = 2 by omega,
    show (6*k+2) % 6 = 2 by omega, show (6*k+2) / 6 = k by omega] at h1 h2
  cases ha : a k <;> cases hb : b k <;>
    first | rfl | solve | norm_num [ha,hb] at h1 | norm_num [ha,hb] at h2



open TopologyByExample.OpenProblems

private theorem small_map {M : Set P} (hM : IsChainableContinuum ↥M)
    {ε : ℝ} (he : 0 < ε) :
    ∃ g : C(P, ℝ), ∀ p ∈ M, ∀ q ∈ M, g p = g q → dist p q < ε := by
  obtain ⟨f,hf,_,hs⟩ := hM.2 ε he
  have hc : IsCompact M := isCompact_iff_compactSpace.mpr hM.1.1.2.1
  obtain ⟨g,hg⟩ := ContinuousMap.exists_extension hc.isClosed.isClosedEmbedding_subtypeVal
    (⟨fun p ↦ (f p).val, continuous_subtypeVal.comp hf⟩ : C(↥M,ℝ))
  have hfg (p : M) : g p = (f p).val := DFunLike.congr_fun hg p
  refine ⟨g,fun p hp q hq heq ↦ hs (f ⟨q,hq⟩) ⟨p,hp⟩ ⟨q,hq⟩ (Subtype.ext ?_) rfl⟩
  rw [← hfg, ← hfg]
  exact heq

private theorem middle {M A : Set P} {ε : ℝ} {g : C(P, ℝ)}
    (hg : ∀ p ∈ M, ∀ q ∈ M, g p = g q → dist p q < ε)
    {x : P} (hx : x ∈ M) (hA : IsConnected A) (hAM : A ⊆ M)
    ⦃y z : P⦄ (hy : y ∈ A) (hz : z ∈ A)
    (hb : Metric.ball x ε ⊆ Aᶜ) : ¬ (g y ≤ g x ∧ g x ≤ g z) := by
  intro he
  obtain ⟨p,hp,hpx⟩ := hA.isPreconnected.intermediate_value hy hz g.continuous.continuousOn he
  exact hb (hg p (hAM hp) x hx hpx) hp

/-- Of three subcontinua of a chainable continuum through one point, one is
contained in the union of the other two. -/
private theorem triod {M A B C : Set P} (hM : IsChainableContinuum ↥M)
    (ha : IsCompact A) (hb : IsCompact B) (hc : IsCompact C)
    (ha' : IsConnected A) (hb' : IsConnected B) (hc' : IsConnected C)
    (hA : A ⊆ M) (hB : B ⊆ M) (hC : C ⊆ M)
    {p : P} (hp : p ∈ A) (hq : p ∈ B) (hr : p ∈ C) :
    A ⊆ B ∪ C ∨ B ⊆ C ∪ A ∨ C ⊆ A ∪ B := by
  by_contra! hh
  obtain ⟨x,hx,hx'⟩ := not_subset.mp hh.1
  obtain ⟨y,hy,hy'⟩ := not_subset.mp hh.2.1
  obtain ⟨z,hz,hz'⟩ := not_subset.mp hh.2.2
  obtain ⟨r,hr',h1⟩ := Metric.isOpen_iff.mp (hb.union hc).isClosed.isOpen_compl x hx'
  obtain ⟨s,hs',h2⟩ := Metric.isOpen_iff.mp (hc.union ha).isClosed.isOpen_compl y hy'
  obtain ⟨t,ht',h3⟩ := Metric.isOpen_iff.mp (ha.union hb).isClosed.isOpen_compl z hz'
  obtain ⟨g,hg⟩ := small_map hM (lt_min hr' (lt_min hs' ht'))
  have h₁ := (Metric.ball_subset_ball (min_le_left r (min s t))).trans h1
  have h₂ :=
    (Metric.ball_subset_ball ((min_le_right r (min s t)).trans (min_le_left _ _))).trans h2
  have h₃ :=
    (Metric.ball_subset_ball ((min_le_right r (min s t)).trans (min_le_right _ _))).trans h3
  have hxy := middle hg (hA hx) (hb'.union ⟨p,hq,hr⟩ hc') (union_subset hB hC)
  have hyz := middle hg (hB hy) (hc'.union ⟨p,hr,hp⟩ ha') (union_subset hC hA)
  have hzx := middle hg (hC hz) (ha'.union ⟨p,hp,hq⟩ hb') (union_subset hA hB)
  have h4 := hxy (Or.inl hy) (Or.inr hz) h₁
  have h5 := hxy (Or.inr hz) (Or.inl hy) h₁
  have h6 := hyz (Or.inl hz) (Or.inr hx) h₂
  have h7 := hyz (Or.inr hx) (Or.inl hz) h₂
  have h8 := hzx (Or.inl hx) (Or.inr hy) h₃
  have h9 := hzx (Or.inr hy) (Or.inl hx) h₃
  grind

open TopologicalSpace

private theorem crowd {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (f : Code → X) (U : Code → Set X) (hU : ∀ a, U a ∈ 𝓝 (f a)) :
    ∃ a b, a ≠ b ∧ f b ∈ U a := by
  choose V hV hm hs using fun a ↦ (isBasis_countableBasis X).mem_nhds_iff.mp (hU a)
  by_contra! hn
  have hi : Injective V := by
    intro a b heq
    by_contra h
    exact hn _ _ h (hs a (heq.symm ▸ hm b))
  have : Countable ↥(countableBasis X) := countable_countableBasis X
  have : Countable Code := (show Injective (fun a ↦ (⟨V a,hV a⟩ : countableBasis X)) from
    fun _ _ h ↦ hi (congrArg Subtype.val h)).countable
  obtain ⟨g,hg⟩ := exists_surjective_nat Code
  obtain ⟨n,he⟩ := hg (fun i ↦ !(g i i))
  have hey := congrFun he n
  simp at hey

private theorem two (g : Code → P ≃ₜ P) :
    ∃ a b, a ≠ b ∧ Close ((g b).trans (g a).symm) ∧ Close ((g a).trans (g b).symm) := by
  let X := C(P, P) × C(P, P)
  let f : Code → X := fun a ↦ ((g a).toContinuousMap, (g a).symm.toContinuousMap)
  let _ : CompactSpace ↥box := isCompact_iff_compactSpace.mp isCompact_Icc
  let F (a) (x : X) := ((g a).symm.toContinuousMap.comp x.1).restrict box
  let G (a) (x : X) := (x.2.comp (g a).toContinuousMap).restrict box
  let U (a) := {x | dist (F a x) (F a (f a)) < 1/10 ∧ dist (G a x) (G a (f a)) < 1/10}
  have hU (a) : U a ∈ 𝓝 (f a) := by
    have hF : Continuous (F a) := (ContinuousMap.continuous_restrict _).comp
      ((ContinuousMap.continuous_postcomp _).comp continuous_fst)
    have hG : Continuous (G a) := (ContinuousMap.continuous_restrict _).comp
      ((ContinuousMap.continuous_precomp _).comp continuous_snd)
    exact inter_mem (hF.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num)))
      (hG.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num)))
  obtain ⟨a,b,h,h1,h2⟩ := crowd f U hU
  refine ⟨a,b,h,?_,?_⟩
  · intro p hp
    have hh := (ContinuousMap.dist_lt_iff (by norm_num : (0 : ℝ) < 1/10)).mp h1 ⟨p,hp⟩
    change dist ((g a).symm (g b p)) ((g a).symm (g a p)) < 1/10 at hh
    rwa [Homeomorph.symm_apply_apply] at hh
  · intro p hp
    have hh := (ContinuousMap.dist_lt_iff (by norm_num : (0 : ℝ) < 1/10)).mp h2 ⟨p,hp⟩
    change dist ((g b).symm (g a p)) ((g a).symm (g a p)) < 1/10 at hh
    rwa [Homeomorph.symm_apply_apply] at hh


private theorem distinct_halves (a : Code) {t : ℝ} (ht : 0 ≤ t) {e d : ℝ} (hed : e ≠ d) :
    point a e t ∉ half a d := by
  intro hm
  have he := hm.2 (coord_pos ht)
  simp [point, time_coord, hed] at he

private theorem identify {M : Set P} (hM : IsChainableContinuum ↥M)
    (a b : Code) (g k : P ≃ₜ P) (hg : g '' snake a ⊆ M) (hk : k '' snake b ⊆ M)
    (hh : Close (k.trans g.symm)) (hi : Close (g.trans k.symm))
    (hr : ∃ y ∈ J, 0 ≤ ((k.trans g.symm) (0, y)).1) : a = b := by
  obtain ⟨_,⟨p,hp,rfl⟩,hs⟩ := crossing a hh hr
  obtain ⟨e,he,he',he''⟩ : ∃ e : ℝ, |e| ≤ 1 ∧ half a e ⊆ snake a ∧
      g.symm (k p) ∈ half a e := by
    rcases hs with hs | hs
    · exact ⟨1,by norm_num,subset_union_left,hs⟩
    · exact ⟨-1,by norm_num,subset_union_right,hs⟩
  have h1 : k p ∈ g '' half a e := ⟨_,he'', g.apply_symm_apply _⟩
  have h2 : k p ∈ k '' half b 1 := ⟨_, line_mem _ _ hp, rfl⟩
  have h3 : k p ∈ k '' half b (-1) := ⟨_, line_mem _ _ hp, rfl⟩
  rcases triod hM ((half_compact a e).image g.continuous)
    ((half_compact b 1).image k.continuous) ((half_compact b (-1)).image k.continuous)
    ((half_connected a he).image _ g.continuous.continuousOn)
    ((half_connected b (e := 1) (by norm_num)).image _ k.continuous.continuousOn)
    ((half_connected b (e := -1) (by norm_num)).image _ k.continuous.continuousOn)
    ((image_mono he').trans hg) ((image_mono subset_union_left).trans hk)
    ((image_mono subset_union_right).trans hk) h1 h2 h3 with h | h | h
  · refine ray_equal a b hi he fun t ht ↦ ?_
    rw [← image_union] at h
    obtain ⟨q,hq,hq'⟩ := h ⟨_,ray_mem a he ht,rfl⟩
    change k.symm (g (point a e t)) ∈ snake b
    rwa [← hq', k.symm_apply_apply]
  · refine (ray_equal b a hh (e := 1) (by norm_num) fun t ht ↦ ?_).symm
    rcases h ⟨_,ray_mem b (e := 1) (by norm_num) ht,rfl⟩ with ⟨q,hq,hq'⟩ | ⟨q,hq,hq'⟩
    · rw [k.injective hq'] at hq
      exact (distinct_halves b ht (by norm_num) hq).elim
    · change g.symm (k (point b 1 t)) ∈ snake a
      rw [← hq', g.symm_apply_apply]
      exact he' hq
  · refine (ray_equal b a hh (e := -1) (by norm_num) fun t ht ↦ ?_).symm
    rcases h ⟨_,ray_mem b (e := -1) (by norm_num) ht,rfl⟩ with ⟨q,hq,hq'⟩ | ⟨q,hq,hq'⟩
    · change g.symm (k (point b (-1) t)) ∈ snake a
      rw [← hq', g.symm_apply_apply]
      exact he' hq
    · rw [k.injective hq'] at hq
      exact (distinct_halves b ht (by norm_num) hq).elim

/-- No planar chainable continuum contains ambient copies of all planar chainable continua. -/
public theorem disproved : ¬ BingAmbientUniversalPlanarChainableContinuum := by
  rintro ⟨M,hM,h⟩
  choose g hg using fun a ↦ h (snake a) (chainable a)
  obtain ⟨a,b,hab,hh,hi⟩ := two g
  rcases either_right hh with hr | hr
  · exact hab (identify hM a b (g a) (g b) (hg a) (hg b) hh hi hr)
  · exact hab.symm (identify hM b a (g b) (g a) (hg b) (hg a) hi hh hr)

end
end TopologyByExample.OpenProblems.Resolved.TbeOp0913
