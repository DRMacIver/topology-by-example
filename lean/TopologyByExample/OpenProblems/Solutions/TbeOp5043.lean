/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Solution to TBE-OP-5043

Resolves `HomeomorphismGroupsRowMUA3x030HomogeneousAndNotBihomogeneousAndMetrizable` in the
affirmative by constructing a metrizable, homogeneous, non-bihomogeneous orbit space
`IrrationalShiftOrbit.Space` inside the separable metrizable space
`Y = (ℤ → C(ℝ, ℝ)) × (AddCircle 1 × AddCircle 1)`.

* Let `t : ℕ → ℕ` be a rapidly growing sequence of integers with `dist (√2 * t j) ℤ < 1 / (j + 2)`
  (via Dirichlet's pigeonhole principle).
* Define `F₀ : ℤ → C(ℝ, ℝ)` recursively so that `F₀ k = 0` for `k ≤ 0`, `F₀ 1` drops to
  `1 / (j + 2)` on `[t j - j, t j + j]` and equals `1` outside `(t j - j - 1, t j + j + 1)`, and
  for `k ≥ 2`, `F₀ k` copies `F₀ (k - 1) (· - t j)` on `[t j - j, t j + j]`.
* The space `Space` is the orbit of `(F₀, 0, 0)` under the commuting group of ambient
  homeomorphisms `Sⁿ ∘ Tₛ` (shifting the `ℤ`-index by `n` and translating `ℝ` by `s` together with
  the irrational flow `(s, √2 s) mod 1` on `AddCircle 1 × AddCircle 1`).
* `Space` is metrizable (subspace of `Y`) and homogeneous (an orbit of ambient homeomorphisms).
* Every continuous path in `Space` lifts via the irrational flow on `𝕋²` to a bounded real
  parameter `t(s)`, forcing the level `n` to be constant; thus the orbits `Pₙ` of `Tₛ` are the
  exact path-components of `Space`.
* By construction `P₁ ⊆ closure P₀` (along `t j`) while `P₀ ∩ closure P₁ = ∅` (since `F(1)(0) = 0`
  on `P₁` and `> 0` on `P₀`), so no autohomeomorphism can swap a point of `P₀` with a point of `P₁`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5043

open Set Filter Topology Function
open TopologyByExample.OpenProblems.FrontierMined

namespace IrrationalShiftOrbit

/-- Pigeonhole lemma: for any `B ≥ 1` and `N ≥ 1`, there exist `q ≥ B` and `p : ℤ` such that
`|√2 * q - p| < 1 / N`. -/
theorem exists_dirichlet_step (B N : ℕ) (_hB : 1 ≤ B) (hN : 1 ≤ N) :
    ∃ (q : ℕ) (p : ℤ), B ≤ q ∧ |Real.sqrt 2 * (q : ℝ) - (p : ℝ)| < 1 / (N : ℝ) := by
  let f : Fin (N + 1) → Fin N := fun i ↦
    ⟨Nat.floor ((N : ℝ) * Int.fract (Real.sqrt 2 * ((i.val * B : ℕ) : ℝ))), by
      have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
      have hlt : (N : ℝ) * Int.fract (Real.sqrt 2 * ((i.val * B : ℕ) : ℝ)) < (N : ℝ) := by
        have h1 := Int.fract_lt_one (Real.sqrt 2 * ((i.val * B : ℕ) : ℝ))
        nlinarith
      exact (Nat.floor_lt (by positivity)).2 hlt⟩
  have hcard : Fintype.card (Fin N) < Fintype.card (Fin (N + 1)) := by simp
  obtain ⟨i, j, hij, hfeq⟩ := Fintype.exists_ne_map_eq_of_card_lt f hcard
  wlog hlt : i.val < j.val generalizing i j
  · exact this j i hij.symm hfeq.symm (by omega)
  let a : ℕ := i.val * B
  let b : ℕ := j.val * B
  let q : ℕ := (j.val - i.val) * B
  have hqB : B ≤ q := by
    have : 1 ≤ j.val - i.val := by omega
    simpa [q] using Nat.mul_le_mul_right B this
  have hqeq : (q : ℝ) = (b : ℝ) - (a : ℝ) := by
    have hle : a ≤ b := Nat.mul_le_mul_right B hlt.le
    have : q = b - a := by dsimp [q, a, b]; exact Nat.sub_mul j.val i.val B
    rw [this, Nat.cast_sub hle]
  let xi : ℝ := Real.sqrt 2 * (a : ℝ)
  let xj : ℝ := Real.sqrt 2 * (b : ℝ)
  have hfl : Nat.floor ((N : ℝ) * Int.fract xi) = Nat.floor ((N : ℝ) * Int.fract xj) :=
    congrArg Fin.val hfeq
  have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have h1 : (Nat.floor ((N : ℝ) * Int.fract xi) : ℝ) ≤ (N : ℝ) * Int.fract xi :=
    Nat.floor_le (by positivity)
  have h2 : (N : ℝ) * Int.fract xi < (Nat.floor ((N : ℝ) * Int.fract xi) : ℝ) + 1 :=
    Nat.lt_floor_add_one _
  have h3 : (Nat.floor ((N : ℝ) * Int.fract xj) : ℝ) ≤ (N : ℝ) * Int.fract xj :=
    Nat.floor_le (by positivity)
  have h4 : (N : ℝ) * Int.fract xj < (Nat.floor ((N : ℝ) * Int.fract xj) : ℝ) + 1 :=
    Nat.lt_floor_add_one _
  rw [hfl] at h1 h2
  have hdiff : |(N : ℝ) * (Int.fract xj - Int.fract xi)| < 1 := by
    rw [abs_lt]
    constructor <;> linarith
  rw [abs_mul, abs_of_pos hNpos] at hdiff
  let p : ℤ := ⌊xj⌋ - ⌊xi⌋
  refine ⟨q, p, hqB, ?_⟩
  have hval : Real.sqrt 2 * (q : ℝ) - (p : ℝ) = Int.fract xj - Int.fract xi := by
    rw [hqeq]
    simp only [p, xj, xi, Int.cast_sub, Int.fract]
    ring
  rw [hval, lt_div_iff₀ hNpos]
  linarith

/-- Rapidly growing sequence `tSeq j` of positive integers with
`dist (√2 * tSeq j, ℤ) < 1 / (j + 2)`. -/
noncomputable def dirichletSeq : ℕ → ℕ × ℤ :=
  Nat.rec
    (let h := exists_dirichlet_step 64 2 (by omega) (by omega)
     (Classical.choose h, Classical.choose (Classical.choose_spec h)))
    (fun j cur ↦
      let h := exists_dirichlet_step (cur.1 + 2 * j + 10) (j + 3) (by omega) (by omega)
      (Classical.choose h, Classical.choose (Classical.choose_spec h)))

/-- The integer shift `tSeq j`. -/
noncomputable def tSeq (j : ℕ) : ℕ := (dirichletSeq j).1

/-- The nearest integer to `√2 * tSeq j`. -/
noncomputable def pSeq (j : ℕ) : ℤ := (dirichletSeq j).2

private theorem tSeq_zero_ge : 64 ≤ tSeq 0 :=
  (Classical.choose_spec (Classical.choose_spec
    (exists_dirichlet_step 64 2 (by omega) (by omega)))).1

private theorem tSeq_step_ge (j : ℕ) : tSeq j + 2 * j + 10 ≤ tSeq (j + 1) :=
  (Classical.choose_spec (Classical.choose_spec
    (exists_dirichlet_step ((dirichletSeq j).1 + 2 * j + 10) (j + 3) (by omega) (by omega)))).1

private theorem dirichlet_approx (j : ℕ) :
    |Real.sqrt 2 * (tSeq j : ℝ) - (pSeq j : ℝ)| < 1 / ((j + 2 : ℕ) : ℝ) := by
  cases j with
  | zero =>
    exact (Classical.choose_spec (Classical.choose_spec
      (exists_dirichlet_step 64 2 (by omega) (by omega)))).2
  | succ k =>
    exact (Classical.choose_spec (Classical.choose_spec
      (exists_dirichlet_step ((dirichletSeq k).1 + 2 * k + 10) (k + 3) (by omega) (by omega)))).2

/-- Left outer endpoint `tSeq j - j - 1` of the `j`-th bump interval. -/
noncomputable def Lpt (j : ℕ) : ℝ := (tSeq j : ℝ) - (j : ℝ) - 1

/-- Right outer endpoint `tSeq j + j + 1` of the `j`-th bump interval. -/
noncomputable def Rpt (j : ℕ) : ℝ := (tSeq j : ℝ) + (j : ℝ) + 1

private theorem tSeq_ge_linear (j : ℕ) : 2 * j + 64 ≤ tSeq j := by
  induction j with
  | zero => simpa using tSeq_zero_ge
  | succ k ih =>
    have hstep := tSeq_step_ge k
    omega

private theorem Rpt_add_four_lt_Lpt_succ (j : ℕ) : Rpt j + 4 ≤ Lpt (j + 1) := by
  have hstep : ((tSeq j + 2 * j + 10 : ℕ) : ℝ) ≤ (tSeq (j + 1) : ℝ) := by
    exact_mod_cast tSeq_step_ge j
  simp only [Rpt, Lpt, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_one] at hstep ⊢
  linarith

private theorem Rpt_lt_Lpt_of_lt {i j : ℕ} (hij : i < j) : Rpt i + 4 ≤ Lpt j := by
  induction j with
  | zero => omega
  | succ k ih =>
    rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.1 hij) with hlt | rfl
    · have h1 := ih hlt
      have h2 := Rpt_add_four_lt_Lpt_succ k
      have hLR : Lpt k ≤ Rpt k := by
        simp only [Lpt, Rpt]; linarith
      linarith
    · exact Rpt_add_four_lt_Lpt_succ i

private theorem Lpt_gt_succ (j : ℕ) : (j : ℝ) + 1 < Lpt j := by
  have h := tSeq_ge_linear j
  have h' : ((2 * j + 64 : ℕ) : ℝ) ≤ (tSeq j : ℝ) := by exact_mod_cast h
  simp only [Lpt, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat] at h' ⊢
  linarith

/-- Piecewise-linear tent function supported in `(Lpt j, Rpt j)` and equal to `1` on
`[tSeq j - j, tSeq j + j]`. -/
noncomputable def tent (j : ℕ) (x : ℝ) : ℝ :=
  max 0 (min 1 (min (x - Lpt j) (Rpt j - x)))

private theorem continuous_tent (j : ℕ) : Continuous (tent j) := by
  unfold tent
  fun_prop

private theorem tent_nonneg (j : ℕ) (x : ℝ) : 0 ≤ tent j x :=
  le_max_left _ _

private theorem tent_le_one (j : ℕ) (x : ℝ) : tent j x ≤ 1 :=
  max_le (by norm_num) (min_le_left _ _)

private theorem tent_eq_zero_of_not_mem {j : ℕ} {x : ℝ} (hx : x ∉ Ioo (Lpt j) (Rpt j)) :
    tent j x = 0 := by
  simp only [mem_Ioo, not_and_or, not_lt] at hx
  unfold tent
  rcases hx with hle | hge
  · have : min 1 (min (x - Lpt j) (Rpt j - x)) ≤ 0 :=
      (min_le_right _ _).trans ((min_le_left _ _).trans (by linarith))
    exact max_eq_left this
  · have : min 1 (min (x - Lpt j) (Rpt j - x)) ≤ 0 :=
      (min_le_right _ _).trans ((min_le_right _ _).trans (by linarith))
    exact max_eq_left this

private theorem tent_eq_one_of_mem_inner {j : ℕ} {x : ℝ}
    (h1 : (tSeq j : ℝ) - (j : ℝ) ≤ x) (h2 : x ≤ (tSeq j : ℝ) + (j : ℝ)) :
    tent j x = 1 := by
  unfold tent Lpt Rpt
  have ha : 1 ≤ x - ((tSeq j : ℝ) - (j : ℝ) - 1) := by linarith
  have hb : 1 ≤ (tSeq j : ℝ) + (j : ℝ) + 1 - x := by linarith
  have hc : 1 ≤ min (x - ((tSeq j : ℝ) - (j : ℝ) - 1))
      ((tSeq j : ℝ) + (j : ℝ) + 1 - x) := le_min ha hb
  rw [min_eq_left hc, max_eq_right (by norm_num)]

private theorem interval_disjoint {i j : ℕ} {x : ℝ}
    (hi : x ∈ Ioo (Lpt i) (Rpt i)) (hj : x ∈ Ioo (Lpt j) (Rpt j)) : i = j := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have := Rpt_lt_Lpt_of_lt hlt; linarith [hi.2, hj.1]
  · have := Rpt_lt_Lpt_of_lt hgt; linarith [hj.2, hi.1]

open Classical in
/-- Base function `F₀(1)`: equals `1 / (j + 2)` on `[tSeq j - j, tSeq j + j]` and `1` outside
the disjoint bump intervals `(Lpt j, Rpt j)`. -/
noncomputable def baseFn (x : ℝ) : ℝ :=
  if h : ∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j) then
    let j := Classical.choose h
    (1 - tent j x) + tent j x * (1 / ((j + 2 : ℕ) : ℝ))
  else 1

open Classical in
/-- Recursive step building `F₀(k + 1)` from `F₀(k)` by pasting shifted copies on each bump. -/
noncomputable def stepFn (g : ℝ → ℝ) (x : ℝ) : ℝ :=
  if h : ∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j) then
    let j := Classical.choose h
    (1 - tent j x) + tent j x * g (x - (tSeq j : ℝ))
  else 1

/-- Positive-level sequence `posFn n` (`posFn 0 = baseFn`, `posFn (n + 1) = stepFn (posFn n)`). -/
noncomputable def posFn : ℕ → ℝ → ℝ
  | 0 => baseFn
  | n + 1 => stepFn (posFn n)

private theorem baseFn_eq_on {j : ℕ} {x : ℝ} (hx : x ∈ Ioo (Lpt j) (Rpt j)) :
    baseFn x = (1 - tent j x) + tent j x * (1 / ((j + 2 : ℕ) : ℝ)) := by
  classical
  have hex : ∃ i : ℕ, x ∈ Ioo (Lpt i) (Rpt i) := ⟨j, hx⟩
  simp only [baseFn, hex, ↓reduceDIte]
  have hcho : Classical.choose hex = j := interval_disjoint (Classical.choose_spec hex) hx
  rw [hcho]

private theorem baseFn_eq_one {x : ℝ} (hx : ∀ j : ℕ, x ∉ Ioo (Lpt j) (Rpt j)) :
    baseFn x = 1 := by
  classical
  have hnot : ¬∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j) := by
    rintro ⟨j, hj⟩; exact hx j hj
  simp only [baseFn, hnot, ↓reduceDIte]

private theorem stepFn_eq_on (g : ℝ → ℝ) {j : ℕ} {x : ℝ} (hx : x ∈ Ioo (Lpt j) (Rpt j)) :
    stepFn g x = (1 - tent j x) + tent j x * g (x - (tSeq j : ℝ)) := by
  classical
  have hex : ∃ i : ℕ, x ∈ Ioo (Lpt i) (Rpt i) := ⟨j, hx⟩
  simp only [stepFn, hex, ↓reduceDIte]
  have hcho : Classical.choose hex = j := interval_disjoint (Classical.choose_spec hex) hx
  rw [hcho]

private theorem stepFn_eq_one (g : ℝ → ℝ) {x : ℝ} (hx : ∀ j : ℕ, x ∉ Ioo (Lpt j) (Rpt j)) :
    stepFn g x = 1 := by
  classical
  have hnot : ¬∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j) := by
    rintro ⟨j, hj⟩; exact hx j hj
  simp only [stepFn, hnot, ↓reduceDIte]

private theorem exists_nbhd_at_most_one_interval (x₀ : ℝ) :
    (∃ j : ℕ, ∀ x ∈ Ioo (x₀ - 1) (x₀ + 1), ∀ i : ℕ, x ∈ Ioo (Lpt i) (Rpt i) → i = j) ∨
    (∀ x ∈ Ioo (x₀ - 1) (x₀ + 1), ∀ i : ℕ, x ∉ Ioo (Lpt i) (Rpt i)) := by
  by_cases hex : ∃ j : ℕ, ∃ x ∈ Ioo (x₀ - 1) (x₀ + 1), x ∈ Ioo (Lpt j) (Rpt j)
  · left
    obtain ⟨j, x₁, hx₁, hx₁j⟩ := hex
    refine ⟨j, fun x hx i hxi ↦ ?_⟩
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := Rpt_lt_Lpt_of_lt hlt
      linarith [hx.1, hx.2, hx₁.1, hx₁.2, hxi.2, hx₁j.1]
    · have := Rpt_lt_Lpt_of_lt hgt
      linarith [hx.1, hx.2, hx₁.1, hx₁.2, hxi.1, hx₁j.2]
  · right
    intro x hx i hxi
    exact hex ⟨i, x, hx, hxi⟩

private theorem continuous_baseFn : Continuous baseFn := by
  rw [continuous_iff_continuousAt]
  intro x₀
  rcases exists_nbhd_at_most_one_interval x₀ with ⟨j, hj⟩ | hnone
  · let g : ℝ → ℝ := fun x ↦ (1 - tent j x) + tent j x * (1 / ((j + 2 : ℕ) : ℝ))
    have hg : Continuous g := by
      dsimp [g]; exact (continuous_const.sub (continuous_tent j)).add
        ((continuous_tent j).mul continuous_const)
    refine hg.continuousAt.congr ?_
    have hnb : Ioo (x₀ - 1) (x₀ + 1) ∈ 𝓝 x₀ :=
      isOpen_Ioo.mem_nhds (by constructor <;> linarith)
    filter_upwards [hnb] with x hx
    by_cases hxj : x ∈ Ioo (Lpt j) (Rpt j)
    · rw [baseFn_eq_on hxj]
    · rw [baseFn_eq_one (fun i hxi ↦ hxj ((hj x hx i hxi) ▸ hxi))]
      simp [g, tent_eq_zero_of_not_mem hxj]
  · refine (continuousAt_const (y := (1 : ℝ))).congr ?_
    have hnb : Ioo (x₀ - 1) (x₀ + 1) ∈ 𝓝 x₀ :=
      isOpen_Ioo.mem_nhds (by constructor <;> linarith)
    filter_upwards [hnb] with x hx
    exact (baseFn_eq_one (hnone x hx)).symm

private theorem continuous_stepFn {g : ℝ → ℝ} (hg : Continuous g) : Continuous (stepFn g) := by
  rw [continuous_iff_continuousAt]
  intro x₀
  rcases exists_nbhd_at_most_one_interval x₀ with ⟨j, hj⟩ | hnone
  · let f : ℝ → ℝ := fun x ↦ (1 - tent j x) + tent j x * g (x - (tSeq j : ℝ))
    have hf : Continuous f := by
      dsimp [f]
      exact (continuous_const.sub (continuous_tent j)).add
        ((continuous_tent j).mul (hg.comp (continuous_id.sub continuous_const)))
    refine hf.continuousAt.congr ?_
    have hnb : Ioo (x₀ - 1) (x₀ + 1) ∈ 𝓝 x₀ :=
      isOpen_Ioo.mem_nhds (by constructor <;> linarith)
    filter_upwards [hnb] with x hx
    by_cases hxj : x ∈ Ioo (Lpt j) (Rpt j)
    · rw [stepFn_eq_on g hxj]
    · rw [stepFn_eq_one g (fun i hxi ↦ hxj ((hj x hx i hxi) ▸ hxi))]
      simp [f, tent_eq_zero_of_not_mem hxj]
  · refine (continuousAt_const (y := (1 : ℝ))).congr ?_
    have hnb : Ioo (x₀ - 1) (x₀ + 1) ∈ 𝓝 x₀ :=
      isOpen_Ioo.mem_nhds (by constructor <;> linarith)
    filter_upwards [hnb] with x hx
    exact (stepFn_eq_one g (hnone x hx)).symm

/-- Each positive-level function `posFn n` is continuous. -/
theorem continuous_posFn (n : ℕ) : Continuous (posFn n) := by
  induction n with
  | zero => exact continuous_baseFn
  | succ k ih => exact continuous_stepFn ih

private theorem posFn_lower_bound (n : ℕ) :
    ∀ (R : ℕ) (x : ℝ), x ≤ (R : ℝ) + 1 → 1 / ((R + 2 : ℕ) : ℝ) ≤ posFn n x := by
  induction n with
  | zero =>
    intro R x hx
    change 1 / ((R + 2 : ℕ) : ℝ) ≤ baseFn x
    by_cases hex : ∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j)
    · obtain ⟨j, hxj⟩ := hex
      rw [baseFn_eq_on hxj]
      have hjle : j ≤ R := by
        by_contra hgt
        push Not at hgt
        have h1 : (R : ℝ) + 1 < (j : ℝ) + 1 := by exact_mod_cast Nat.succ_lt_succ hgt
        have h2 := Lpt_gt_succ j
        linarith [hxj.1]
      have hinv : 1 / ((R + 2 : ℕ) : ℝ) ≤ 1 / ((j + 2 : ℕ) : ℝ) := by
        refine one_div_le_one_div_of_le (by positivity) ?_
        exact_mod_cast Nat.add_le_add_right hjle 2
      have hinv1 : 1 / ((R + 2 : ℕ) : ℝ) ≤ 1 := by
        rw [div_le_one (by positivity)]; exact_mod_cast Nat.le_add_left 1 (R + 1)
      have ht0 := tent_nonneg j x
      have ht1 := tent_le_one j x
      nlinarith
    · rw [baseFn_eq_one (fun j hj ↦ hex ⟨j, hj⟩)]
      rw [div_le_one (by positivity)]
      exact_mod_cast Nat.le_add_left 1 (R + 1)
  | succ k ih =>
    intro R x hx
    change 1 / ((R + 2 : ℕ) : ℝ) ≤ stepFn (posFn k) x
    by_cases hex : ∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j)
    · obtain ⟨j, hxj⟩ := hex
      rw [stepFn_eq_on (posFn k) hxj]
      have hjle : j ≤ R := by
        by_contra hgt
        push Not at hgt
        have h1 : (R : ℝ) + 1 < (j : ℝ) + 1 := by exact_mod_cast Nat.succ_lt_succ hgt
        have h2 := Lpt_gt_succ j
        linarith [hxj.1]
      have hshift : x - (tSeq j : ℝ) ≤ (R : ℝ) + 1 := by
        have hR : (j : ℝ) ≤ (R : ℝ) := by exact_mod_cast hjle
        have := hxj.2; unfold Rpt at this; linarith
      have hg := ih R (x - (tSeq j : ℝ)) hshift
      have hinv1 : 1 / ((R + 2 : ℕ) : ℝ) ≤ 1 := by
        rw [div_le_one (by positivity)]; exact_mod_cast Nat.le_add_left 1 (R + 1)
      have ht0 := tent_nonneg j x
      have ht1 := tent_le_one j x
      nlinarith
    · rw [stepFn_eq_one (posFn k) (fun j hj ↦ hex ⟨j, hj⟩)]
      rw [div_le_one (by positivity)]
      exact_mod_cast Nat.le_add_left 1 (R + 1)

private theorem posFn_pos (n : ℕ) (x : ℝ) : 0 < posFn n x := by
  let R : ℕ := Nat.ceil (max x 0)
  have hx : x ≤ (R : ℝ) + 1 := by
    have h1 : x ≤ max x 0 := le_max_left x 0
    have h2 : max x 0 ≤ (R : ℝ) := Nat.le_ceil _
    linarith
  exact lt_of_lt_of_le (by positivity) (posFn_lower_bound n R x hx)

/-- The base sequence of continuous functions `F0 : ℤ → C(ℝ, ℝ)`. -/
noncomputable def F0 (k : ℤ) : C(ℝ, ℝ) :=
  if 0 < k then ⟨posFn (k - 1).toNat, continuous_posFn _⟩ else 0

/-- The ambient separable metrizable space `(ℤ → C(ℝ, ℝ)) × (AddCircle 1 × AddCircle 1)`. -/
abbrev Ambient : Type := (ℤ → C(ℝ, ℝ)) × (AddCircle (1 : ℝ) × AddCircle (1 : ℝ))

/-- Translation homeomorphism `T_s` on `Ambient`. -/
noncomputable def transAmb (s : ℝ) : Ambient ≃ₜ Ambient where
  toFun p :=
    (fun k ↦ ⟨fun x ↦ p.1 k (x + s), (p.1 k).continuous.comp (continuous_id.add continuous_const)⟩,
      (p.2.1 + (s : AddCircle (1 : ℝ)), p.2.2 + ((Real.sqrt 2 * s : ℝ) : AddCircle (1 : ℝ))))
  invFun p :=
    (fun k ↦ ⟨fun x ↦ p.1 k (x - s), (p.1 k).continuous.comp (continuous_id.sub continuous_const)⟩,
      (p.2.1 - (s : AddCircle (1 : ℝ)), p.2.2 - ((Real.sqrt 2 * s : ℝ) : AddCircle (1 : ℝ))))
  left_inv p := by
    cases p with | mk F uv =>
      cases uv with | mk u v =>
        refine Prod.ext (funext fun k ↦ ContinuousMap.ext fun x ↦ by simp) ?_
        simp
  right_inv p := by
    cases p with | mk F uv =>
      cases uv with | mk u v =>
        refine Prod.ext (funext fun k ↦ ContinuousMap.ext fun x ↦ by simp) ?_
        simp
  continuous_toFun := by
    refine Continuous.prodMk ?_ ?_
    · refine continuous_pi fun k ↦ ?_
      have h1 : Continuous (fun q : Ambient × ℝ ↦ q.1.1 k (q.2 + s)) :=
        continuous_eval.comp
          (((continuous_apply k).comp (continuous_fst.comp continuous_fst)).prodMk
            (continuous_snd.add continuous_const))
      exact ContinuousMap.continuous_of_continuous_uncurry _ h1
    · exact ((continuous_fst.comp continuous_snd).add continuous_const).prodMk
        ((continuous_snd.comp continuous_snd).add continuous_const)
  continuous_invFun := by
    refine Continuous.prodMk ?_ ?_
    · refine continuous_pi fun k ↦ ?_
      have h1 : Continuous (fun q : Ambient × ℝ ↦ q.1.1 k (q.2 - s)) :=
        continuous_eval.comp
          (((continuous_apply k).comp (continuous_fst.comp continuous_fst)).prodMk
            (continuous_snd.sub continuous_const))
      exact ContinuousMap.continuous_of_continuous_uncurry _ h1
    · exact ((continuous_fst.comp continuous_snd).sub continuous_const).prodMk
        ((continuous_snd.comp continuous_snd).sub continuous_const)

/-- Index-shift homeomorphism `S^n` on `Ambient`. -/
noncomputable def shiftAmb (n : ℤ) : Ambient ≃ₜ Ambient where
  toFun p := (fun k ↦ p.1 (k - n), p.2)
  invFun p := (fun k ↦ p.1 (k + n), p.2)
  left_inv p := Prod.ext (funext fun k ↦ by simp) rfl
  right_inv p := Prod.ext (funext fun k ↦ by simp) rfl
  continuous_toFun :=
    (continuous_pi fun k ↦ (continuous_apply (k - n)).comp continuous_fst).prodMk continuous_snd
  continuous_invFun :=
    (continuous_pi fun k ↦ (continuous_apply (k + n)).comp continuous_fst).prodMk continuous_snd

/-- Basepoint `(F0, (0, 0))` in `Ambient`. -/
noncomputable def baseAmb : Ambient := (F0, (0, 0))

/-- Orbit parametrization `(n, t) ↦ S^n (T_t baseAmb)`. -/
noncomputable def orbitPt (n : ℤ) (t : ℝ) : Ambient :=
  shiftAmb n (transAmb t baseAmb)

/-- The homogeneous non-bihomogeneous metrizable space: the orbit of `baseAmb`. -/
abbrev Space : Type := {p : Ambient // ∃ (n : ℤ) (t : ℝ), p = orbitPt n t}

/-- `Space` is metrizable (as a subspace of the metrizable space `Ambient`). -/
theorem metrizable : TopologicalSpace.MetrizableSpace Space := by
  have : SecondCountableTopology Space :=
    (Topology.IsInducing.mk (f := (Subtype.val : Space → Ambient)) rfl).secondCountableTopology
  exact TopologicalSpace.metrizableSpace_of_t3_secondCountable Space

private theorem transAmb_orbitPt (s : ℝ) (n : ℤ) (t : ℝ) :
    transAmb s (orbitPt n t) = orbitPt n (t + s) := by
  refine Prod.ext (funext fun k ↦ ContinuousMap.ext fun x ↦ ?_) ?_
  · change F0 (k - n) ((x + s) + t) = F0 (k - n) (x + (t + s))
    congr 1; ring
  · refine Prod.ext ?_ ?_
    · change (0 + (t : AddCircle (1 : ℝ))) + (s : AddCircle (1 : ℝ)) =
        0 + ((t + s : ℝ) : AddCircle (1 : ℝ))
      simp [QuotientAddGroup.mk_add]
    · change (0 + ((Real.sqrt 2 * t : ℝ) : AddCircle (1 : ℝ))) +
          ((Real.sqrt 2 * s : ℝ) : AddCircle (1 : ℝ)) =
        0 + ((Real.sqrt 2 * (t + s) : ℝ) : AddCircle (1 : ℝ))
      have hmul : Real.sqrt 2 * (t + s) = Real.sqrt 2 * t + Real.sqrt 2 * s := by ring
      rw [hmul]
      simp [QuotientAddGroup.mk_add]

private theorem shiftAmb_orbitPt (m n : ℤ) (t : ℝ) :
    shiftAmb m (orbitPt n t) = orbitPt (n + m) t := by
  refine Prod.ext (funext fun k ↦ ContinuousMap.ext fun x ↦ ?_) rfl
  simp [shiftAmb, transAmb, orbitPt, baseAmb, sub_sub, add_comm]

/-- `Space` is homogeneous, being an orbit of ambient homeomorphisms. -/
theorem homogeneous : HomogeneousSpace Space := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨nx, tx, hx⟩ := x.property
  obtain ⟨ny, ty, hy⟩ := y.property
  let Φ : Ambient ≃ₜ Ambient := (transAmb (ty - tx)).trans (shiftAmb (ny - nx))
  have hmem : ∀ p : Space, Φ p.val ∈ {q : Ambient | ∃ n t, q = orbitPt n t} := fun p ↦ by
    obtain ⟨n, t, hp⟩ := p.property
    refine ⟨n + (ny - nx), t + (ty - tx), ?_⟩
    change shiftAmb (ny - nx) (transAmb (ty - tx) p.val) = _
    rw [hp, transAmb_orbitPt, shiftAmb_orbitPt]
  have hmem_inv : ∀ p : Space, Φ.symm p.val ∈ {q : Ambient | ∃ n t, q = orbitPt n t} := fun p ↦ by
    obtain ⟨n, t, hp⟩ := p.property
    refine ⟨n + (-(ny - nx)), t + (-(ty - tx)), ?_⟩
    have hinv : Φ.symm p.val = transAmb (-(ty - tx)) (shiftAmb (-(ny - nx)) p.val) := by
      refine Prod.ext (funext fun k ↦ ContinuousMap.ext fun z ↦ ?_) ?_
      · simp [Φ, transAmb, shiftAmb, sub_eq_add_neg]
      · refine Prod.ext ?_ ?_
        · simp [Φ, transAmb, shiftAmb, sub_eq_add_neg, QuotientAddGroup.mk_neg]
        · change p.val.2.2 - ((Real.sqrt 2 * (ty - tx) : ℝ) : AddCircle (1 : ℝ)) =
            p.val.2.2 + ((Real.sqrt 2 * -(ty - tx) : ℝ) : AddCircle (1 : ℝ))
          rw [mul_neg, QuotientAddGroup.mk_neg, sub_eq_add_neg]
    rw [hinv, hp, shiftAmb_orbitPt, transAmb_orbitPt]
  refine ⟨⟨⟨fun p ↦ ⟨Φ p.val, hmem p⟩, fun p ↦ ⟨Φ.symm p.val, hmem_inv p⟩,
    fun p ↦ Subtype.ext (Φ.symm_apply_apply p.val),
    fun p ↦ Subtype.ext (Φ.apply_symm_apply p.val)⟩,
    Continuous.subtype_mk (Φ.continuous.comp continuous_subtypeVal) _,
    Continuous.subtype_mk (Φ.symm.continuous.comp continuous_subtypeVal) _⟩, ?_⟩
  apply Subtype.ext
  change shiftAmb (ny - nx) (transAmb (ty - tx) x.val) = y.val
  rw [hx, hy, transAmb_orbitPt, shiftAmb_orbitPt]
  have hn : nx + (ny - nx) = ny := by omega
  have ht : tx + (ty - tx) = ty := by ring
  rw [hn, ht]

/-- Point `orbitPt n t` viewed as an element of `Space`. -/
noncomputable def mkSpace (n : ℤ) (t : ℝ) : Space :=
  ⟨orbitPt n t, n, t, rfl⟩

private theorem orbitPt_eval_zero (n : ℤ) (t : ℝ) (k : ℤ) :
    (orbitPt n t).1 k 0 = F0 (k - n) t := by
  simp [orbitPt, shiftAmb, transAmb, baseAmb]

private theorem F0_eq_zero_of_le {k : ℤ} (hk : k ≤ 0) (x : ℝ) : F0 k x = 0 := by
  have hnot : ¬(0 < k) := by omega
  simp [F0, hnot]

private theorem F0_pos_of_pos {k : ℤ} (hk : 0 < k) (x : ℝ) : 0 < F0 k x := by
  simp only [F0, hk, ↓reduceIte, ContinuousMap.coe_mk]
  exact posFn_pos _ x

private theorem F0_lower_bound {k : ℤ} (hk : 0 < k) (R : ℕ) {x : ℝ} (hx : x ≤ (R : ℝ) + 1) :
    1 / ((R + 2 : ℕ) : ℝ) ≤ F0 k x := by
  simp only [F0, hk, ↓reduceIte, ContinuousMap.coe_mk]
  exact posFn_lower_bound _ R x hx

private theorem level_unique {n₁ n₂ : ℤ} {t₁ t₂ : ℝ} (h : orbitPt n₁ t₁ = orbitPt n₂ t₂) :
    n₁ = n₂ := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have h1 := congrArg (fun p : Ambient ↦ p.1 n₂ 0) h
    rw [orbitPt_eval_zero, orbitPt_eval_zero, sub_self, F0_eq_zero_of_le le_rfl] at h1
    linarith [F0_pos_of_pos (k := n₂ - n₁) (by omega) t₁]
  · have h1 := congrArg (fun p : Ambient ↦ p.1 n₁ 0) h
    rw [orbitPt_eval_zero, orbitPt_eval_zero, sub_self, F0_eq_zero_of_le le_rfl] at h1
    linarith [F0_pos_of_pos (k := n₁ - n₂) (by omega) t₂]

/-- Lift a continuous path `σ : I → AddCircle 1` to a continuous path `u : I → ℝ`. -/
private theorem exists_lift_addCircle (σ : unitInterval → AddCircle (1 : ℝ)) (hσ : Continuous σ) :
    ∃ u : unitInterval → ℝ, Continuous u ∧ ∀ s : unitInterval, (u s : AddCircle (1 : ℝ)) = σ s := by
  have hne_half : (0 : AddCircle (1 : ℝ)) ≠ ((-1 / 2 : ℝ) : AddCircle (1 : ℝ)) := by
    intro h
    rw [eq_comm, QuotientAddGroup.eq_zero_iff] at h
    obtain ⟨m, hm⟩ := h
    have h1 : (m : ℝ) = -1 / 2 := by simpa [zsmul_eq_mul] using hm
    have h2 : (2 * m : ℤ) = -1 := by
      have : ((2 * m : ℤ) : ℝ) = (-1 : ℤ) := by push_cast; linarith
      exact_mod_cast this
    omega
  let diff : unitInterval × unitInterval → AddCircle (1 : ℝ) := fun p ↦ σ p.2 - σ p.1
  have hdiff_cont : Continuous diff :=
    (hσ.comp continuous_snd).sub (hσ.comp continuous_fst)
  have hUopen : IsOpen {x : AddCircle (1 : ℝ) | x ≠ ((-1 / 2 : ℝ) : AddCircle (1 : ℝ))} :=
    isClosed_singleton.isOpen_compl
  have hdiag : ∀ s : unitInterval,
      ∃ δ > 0, ∀ a b : unitInterval, |a.val - s.val| < δ → |b.val - s.val| < δ →
        σ b - σ a ≠ ((-1 / 2 : ℝ) : AddCircle (1 : ℝ)) := fun s ↦ by
    have hmem : diff (s, s) ∈ {x : AddCircle (1 : ℝ) | x ≠ ((-1 / 2 : ℝ) : AddCircle (1 : ℝ))} := by
      simpa [diff] using hne_half
    have hpre := Metric.isOpen_iff.1 (hUopen.preimage hdiff_cont) (s, s) hmem
    obtain ⟨δ, hδ, hball⟩ := hpre
    refine ⟨δ, hδ, fun a b ha hb ↦ hball (a := (a, b)) ?_⟩
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    exact ⟨by simpa [Subtype.dist_eq, Real.dist_eq] using ha,
      by simpa [Subtype.dist_eq, Real.dist_eq] using hb⟩
  choose δf hδpos hδprop using hdiag
  let balls : unitInterval → Set unitInterval := fun s ↦ {t | |t.val - s.val| < δf s / 2}
  have hbo : ∀ s, IsOpen (balls s) := fun s ↦ by
    have : balls s = Metric.ball s (δf s / 2) := by
      ext t; simp [balls, Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    rw [this]; exact Metric.isOpen_ball
  have hbcov : (univ : Set unitInterval) ⊆ ⋃ s, balls s := fun s _ ↦
    mem_iUnion.2 ⟨s, by simp [balls]; linarith [hδpos s]⟩
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover balls hbo hbcov
  have hFne : F.Nonempty := by
    obtain ⟨s, hs, _⟩ := mem_iUnion₂.1 (hFcov (mem_univ (0 : unitInterval)))
    exact ⟨s, hs⟩
  let ε : ℝ := F.inf' hFne fun s ↦ δf s / 2
  have hεpos : 0 < ε := (Finset.lt_inf'_iff hFne).2 fun s _ ↦ by linarith [hδpos s]
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  have hNpos : 0 < N := by
    have : (0 : ℝ) < 1 / ε := by positivity
    have : (0 : ℝ) < (N : ℝ) := lt_trans this hN
    exact_mod_cast this
  have hNinv : (1 : ℝ) / (N : ℝ) < ε := by
    have hNposR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
    rw [div_lt_iff₀ hNposR]
    have := (div_lt_iff₀ hεpos).1 hN
    linarith
  have hsmall : ∀ a b : unitInterval, |a.val - b.val| ≤ 1 / (N : ℝ) →
      σ b - σ a ≠ ((-1 / 2 : ℝ) : AddCircle (1 : ℝ)) := by
    intro a b hab
    obtain ⟨s, hsF, has⟩ := mem_iUnion₂.1 (hFcov (mem_univ a))
    have hεle : ε ≤ δf s / 2 := Finset.inf'_le (f := fun s ↦ δf s / 2) hsF
    have ha : |a.val - s.val| < δf s := by
      have : |a.val - s.val| < δf s / 2 := has
      linarith [hδpos s]
    have hb : |b.val - s.val| < δf s := by
      have h1 : |a.val - s.val| < δf s / 2 := has
      have htri : |b.val - s.val| ≤ |b.val - a.val| + |a.val - s.val| := by
        simpa [sub_add_sub_cancel] using abs_add_le (b.val - a.val) (a.val - s.val)
      rw [abs_sub_comm] at hab
      linarith
    exact hδprop s a b ha hb
  -- Stepwise lift on grid points k / N
  let e : AddCircle (1 : ℝ) ≃ Ico (-1 / 2 : ℝ) (-1 / 2 + 1) := AddCircle.equivIco (1 : ℝ) (-1 / 2)
  let gridPt : ℕ → unitInterval := fun k ↦
    ⟨min 1 ((k : ℝ) / (N : ℝ)),
      ⟨le_min (by norm_num) (by positivity), min_le_left _ _⟩⟩
  let u0 : ℝ := (e (σ 0)).val
  let uGrid : ℕ → ℝ := Nat.rec u0 fun k cur ↦
    cur + (e (σ (gridPt (k + 1)) - σ (gridPt k))).val
  have huGrid_coe : ∀ k,
      (QuotientAddGroup.mk (uGrid k) : AddCircle (1 : ℝ)) = σ (gridPt k) := fun k ↦ by
    induction k with
    | zero =>
      have hg0 : gridPt 0 = 0 := Subtype.ext (by simp [gridPt])
      rw [hg0]
      exact AddCircle.coe_equivIco (p := (1 : ℝ)) (a := -1 / 2)
    | succ k ih =>
      have hstep : uGrid (k + 1) = uGrid k + (e (σ (gridPt (k + 1)) - σ (gridPt k))).val := rfl
      rw [hstep, QuotientAddGroup.mk_add, ih,
        AddCircle.coe_equivIco (p := (1 : ℝ)) (a := -1 / 2), add_sub_cancel]
  let idxOf : unitInterval → ℕ := fun s ↦ min (N - 1) (Nat.floor (s.val * (N : ℝ)))
  let u : unitInterval → ℝ := fun s ↦
    uGrid (idxOf s) + (e (σ s - σ (gridPt (idxOf s)))).val
  have hu_coe : ∀ s : unitInterval,
      (QuotientAddGroup.mk (u s) : AddCircle (1 : ℝ)) = σ s := fun s ↦ by
    change (QuotientAddGroup.mk
      (uGrid (idxOf s) + (e (σ s - σ (gridPt (idxOf s)))).val) : AddCircle (1 : ℝ)) = σ s
    rw [QuotientAddGroup.mk_add, huGrid_coe, AddCircle.coe_equivIco, add_sub_cancel]
  have hu_eq_on : ∀ k < N, ∀ s : unitInterval,
      (k : ℝ) / (N : ℝ) ≤ s.val → s.val ≤ ((k + 1 : ℕ) : ℝ) / (N : ℝ) →
      u s = uGrid k + (e (σ s - σ (gridPt k))).val := by
    intro k hk s hs1 hs2
    have hNposR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
    have hgk : (gridPt k).val = (k : ℝ) / (N : ℝ) :=
      min_eq_right ((div_le_one hNposR).2 (by exact_mod_cast hk.le))
    have hgkp1 : (gridPt (k + 1)).val = ((k + 1 : ℕ) : ℝ) / (N : ℝ) :=
      min_eq_right ((div_le_one hNposR).2 (by exact_mod_cast hk))
    by_cases hlt : s.val < ((k + 1 : ℕ) : ℝ) / (N : ℝ)
    · have hfl : Nat.floor (s.val * (N : ℝ)) = k := by
        rw [Nat.floor_eq_iff (by have := s.property.1; positivity)]
        exact ⟨(div_le_iff₀ hNposR).1 hs1, by
          have := (lt_div_iff₀ hNposR).1 hlt; push_cast at this; linarith⟩
      have hidx : idxOf s = k := by
        dsimp [idxOf]; rw [hfl]; omega
      rw [show u s = uGrid (idxOf s) + (e (σ s - σ (gridPt (idxOf s)))).val from rfl, hidx]
    · have hseq : s.val = ((k + 1 : ℕ) : ℝ) / (N : ℝ) := le_antisymm hs2 (not_lt.1 hlt)
      have hsg : s = gridPt (k + 1) := Subtype.ext (hseq.trans hgkp1.symm)
      by_cases hlast : k + 1 = N
      · have hidx : idxOf s = k := by
          dsimp [idxOf]
          have h1 : s.val * (N : ℝ) = (N : ℝ) := by
            rw [hseq, hlast, div_mul_cancel₀ _ (ne_of_gt hNposR)]
          rw [h1, Nat.floor_natCast]; omega
        rw [show u s = uGrid (idxOf s) + (e (σ s - σ (gridPt (idxOf s)))).val from rfl, hidx]
      · have hfl : Nat.floor (s.val * (N : ℝ)) = k + 1 := by
          have h1 : s.val * (N : ℝ) = ((k + 1 : ℕ) : ℝ) := by
            rw [hseq, div_mul_cancel₀ _ (ne_of_gt hNposR)]
          rw [h1, Nat.floor_natCast]
        have hidx : idxOf s = k + 1 := by
          dsimp [idxOf]; rw [hfl]; omega
        rw [show u s = uGrid (idxOf s) + (e (σ s - σ (gridPt (idxOf s)))).val from rfl,
          hidx, hsg, sub_self]
        have he0 : (e (0 : AddCircle (1 : ℝ))).val = 0 := by
          have hmem : (0 : ℝ) ∈ Ico (-1 / 2 : ℝ) (-1 / 2 + 1) := by constructor <;> norm_num
          simpa [e] using AddCircle.equivIco_coe_of_mem (p := (1 : ℝ)) (a := -1 / 2) hmem
        rw [he0, add_zero]
  -- Continuity of u via pasting on the N closed subintervals
  have hu_cont : Continuous u := by
    have hNposR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
    let seg : Fin N → Set unitInterval := fun k ↦
      {s | (k.val : ℝ) / (N : ℝ) ≤ s.val ∧ s.val ≤ ((k.val + 1 : ℕ) : ℝ) / (N : ℝ)}
    have hseg_closed : ∀ k : Fin N, IsClosed (seg k) := fun k ↦
      (isClosed_le continuous_const continuous_subtypeVal).inter
        (isClosed_le continuous_subtypeVal continuous_const)
    have hseg_cont : ∀ k : Fin N, ContinuousOn u (seg k) := fun k ↦ by
      have hgk : (gridPt k.val).val = (k.val : ℝ) / (N : ℝ) :=
        min_eq_right ((div_le_one hNposR).2 (by exact_mod_cast k.isLt.le))
      have hf_cont : ContinuousOn (fun s ↦ uGrid k.val + (e (σ s - σ (gridPt k.val))).val)
          (seg k) := by
        intro s hs
        have hdist : |(gridPt k.val).val - s.val| ≤ 1 / (N : ℝ) := by
          rw [hgk, abs_le]
          have h1 := hs.1; have h2 := hs.2
          have : ((k.val + 1 : ℕ) : ℝ) / (N : ℝ) = (k.val : ℝ) / (N : ℝ) + 1 / (N : ℝ) := by
            push_cast; ring
          constructor <;> linarith
        have hne := hsmall (gridPt k.val) s hdist
        have hc1 : ContinuousAt (fun x : AddCircle (1 : ℝ) ↦ (e x).val) (σ s - σ (gridPt k.val)) :=
          continuousAt_subtypeVal.comp (AddCircle.continuousAt_equivIco (1 : ℝ) (-1 / 2) hne)
        have hc2 : ContinuousAt (fun t ↦ σ t - σ (gridPt k.val)) s :=
          (hσ.sub continuous_const).continuousAt
        exact (continuousAt_const.add
          (hc1.comp (f := fun t ↦ σ t - σ (gridPt k.val)) hc2)).continuousWithinAt
      exact hf_cont.congr fun s hs ↦ hu_eq_on k.val k.isLt s hs.1 hs.2
    have hcov : (univ : Set unitInterval) = ⋃ k : Fin N, seg k := by
      ext s
      simp only [mem_univ, mem_iUnion, true_iff]
      let k0 : ℕ := min (N - 1) (Nat.floor (s.val * (N : ℝ)))
      have hk0 : k0 < N := by omega
      refine ⟨⟨k0, hk0⟩, ?_, ?_⟩
      · have hle : (k0 : ℝ) ≤ (Nat.floor (s.val * (N : ℝ)) : ℝ) := by
          exact_mod_cast Nat.min_le_right _ _
        have hfl : (Nat.floor (s.val * (N : ℝ)) : ℝ) ≤ s.val * (N : ℝ) :=
          Nat.floor_le (by have := s.property.1; positivity)
        exact (div_le_iff₀ hNposR).2 (hle.trans hfl)
      · dsimp only
        by_cases hlt : Nat.floor (s.val * (N : ℝ)) < N - 1
        · have hk0eq : k0 = Nat.floor (s.val * (N : ℝ)) := by omega
          rw [hk0eq]
          have h1 := Nat.lt_floor_add_one (s.val * (N : ℝ))
          rw [le_div_iff₀ hNposR]; push_cast; linarith
        · have hk0eq : k0 = N - 1 := by omega
          have h1 : k0 + 1 = N := by omega
          rw [h1, div_self (ne_of_gt hNposR)]
          exact s.property.2
    rw [continuous_iff_isClosed]
    intro F hF
    have hpre : u ⁻¹' F = ⋃ k : Fin N, (seg k ∩ u ⁻¹' F) := by
      ext s
      have hs : s ∈ ⋃ k : Fin N, seg k := hcov ▸ mem_univ s
      simp only [mem_preimage, mem_iUnion, mem_inter_iff]
      constructor
      · intro h; obtain ⟨k, hk⟩ := mem_iUnion.1 hs; exact ⟨k, hk, h⟩
      · rintro ⟨_, _, h⟩; exact h
    rw [hpre]
    exact isClosed_iUnion_of_finite fun k ↦ (hseg_cont k).preimage_isClosed_of_isClosed
      (hseg_closed k) hF
  exact ⟨u, hu_cont, hu_coe⟩

/-- A continuous path in `Space` stays within a single level `n`. -/
private theorem level_eq_of_joined {n₁ n₂ : ℤ} {t₁ t₂ : ℝ}
    (hjoin : Joined (mkSpace n₁ t₁) (mkSpace n₂ t₂)) : n₁ = n₂ := by
  obtain ⟨γ⟩ := hjoin
  have hex : ∀ s : unitInterval, ∃ n : ℤ, ∃ t : ℝ, (γ s).val = orbitPt n t := fun s ↦
    (γ s).property
  choose m t hmt using hex
  have hσ1 : Continuous fun s : unitInterval ↦ (γ s).val.2.1 :=
    (continuous_fst.comp continuous_snd).comp (continuous_subtypeVal.comp γ.continuous)
  have hσ2 : Continuous fun s : unitInterval ↦ (γ s).val.2.2 :=
    (continuous_snd.comp continuous_snd).comp (continuous_subtypeVal.comp γ.continuous)
  obtain ⟨u, hu_cont, hu_eq⟩ := exists_lift_addCircle _ hσ1
  obtain ⟨v, hv_cont, hv_eq⟩ := exists_lift_addCircle _ hσ2
  have hint1 : ∀ s : unitInterval, ∃ k₁ : ℤ, u s - t s = (k₁ : ℝ) := fun s ↦ by
    have h1 : (u s : AddCircle (1 : ℝ)) = (t s : AddCircle (1 : ℝ)) := by
      rw [hu_eq s, hmt s]; simp [orbitPt, shiftAmb, transAmb, baseAmb]
    rw [← sub_eq_zero, ← QuotientAddGroup.mk_sub, QuotientAddGroup.eq_zero_iff] at h1
    obtain ⟨k₁, hk₁⟩ := h1
    exact ⟨k₁, by simpa [zsmul_eq_mul] using hk₁.symm⟩
  have hint2 : ∀ s : unitInterval, ∃ k₂ : ℤ, v s - Real.sqrt 2 * t s = (k₂ : ℝ) := fun s ↦ by
    have h2 : (v s : AddCircle (1 : ℝ)) = ((Real.sqrt 2 * t s : ℝ) : AddCircle (1 : ℝ)) := by
      rw [hv_eq s, hmt s]; simp [orbitPt, shiftAmb, transAmb, baseAmb]
    rw [← sub_eq_zero, ← QuotientAddGroup.mk_sub, QuotientAddGroup.eq_zero_iff] at h2
    obtain ⟨k₂, hk₂⟩ := h2
    exact ⟨k₂, by simpa [zsmul_eq_mul] using hk₂.symm⟩
  choose k₁ hk₁ using hint1
  choose k₂ hk₂ using hint2
  let w : unitInterval → ℝ := fun s ↦ v s - Real.sqrt 2 * u s
  have hw_cont : Continuous w := hv_cont.sub (continuous_const.mul hu_cont)
  have hw_eq : ∀ s : unitInterval, w s = (k₂ s : ℝ) - Real.sqrt 2 * (k₁ s : ℝ) := fun s ↦ by
    have h1 := hk₁ s; have h2 := hk₂ s
    dsimp [w]; linear_combination h2 - Real.sqrt 2 * h1
  have hw_const : ∀ s : unitInterval, w s = w 0 := by
    intro s
    by_contra hne
    have hcnt : (range w).Countable := by
      refine (countable_range fun p : ℤ × ℤ ↦ (p.1 : ℝ) - Real.sqrt 2 * (p.2 : ℝ)).mono ?_
      rintro _ ⟨r, rfl⟩
      exact ⟨(k₂ r, k₁ r), (hw_eq r).symm⟩
    have hconn : IsConnected (range w) := isConnected_range hw_cont
    have hIoo_not_cnt : ∀ {a b : ℝ}, a < b → ¬(Icc a b).Countable := fun {a b} hab hc ↦ by
      have h1 : (Ioo a b).Countable := hc.mono Ioo_subset_Icc_self
      have hle : Cardinal.mk (Ioo a b) ≤ Cardinal.aleph0 :=
        Cardinal.mk_le_aleph0_iff.2 h1.to_subtype
      rw [Cardinal.mk_Ioo_real hab] at hle
      exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hIoo_not_cnt hlt (hcnt.mono (hconn.isPreconnected.Icc_subset ⟨s, rfl⟩ ⟨0, rfl⟩))
    · exact hIoo_not_cnt hgt (hcnt.mono (hconn.isPreconnected.Icc_subset ⟨0, rfl⟩ ⟨s, rfl⟩))
  have hk₁_const : ∀ s : unitInterval, k₁ s = k₁ 0 := fun s ↦ by
    have hEq := hw_const s
    rw [hw_eq s, hw_eq 0] at hEq
    by_contra hne
    have hdiff : (k₁ s : ℝ) - (k₁ 0 : ℝ) ≠ 0 := sub_ne_zero.2 (Int.cast_injective.ne hne)
    have hrat : Real.sqrt 2 = (((k₂ s - k₂ 0 : ℤ) / (k₁ s - k₁ 0 : ℤ) : ℚ) : ℝ) := by
      push_cast
      rw [eq_div_iff hdiff]
      linarith
    exact irrational_sqrt_two ⟨((k₂ s - k₂ 0 : ℤ) / (k₁ s - k₁ 0 : ℤ) : ℚ), hrat.symm⟩
  have ht_cont : Continuous t := by
    have heq : t = fun s ↦ u s - (k₁ 0 : ℝ) := funext fun s ↦ by
      have h1 := hk₁ s; rw [hk₁_const s] at h1; linarith
    rw [heq]
    exact hu_cont.sub continuous_const
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn ht_cont.continuousOn
  let R : ℕ := Nat.ceil (max M 0)
  have ht_le : ∀ s : unitInterval, t s ≤ (R : ℝ) + 1 := fun s ↦ by
    have h1 : |t s| ≤ M := by simpa using hM s (mem_univ s)
    have h2 : t s ≤ max M 0 := (le_abs_self _).trans (h1.trans (le_max_left M 0))
    have h3 : max M 0 ≤ (R : ℝ) := Nat.le_ceil _
    linarith
  -- Show m is bounded above on the compact unit interval
  let Uopen : ℤ → Set unitInterval := fun k ↦ {s | 0 < (γ s).val.1 k 0}
  have hUo : ∀ k : ℤ, IsOpen (Uopen k) := fun k ↦ by
    have hcont : Continuous fun s : unitInterval ↦ (γ s).val.1 k 0 :=
      (continuous_eval_const (0 : ℝ)).comp
        ((continuous_apply k).comp (continuous_fst.comp (continuous_subtypeVal.comp γ.continuous)))
    exact (isOpen_Ioi (a := (0 : ℝ))).preimage hcont
  have hUcov : (univ : Set unitInterval) ⊆ ⋃ k : ℤ, Uopen k := fun s _ ↦ by
    refine mem_iUnion.2 ⟨m s + 1, ?_⟩
    change 0 < (γ s).val.1 (m s + 1) 0
    rw [hmt s, orbitPt_eval_zero]
    exact F0_pos_of_pos (by omega) (t s)
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover Uopen hUo hUcov
  have hFne : F.Nonempty := by
    obtain ⟨k, hk, _⟩ := mem_iUnion₂.1 (hFcov (mem_univ 0))
    exact ⟨k, hk⟩
  let Mmax : ℤ := F.max' hFne
  have hm_lt : ∀ s : unitInterval, m s < Mmax := fun s ↦ by
    obtain ⟨k, hkF, hks⟩ := mem_iUnion₂.1 (hFcov (mem_univ s))
    have hpos : 0 < F0 (k - m s) (t s) := by
      have : 0 < (γ s).val.1 k 0 := hks
      rwa [hmt s, orbitPt_eval_zero] at this
    have hkm : m s < k := by
      by_contra hle; push Not at hle
      rw [F0_eq_zero_of_le (by omega)] at hpos
      linarith
    exact lt_of_lt_of_le hkm (Finset.le_max' F k hkF)
  -- Since m s < Mmax, m attains a maximum value mmax on unitInterval
  classical
  have hS_ne : (range (fun s : unitInterval ↦ (Mmax - m s).toNat)).Nonempty :=
    ⟨(Mmax - m 0).toNat, 0, rfl⟩
  let dmin : ℕ := Nat.find hS_ne
  obtain ⟨smax, hsmax⟩ := Nat.find_spec hS_ne
  let mmax : ℤ := m smax
  have hm_le_mmax : ∀ s : unitInterval, m s ≤ mmax := fun s ↦ by
    have hle : dmin ≤ (Mmax - m s).toNat := Nat.find_min' hS_ne ⟨s, rfl⟩
    have h3 : (Mmax - mmax).toNat = dmin := hsmax
    have h1 := hm_lt s
    have h2 := hm_lt smax
    omega
  -- C = {s | m s = mmax} is nonempty and clopen in unitInterval
  let C : Set unitInterval := {s | m s = mmax}
  have hC_ne : C.Nonempty := ⟨smax, rfl⟩
  have hC_eq_zero : C = {s | (γ s).val.1 mmax 0 = 0} := by
    ext s
    simp only [C, mem_ofPred_eq]
    rw [hmt s, orbitPt_eval_zero]
    constructor
    · intro h; rw [h]; exact F0_eq_zero_of_le (by omega) _
    · intro h
      have hle := hm_le_mmax s
      by_contra hne
      linarith [F0_pos_of_pos (k := mmax - m s) (by omega) (t s)]
  have hC_eq_lt : C = {s | (γ s).val.1 mmax 0 < 1 / ((R + 2 : ℕ) : ℝ)} := by
    ext s
    simp only [C, mem_ofPred_eq]
    rw [hmt s, orbitPt_eval_zero]
    constructor
    · intro h; rw [h, F0_eq_zero_of_le (by omega)]; positivity
    · intro h
      have hle := hm_le_mmax s
      by_contra hne
      have hlb := F0_lower_bound (k := mmax - m s) (by omega) R (ht_le s)
      linarith
  have heval_cont : Continuous fun s : unitInterval ↦ (γ s).val.1 mmax 0 :=
    (continuous_eval_const (0 : ℝ)).comp
      ((continuous_apply mmax).comp (continuous_fst.comp (continuous_subtypeVal.comp γ.continuous)))
  have hC_clopen : IsClopen C :=
    ⟨hC_eq_zero ▸ isClosed_eq heval_cont continuous_const,
      hC_eq_lt ▸ isOpen_Iio.preimage heval_cont⟩
  have hC_univ : C = univ := isClopen_iff.1 hC_clopen |>.resolve_left hC_ne.ne_empty
  have h0C : m 0 = mmax := by
    have : (0 : unitInterval) ∈ C := hC_univ ▸ trivial
    exact this
  have h1C : m 1 = mmax := by
    have : (1 : unitInterval) ∈ C := hC_univ ▸ trivial
    exact this
  have hn1 : m 0 = n₁ := level_unique ((hmt 0).symm.trans (congrArg Subtype.val γ.source))
  have hn2 : m 1 = n₂ := level_unique ((hmt 1).symm.trans (congrArg Subtype.val γ.target))
  rw [← hn1, ← hn2, h0C, h1C]

private theorem joined_of_same_level (n : ℤ) (t₁ t₂ : ℝ) :
    Joined (mkSpace n t₁) (mkSpace n t₂) := by
  let f : unitInterval → Space := fun s ↦ mkSpace n ((1 - s.val) * t₁ + s.val * t₂)
  have hf_cont : Continuous f := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · refine continuous_pi fun k ↦ ?_
      have h1 : Continuous fun q : unitInterval × ℝ ↦
          F0 (k - n) (q.2 + ((1 - q.1.val) * t₁ + q.1.val * t₂)) := by
        have hq1 : Continuous fun q : unitInterval × ℝ ↦ q.1.val :=
          continuous_subtypeVal.comp continuous_fst
        exact (F0 (k - n)).continuous.comp (continuous_snd.add
          (((continuous_const.sub hq1).mul continuous_const).add
            (hq1.mul continuous_const)))
      exact ContinuousMap.continuous_of_continuous_uncurry _ h1
    · have hlin : Continuous fun s : unitInterval ↦ (1 - s.val) * t₁ + s.val * t₂ :=
        ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)
      refine Continuous.prodMk ?_ ?_
      · exact continuous_const.add (QuotientAddGroup.continuous_mk.comp hlin)
      · exact continuous_const.add
          (QuotientAddGroup.continuous_mk.comp (continuous_const.mul hlin))
  exact ⟨⟨⟨f, hf_cont⟩, by simp [f], by simp [f]⟩⟩

private theorem mkSpace_one_mem_closure_level_zero :
    mkSpace 1 0 ∈ closure {p : Space | ∃ t : ℝ, p = mkSpace 0 t} := by
  let seq : ℕ → Space := fun j ↦ mkSpace 0 (tSeq j : ℝ)
  have hmem : ∀ j, seq j ∈ {p : Space | ∃ t : ℝ, p = mkSpace 0 t} := fun j ↦ ⟨(tSeq j : ℝ), rfl⟩
  suffices htend : Tendsto seq atTop (𝓝 (mkSpace 1 0)) from
    mem_closure_of_tendsto htend (Eventually.of_forall hmem)
  rw [tendsto_subtype_rng, nhds_prod_eq, tendsto_prod_iff']
  refine ⟨?_, ?_⟩
  · rw [tendsto_pi_nhds]
    intro k
    rw [ContinuousMap.tendsto_iff_tendstoLocallyUniformly,
      tendstoLocallyUniformly_iff_forall_isCompact]
    intro K hKc
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    obtain ⟨M, hM⟩ := hKc.isBounded.subset_closedBall (0 : ℝ)
    let N0 : ℕ := max (Nat.ceil (max M 0)) (Nat.ceil (1 / ε)) + 2
    filter_upwards [eventually_ge_atTop N0] with j hj x hxK
    have hxM : |x| ≤ M := by
      have := hM hxK
      simpa [Metric.mem_closedBall, Real.dist_eq] using this
    have hxj : |x| ≤ (j : ℝ) := by
      have h1 : M ≤ max M 0 := le_max_left M 0
      have h2 : max M 0 ≤ (Nat.ceil (max M 0) : ℝ) := Nat.le_ceil _
      have h3 : (Nat.ceil (max M 0) : ℝ) ≤ (j : ℝ) := by
        exact_mod_cast (show Nat.ceil (max M 0) ≤ j by omega)
      linarith
    have hx_in : (tSeq j : ℝ) + x ∈ Ioo (Lpt j) (Rpt j) := by
      have h1 := abs_le.1 hxj
      unfold Lpt Rpt; constructor <;> linarith
    have htent1 : tent j ((tSeq j : ℝ) + x) = 1 :=
      tent_eq_one_of_mem_inner (by linarith [(abs_le.1 hxj).1]) (by linarith [(abs_le.1 hxj).2])
    change dist (F0 (k - 1) (x + 0)) (F0 (k - 0) (x + (tSeq j : ℝ))) < ε
    rw [add_zero, sub_zero, add_comm x (tSeq j : ℝ)]
    by_cases hk : k ≤ 0
    · rw [F0_eq_zero_of_le (by omega), F0_eq_zero_of_le (by omega), dist_self]
      exact hε
    · by_cases hk1 : k = 1
      · subst hk1
        rw [F0_eq_zero_of_le (by omega)]
        change dist (0 : ℝ) (baseFn ((tSeq j : ℝ) + x)) < ε
        rw [baseFn_eq_on hx_in, htent1]
        simp only [sub_self, zero_add, one_mul, Real.dist_eq, zero_sub, abs_neg]
        rw [abs_of_pos (by positivity)]
        have hlt : 1 / ε < ((j + 2 : ℕ) : ℝ) := by
          have h1 : 1 / ε ≤ (Nat.ceil (1 / ε) : ℝ) := Nat.le_ceil _
          have h2 : (Nat.ceil (1 / ε) : ℝ) < ((j + 2 : ℕ) : ℝ) := by
            exact_mod_cast (by omega : Nat.ceil (1 / ε) < j + 2)
          linarith
        exact (div_lt_iff₀ (by positivity)).2 (by
          have := (div_lt_iff₀ hε).1 hlt; linarith)
      · have hpos1 : 0 < k - 1 := by omega
        have hpos0 : 0 < k := by omega
        have htoNat : (k - 1).toNat = (k - 1 - 1).toNat + 1 := by omega
        change dist (F0 (k - 1) x) (F0 k ((tSeq j : ℝ) + x)) < ε
        simp only [F0, hpos1, hpos0, ↓reduceIte, ContinuousMap.coe_mk, htoNat, posFn]
        rw [stepFn_eq_on _ hx_in, htent1]
        simp only [sub_self, zero_add, one_mul, add_sub_cancel_left, dist_self]
        exact hε
  · rw [nhds_prod_eq, tendsto_prod_iff']
    refine ⟨?_, ?_⟩
    · have heq : (fun j : ℕ ↦ (seq j).val.2.1) = fun _ ↦ (0 : AddCircle (1 : ℝ)) :=
        funext fun j ↦ by
        change (0 : AddCircle (1 : ℝ)) + ((tSeq j : ℝ) : AddCircle (1 : ℝ)) = 0
        rw [zero_add, QuotientAddGroup.eq_zero_iff]
        exact ⟨(tSeq j : ℤ), by simp [zsmul_eq_mul]⟩
      change Tendsto (fun j ↦ (seq j).val.2.1) atTop (𝓝 ((0 : AddCircle (1 : ℝ)) + (0 : ℝ)))
      rw [heq, QuotientAddGroup.mk_zero, add_zero]
      exact tendsto_const_nhds
    · change Tendsto (fun j ↦ (0 : AddCircle (1 : ℝ)) +
          ((Real.sqrt 2 * (tSeq j : ℝ) : ℝ) : AddCircle (1 : ℝ))) atTop
        (𝓝 ((0 : AddCircle (1 : ℝ)) + ((Real.sqrt 2 * 0 : ℝ) : AddCircle (1 : ℝ))))
      simp only [zero_add, mul_zero]
      have heq : (fun j : ℕ ↦ ((Real.sqrt 2 * (tSeq j : ℝ) : ℝ) : AddCircle (1 : ℝ))) =
          fun j ↦ ((Real.sqrt 2 * (tSeq j : ℝ) - (pSeq j : ℝ) : ℝ) : AddCircle (1 : ℝ)) :=
        funext fun j ↦ by
          rw [QuotientAddGroup.mk_sub]
          have hp0 : ((pSeq j : ℝ) : AddCircle (1 : ℝ)) = 0 := by
            rw [QuotientAddGroup.eq_zero_iff]
            exact ⟨pSeq j, by simp [zsmul_eq_mul]⟩
          rw [hp0, sub_zero]
      rw [heq]
      have hzero : Tendsto (fun j : ℕ ↦ Real.sqrt 2 * (tSeq j : ℝ) - (pSeq j : ℝ)) atTop (𝓝 0) := by
        rw [Metric.tendsto_atTop]
        intro ε hε
        obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
        refine ⟨N, fun j hj ↦ ?_⟩
        rw [Real.dist_eq, sub_zero]
        refine lt_trans (dirichlet_approx j) ?_
        have hlt : 1 / ε < ((j + 2 : ℕ) : ℝ) := by
          have : (N : ℝ) < ((j + 2 : ℕ) : ℝ) := by exact_mod_cast (by omega : N < j + 2)
          linarith
        exact (div_lt_iff₀ (by positivity)).2 (by have := (div_lt_iff₀ hε).1 hlt; linarith)
      have hcont_mk : Continuous (fun r : ℝ ↦ (r : AddCircle (1 : ℝ))) :=
        QuotientAddGroup.continuous_mk
      have hres := hcont_mk.continuousAt.tendsto.comp hzero
      rw [QuotientAddGroup.mk_zero] at hres
      exact hres

/-- `Space` is not bihomogeneous: no autohomeomorphism can swap `mkSpace 0 0` and `mkSpace 1 0`. -/
theorem not_bihomogeneous : ¬BihomogeneousSpace Space := by
  intro hbi
  obtain ⟨h, h01, h10⟩ := hbi.out (mkSpace 0 0) (mkSpace 1 0)
  let P0 : Set Space := {p : Space | ∃ t : ℝ, p = mkSpace 0 t}
  let P1 : Set Space := {p : Space | ∃ t : ℝ, p = mkSpace 1 t}
  have hP0_img : h '' P0 ⊆ P1 := by
    rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
    have hj : Joined (mkSpace 0 0) (mkSpace 0 t) := joined_of_same_level 0 0 t
    have hj' : Joined (mkSpace 1 0) (h (mkSpace 0 t)) := by
      rw [← h01]
      exact ⟨(Classical.choice hj).map h.continuous⟩
    obtain ⟨n, u, hnu⟩ := (h (mkSpace 0 t)).property
    have hEq : h (mkSpace 0 t) = mkSpace n u := Subtype.ext hnu
    rw [hEq] at hj'
    have hn : 1 = n := level_eq_of_joined hj'
    exact ⟨u, hn ▸ hEq⟩
  have hcl_mem : mkSpace 0 0 ∈ closure P1 := by
    have h1 : mkSpace 1 0 ∈ closure P0 := mkSpace_one_mem_closure_level_zero
    have h2 : h (mkSpace 1 0) ∈ closure (h '' P0) :=
      image_closure_subset_closure_image h.continuous ⟨mkSpace 1 0, h1, rfl⟩
    rw [h10] at h2
    exact closure_mono hP0_img h2
  have hF1_closed : IsClosed {p : Space | p.val.1 1 0 = 0} :=
    isClosed_eq ((continuous_eval_const (0 : ℝ)).comp
      ((continuous_apply (1 : ℤ)).comp (continuous_fst.comp continuous_subtypeVal)))
      continuous_const
  have hP1_sub : P1 ⊆ {p : Space | p.val.1 1 0 = 0} := by
    rintro _ ⟨t, rfl⟩
    change (orbitPt 1 t).1 1 0 = 0
    rw [orbitPt_eval_zero]
    exact F0_eq_zero_of_le (by omega) t
  have h0_zero : (mkSpace 0 0).val.1 1 0 = 0 := by
    have hmem : mkSpace 0 0 ∈ {p : Space | p.val.1 1 0 = 0} :=
      hF1_closed.closure_eq ▸ closure_mono hP1_sub hcl_mem
    exact hmem
  have h0_pos : 0 < (mkSpace 0 0).val.1 1 0 := by
    change 0 < (orbitPt 0 0).1 1 0
    rw [orbitPt_eval_zero]
    exact F0_pos_of_pos (by omega) 0
  linarith

end IrrationalShiftOrbit

/-- TBE-OP-5043 holds: `IrrationalShiftOrbit.Space` is a metrizable, `T0`, homogeneous space that
is not bihomogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x030HomogeneousAndNotBihomogeneousAndMetrizable :=
  ⟨IrrationalShiftOrbit.Space, inferInstance,
    IrrationalShiftOrbit.not_bihomogeneous,
    IrrationalShiftOrbit.homogeneous,
    IrrationalShiftOrbit.metrizable,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5043
