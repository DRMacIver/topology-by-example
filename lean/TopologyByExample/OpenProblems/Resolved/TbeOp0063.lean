/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Theorems.CirclePowerSubspaces
import Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality
import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-!
# Sums and products of free ultrafilters never agree

For free ultrafilters `p`, `q`, `r`, `s` on `ℕ`, the `q`-limit of the translates `p + h` is never
the `s`-limit of the dilates `n r`, so `p + q = r * s` has no solution in `ℕ*`.

The main tool is a phase function. Given any completely multiplicative circle-valued `χ`, there is
`f` whose limit along `p + h` does not depend on `h`, while its limit along `n r` is `χ n` times its
limit along `r`. It is obtained by gluing the functions `x ^ (i t)`, where `n ^ (i t)` approximates
`χ n` (Kronecker's theorem), over very long blocks chosen to avoid bad sets of `p` and `r`.
Consequently at most one dilate lies in the closure of the translates, and the translates lying in
the closure of the dilates have the same limit of every completely multiplicative function. The
characters built from the `2`-adic valuation and the odd part show that only finitely many
translates can do so. On the other hand, a solution of the equation would force infinitely many,
because countable separated families of ultrafilters have disjoint closures.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Function
open TopologyByExample.SetTheory TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0063

/-- The limit of a circle-valued sequence along an ultrafilter. -/
private noncomputable def ulim (u : Ultrafilter ℕ) (f : ℕ → Circle) : Circle :=
  (u.map f).lim

private theorem tendsto_ulim (u : Ultrafilter ℕ) (f : ℕ → Circle) :
    Tendsto f u (𝓝 (ulim u f)) :=
  (u.map f).le_nhds_lim

private theorem ulim_eq {u : Ultrafilter ℕ} {f : ℕ → Circle} {c : Circle}
    (h : Tendsto f u (𝓝 c)) : ulim u f = c :=
  tendsto_nhds_unique (tendsto_ulim u f) h

/-- Complete multiplicativity on the positive integers. -/
private def Mult (χ : ℕ → Circle) : Prop :=
  ∀ m n : ℕ, m ≠ 0 → n ≠ 0 → χ (m * n) = χ m * χ n

private theorem Mult.one {χ : ℕ → Circle} (hχ : Mult χ) : χ 1 = 1 := by
  have h := hχ 1 1 one_ne_zero one_ne_zero
  rw [mul_one] at h
  exact mul_left_cancel (a := χ 1) (by rw [mul_one]; exact h.symm)

private theorem eq_zero_of_sum_log_prime {k : ℕ} {P : Fin k → ℕ} (hP : ∀ i, (P i).Prime)
    (hinj : Injective P) (c : Fin k → ℤ) (h : ∑ i, (c i : ℝ) * Real.log (P i) = 0) : c = 0 := by
  classical
  have hpos : ∀ d : Fin k → ℕ, (∏ i, P i ^ d i) ≠ 0 := fun d ↦
    Finset.prod_ne_zero_iff.mpr fun i _ ↦ pow_ne_zero _ (hP i).ne_zero
  have hlog : ∀ d : Fin k → ℕ,
      Real.log ((∏ i, P i ^ d i : ℕ) : ℝ) = ∑ i, (d i : ℝ) * Real.log (P i) := by
    intro d
    push_cast
    rw [Real.log_prod fun i _ ↦ pow_ne_zero _ (by exact_mod_cast (hP i).ne_zero)]
    simp only [Real.log_pow]
  have hfac : ∀ (d : Fin k → ℕ) (j : Fin k), (∏ i, P i ^ d i).factorization (P j) = d j := by
    intro d j
    rw [Nat.factorization_prod fun i _ ↦ pow_ne_zero _ (hP i).ne_zero, Finset.sum_apply',
      Finset.sum_eq_single j]
    · rw [(hP j).factorization_pow, Finsupp.single_eq_same]
    · intro i _ hij
      rw [(hP i).factorization_pow, Finsupp.single_eq_of_ne fun e ↦ hij (hinj e).symm]
    · exact fun hj ↦ absurd (Finset.mem_univ j) hj
  have heq : (∏ i, P i ^ (c i).toNat) = ∏ i, P i ^ (-c i).toNat := by
    have hl : Real.log ((∏ i, P i ^ (c i).toNat : ℕ) : ℝ) =
        Real.log ((∏ i, P i ^ (-c i).toNat : ℕ) : ℝ) := by
      rw [hlog, hlog, ← sub_eq_zero, ← Finset.sum_sub_distrib, ← h]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      have e : (((c i).toNat : ℕ) : ℝ) - (((-c i).toNat : ℕ) : ℝ) = (c i : ℝ) := by
        exact_mod_cast Int.toNat_sub_toNat_neg (c i)
      rw [← sub_mul, e]
    exact_mod_cast Real.log_injOn_pos
      (Set.mem_Ioi.mpr (by exact_mod_cast Nat.pos_of_ne_zero (hpos _)))
      (Set.mem_Ioi.mpr (by exact_mod_cast Nat.pos_of_ne_zero (hpos _))) hl
  funext j
  have := congrArg (fun m : ℕ ↦ m.factorization (P j)) heq
  simp only [hfac] at this
  simp only [Pi.zero_apply]
  lia

/-- Kronecker approximation of a completely multiplicative function by `n ↦ n ^ (i t)`. -/
private theorem exists_phases {χ : ℕ → Circle} (hχ : Mult χ) :
    ∃ t : ℕ → ℝ, ∀ n : ℕ, n ≠ 0 →
      Tendsto (fun j ↦ Circle.exp (t j * Real.log n)) atTop (𝓝 (χ n)) := by
  classical
  have hinf : (Set.ofPred Nat.Prime).Infinite := Nat.infinite_setOfPred_prime
  have hcount : (range fun x : ℤ × (Σ k : ℕ, Fin k → ℤ) ↦
      (x.1 : ℝ) / ∑ i, (x.2.2 i : ℝ) * Real.log (Nat.nth Nat.Prime i)).Countable :=
    countable_range _
  obtain ⟨α, hα⟩ := (hcount.dense_compl ℝ).nonempty
  have key : ∀ j : ℕ, ∃ m : ℕ, ∀ i < j,
      dist (Circle.exp (2 * Real.pi * α * m * Real.log (Nat.nth Nat.Prime i)))
        (χ (Nat.nth Nat.Prime i)) < 1 / ((j : ℝ) + 1) := by
    intro j
    let z : Fin j → UnitAddCircle := fun i ↦
      ((α * Real.log (Nat.nth Nat.Prime i) : ℝ) : UnitAddCircle)
    have hz : LinearIndependent ℤ z := by
      rw [Fintype.linearIndependent_iff]
      intro c hc i
      have h0 : ((α * ∑ i, (c i : ℝ) * Real.log (Nat.nth Nat.Prime i) : ℝ) : UnitAddCircle) =
          0 := by
        rw [← hc, Finset.mul_sum]
        change (QuotientAddGroup.mk' (AddSubgroup.zmultiples (1 : ℝ))) _ = _
        rw [map_sum]
        refine Finset.sum_congr rfl fun i _ ↦ ?_
        have e : α * ((c i : ℝ) * Real.log (Nat.nth Nat.Prime i)) =
            c i • (α * Real.log (Nat.nth Nat.Prime i)) := by
          rw [zsmul_eq_mul]
          ring
        rw [e, map_zsmul]
        rfl
      obtain ⟨m, hm⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp h0
      rw [zsmul_eq_mul, mul_one] at hm
      by_cases hS : ∑ i, (c i : ℝ) * Real.log (Nat.nth Nat.Prime i) = 0
      · exact congrFun (eq_zero_of_sum_log_prime (P := fun i : Fin j ↦ Nat.nth Nat.Prime i)
          (fun i ↦ Nat.nth_mem_of_infinite hinf _)
          ((Nat.nth_injective hinf).comp Fin.val_injective) c hS) i
      · refine absurd ?_ hα
        refine ⟨(m, ⟨j, c⟩), ?_⟩
        change (m : ℝ) / _ = α
        rw [div_eq_iff hS, hm]
    let U : Set (Fin j → UnitAddCircle) := univ.pi fun i ↦
      AddCircle.toCircle ⁻¹' Metric.ball (χ (Nat.nth Nat.Prime i)) (1 / ((j : ℝ) + 1))
    have hUo : IsOpen U := isOpen_set_pi finite_univ fun i _ ↦
      Metric.isOpen_ball.preimage AddCircle.continuous_toCircle
    have hUn : U.Nonempty := by
      have : ∀ i : Fin j, ∃ y : UnitAddCircle,
          AddCircle.toCircle y = χ (Nat.nth Nat.Prime i) := by
        intro i
        obtain ⟨y, hy⟩ := (AddCircle.homeomorphCircle (one_ne_zero (α := ℝ))).surjective
          (χ (Nat.nth Nat.Prime i))
        exact ⟨y, by rwa [AddCircle.homeomorphCircle_apply] at hy⟩
      choose y hy using this
      refine ⟨y, fun i _ ↦ ?_⟩
      rw [mem_preimage, hy]
      exact Metric.mem_ball_self (by positivity)
    obtain ⟨w, hwU, m, rfl⟩ := (TopologyByExample.PowerSubspace.dense_nsmul hz).inter_open_nonempty
      U hUo hUn |>.imp fun w h ↦ h
    refine ⟨m, fun i hi ↦ ?_⟩
    have h := hwU ⟨i, hi⟩ (mem_univ _)
    have e : AddCircle.toCircle ((m • z) ⟨i, hi⟩) =
        Circle.exp (2 * Real.pi * α * m * Real.log (Nat.nth Nat.Prime i)) := by
      rw [Pi.smul_apply]
      change AddCircle.toCircle (m • ((α * Real.log (Nat.nth Nat.Prime i) : ℝ) : UnitAddCircle))
        = _
      rw [← AddCircle.coe_nsmul, AddCircle.toCircle_apply_mk, nsmul_eq_mul]
      congr 1
      ring
    rw [mem_preimage, e] at h
    exact h
  choose m hm using key
  refine ⟨fun j ↦ 2 * Real.pi * α * m j, fun n ↦ ?_⟩
  induction n using Nat.recOnMul with
  | zero => exact fun h ↦ absurd rfl h
  | one =>
    intro _
    simp [hχ.one]
  | prime p hp =>
    intro _
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_
      tendsto_one_div_add_atTop_nhds_zero_nat
    filter_upwards [eventually_gt_atTop (Nat.count Nat.Prime p)] with j hj
    have h := hm j _ hj
    rw [Nat.nth_count hp] at h
    exact h.le
  | mul a b iha ihb =>
    intro hab
    obtain ⟨ha, hb⟩ := mul_ne_zero_iff.mp hab
    rw [hχ a b ha hb]
    refine ((iha ha).mul (ihb hb)).congr fun j ↦ ?_
    rw [← Circle.exp_add, Nat.cast_mul, Real.log_mul (by exact_mod_cast ha)
      (by exact_mod_cast hb), mul_add]

/-- Very sparse cut points dominating prescribed values. -/
private def cut (T : ℕ → ℕ) : ℕ → ℕ
  | 0 => T 0
  | j + 1 => (j + 1) * (j + 2) * cut T j + T (j + 1)

private theorem le_cut (T : ℕ → ℕ) (j : ℕ) : T j ≤ cut T j := by
  cases j with
  | zero => exact le_rfl
  | succ j => exact Nat.le_add_left _ _

/-- The phase function: its limits along the translates of `p` agree, and its limits along the
dilates of `r` are twisted by `χ`. -/
private theorem exists_phase_function {χ : ℕ → Circle} (hχ : Mult χ) (p r : Ultrafilter ℕ)
    (hp : (p : Filter ℕ) ≤ cofinite) (hr : (r : Filter ℕ) ≤ cofinite) :
    ∃ f : ℕ → Circle, (∀ h : ℕ, ulim p (fun x ↦ f (x + h)) = ulim p f) ∧
      ∀ n : ℕ, n ≠ 0 → ulim r (fun x ↦ f (n * x)) = χ n * ulim r f := by
  classical
  obtain ⟨t, ht⟩ := exists_phases hχ
  let T : ℕ → ℕ := fun j ↦ (j + 1) * (1 + ⌈|t j|⌉₊)
  let a : ℕ → ℕ := cut T
  have hTa : ∀ j, T j ≤ a j := le_cut T
  have haj : ∀ j, j + 1 ≤ a j := fun j ↦
    (Nat.le_mul_of_pos_right _ (by lia)).trans (hTa j)
  have hstep : ∀ j, (j + 1) * (j + 2) * a j < a (j + 1) := by
    intro j
    have h1 : 0 < T (j + 1) := Nat.mul_pos (by lia) (by lia)
    change _ < (j + 1) * (j + 2) * a j + T (j + 1)
    lia
  have hmono : Monotone a := by
    refine monotone_nat_of_le_succ fun j ↦ ?_
    refine le_trans ?_ (hstep j).le
    exact Nat.le_mul_of_pos_left _ (Nat.mul_pos (by lia) (by lia))
  let D : ℕ → Set ℕ := fun j ↦ {x | a j ≤ (j + 1) * x ∧ x ≤ (j + 1) * a j}
  have hdisj : ∀ j k x, j < k → x ∈ D j → x ∈ D k → False := by
    intro j k x hjk hj hk
    have hgrow : ∀ k, j + 1 ≤ k → (k + 1) * ((j + 1) * a j) < a k := by
      intro k hk
      induction k, hk using Nat.le_induction with
      | base =>
        have e : (j + 1 + 1) * ((j + 1) * a j) = (j + 1) * (j + 2) * a j := by ring
        rw [e]
        exact hstep j
      | succ k hk ih =>
        refine lt_of_le_of_lt ?_ (hstep k)
        have e : (k + 1) * (k + 2) * a k = (k + 1 + 1) * ((k + 1) * a k) := by ring
        rw [e]
        refine Nat.mul_le_mul_left _ (le_trans ?_ (Nat.le_mul_of_pos_left (a k) (by lia)))
        exact le_trans (Nat.le_mul_of_pos_left _ (by lia)) ih.le
    have h1 := hgrow k hjk
    have h2 : (k + 1) * x ≤ (k + 1) * ((j + 1) * a j) := Nat.mul_le_mul_left _ hj.2
    exact absurd (hk.1.trans h2) (not_le.mpr h1)
  let B : Fin 3 → Set ℕ := fun c ↦ {x | ∃ j, j % 3 = c.val ∧ x ∈ D j}
  have hB : ∀ c d : Fin 3, c ≠ d → ∀ u : Ultrafilter ℕ, B c ∈ u → B d ∈ u → False := by
    intro c d hcd u hc hd
    obtain ⟨x, ⟨j, hj, hxj⟩, ⟨k, hk, hxk⟩⟩ := u.nonempty_of_mem (inter_mem hc hd)
    rcases lt_trichotomy j k with h | rfl | h
    · exact hdisj j k x h hxj hxk
    · exact hcd (Fin.ext (by lia))
    · exact hdisj k j x h hxk hxj
  obtain ⟨c, hcp, hcr⟩ : ∃ c : Fin 3, B c ∉ p ∧ B c ∉ r := by
    by_contra hcon
    push Not at hcon
    have h : ∀ c : Fin 3, B c ∈ p ∨ B c ∈ r := fun c ↦ by
      by_cases hc : B c ∈ p
      · exact Or.inl hc
      · exact Or.inr (hcon c hc)
    rcases h 0 with h0 | h0 <;> rcases h 1 with h1 | h1 <;> rcases h 2 with h2 | h2
    all_goals first
      | exact hB 0 1 (by decide) _ h0 h1
      | exact hB 0 2 (by decide) _ h0 h2
      | exact hB 1 2 (by decide) _ h1 h2
  let J : ℕ → ℕ := fun x ↦ Nat.findGreatest (fun j ↦ j % 3 = c.val ∧ a j ≤ x) x
  let f : ℕ → Circle := fun x ↦ Circle.exp (t (J x) * Real.log x)
  have hmain : ∀ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite → B c ∉ u → ∀ n h : ℕ, n ≠ 0 →
      ∀ᶠ x in (u : Filter ℕ), x ≠ 0 ∧ J (n * x) = J x ∧ J (x + h) = J x ∧
        (J x + 1) * (1 + ⌈|t (J x)|⌉₊) ≤ x := by
    intro u hu hBu n h hn
    have hG : ∀ᶠ x in (u : Filter ℕ), x ∉ B c := Ultrafilter.compl_mem_iff_notMem.mpr hBu
    have hbig : ∀ N : ℕ, ∀ᶠ x in (u : Filter ℕ), N ≤ x := fun N ↦
      hu (Nat.cofinite_eq_atTop ▸ eventually_ge_atTop N)
    let j₀ := 3 * (n + h) + c.val
    filter_upwards [hG, hbig (a j₀), hbig (h + 1)] with x hxB hx0 hxh
    have hj₀ : j₀ % 3 = c.val := by
      have := c.isLt
      lia
    have hj₀x : j₀ ≤ x := le_trans (Nat.le_succ _) ((haj j₀).trans hx0)
    have hge : j₀ ≤ J x := Nat.le_findGreatest hj₀x ⟨hj₀, hx0⟩
    have hJ : J x % 3 = c.val ∧ a (J x) ≤ x :=
      Nat.findGreatest_spec (P := fun j ↦ j % 3 = c.val ∧ a j ≤ x) hj₀x ⟨hj₀, hx0⟩
    set j := J x with hj
    have hnext : x < a (j + 3) := by
      by_contra hcon
      push Not at hcon
      have h1 : j + 3 ≤ x := le_trans (Nat.le_succ _) ((haj (j + 3)).trans hcon)
      have h2 : j + 3 ≤ J x := Nat.le_findGreatest h1 ⟨by lia, hcon⟩
      lia
    have hlow : (j + 1) * a j < x := by
      by_contra hcon
      exact hxB ⟨j, hJ.1, hJ.2.trans (Nat.le_mul_of_pos_left _ (by lia)), not_lt.mp hcon⟩
    have hhigh : (j + 4) * x < a (j + 3) := by
      by_contra hcon
      exact hxB ⟨j + 3, by lia, not_lt.mp hcon, hnext.le.trans
        (Nat.le_mul_of_pos_left _ (by lia))⟩
    have hsame : ∀ y, x ≤ y → y ≤ (j + 4) * x → J y = j := by
      intro y hxy hy
      have hya : y < a (j + 3) := lt_of_le_of_lt hy hhigh
      have h1 : j ≤ y := le_trans (Nat.le_succ _) ((haj j).trans (hJ.2.trans hxy))
      have h2 : j ≤ J y := Nat.le_findGreatest h1 ⟨hJ.1, hJ.2.trans hxy⟩
      have h3 : J y % 3 = c.val ∧ a (J y) ≤ y :=
        Nat.findGreatest_spec (P := fun i ↦ i % 3 = c.val ∧ a i ≤ y) h1
          ⟨hJ.1, hJ.2.trans hxy⟩
      have h4 : J y < j + 3 := by
        by_contra hcon
        exact absurd ((hmono (not_lt.mp hcon)).trans h3.2) (not_le.mpr hya)
      have := hJ.1
      lia
    refine ⟨by lia, ?_, ?_, ?_⟩
    · exact hsame _ (Nat.le_mul_of_pos_left _ (Nat.pos_of_ne_zero hn))
        (Nat.mul_le_mul_right _ (by lia))
    · refine hsame _ (Nat.le_add_right _ _) ?_
      have h2 : 2 * x ≤ (j + 4) * x := Nat.mul_le_mul_right _ (by lia)
      lia
    · exact le_trans (hTa j) (le_trans (Nat.le_mul_of_pos_left _ (by lia)) hlow.le)
  have hJtop : ∀ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite → B c ∉ u →
      Tendsto J u atTop := by
    intro u hu hBu
    refine tendsto_atTop.mpr fun N ↦ ?_
    have hbig : ∀ N : ℕ, ∀ᶠ x in (u : Filter ℕ), N ≤ x := fun N ↦
      hu (Nat.cofinite_eq_atTop ▸ eventually_ge_atTop N)
    let j₀ := 3 * N + c.val
    filter_upwards [hbig (a j₀)] with x hx
    have hj₀ : j₀ % 3 = c.val := by
      have := c.isLt
      lia
    have hj₀x : j₀ ≤ x := le_trans (Nat.le_succ _) ((haj j₀).trans hx)
    have : j₀ ≤ J x := Nat.le_findGreatest hj₀x ⟨hj₀, hx⟩
    lia
  refine ⟨f, fun h ↦ ?_, fun n hn ↦ ?_⟩
  · have hquot : Tendsto (fun x ↦ f (x + h) * (f x)⁻¹) p (𝓝 1) := by
      have hang : Tendsto (fun x : ℕ ↦ t (J x) * (Real.log ((x + h : ℕ) : ℝ) - Real.log x))
          p (𝓝 0) := by
        refine squeeze_zero_norm' (a := fun x ↦ (h : ℝ) * (1 / ((J x : ℝ) + 1))) ?_ ?_
        · filter_upwards [hmain p hp hcp 1 h one_ne_zero] with x hx
          obtain ⟨hx0, -, -, hxT⟩ := hx
          have hx' : (0 : ℝ) < x := by exact_mod_cast Nat.pos_of_ne_zero hx0
          have hxh : (0 : ℝ) < ((x + h : ℕ) : ℝ) := by
            push_cast
            positivity
          have hlog0 : 0 ≤ Real.log ((x + h : ℕ) : ℝ) - Real.log x := by
            rw [sub_nonneg]
            exact Real.log_le_log hx' (by exact_mod_cast Nat.le_add_right x h)
          have hlog1 : Real.log ((x + h : ℕ) : ℝ) - Real.log x ≤ h / x := by
            rw [← Real.log_div hxh.ne' hx'.ne']
            refine (Real.log_le_sub_one_of_pos (div_pos hxh hx')).trans (le_of_eq ?_)
            push_cast
            field_simp
            ring
          have hbound : ((J x : ℝ) + 1) * |t (J x)| ≤ x := by
            refine le_trans ?_ (show (((J x + 1) * (1 + ⌈|t (J x)|⌉₊) : ℕ) : ℝ) ≤ x by
              exact_mod_cast hxT)
            push_cast
            refine mul_le_mul_of_nonneg_left ?_ (by positivity)
            linarith [Nat.le_ceil |t (J x)|]
          rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg hlog0]
          refine (mul_le_mul_of_nonneg_left hlog1 (abs_nonneg _)).trans ?_
          rw [mul_one_div, mul_div_assoc', div_le_div_iff₀ hx' (by positivity)]
          have := mul_le_mul_of_nonneg_left hbound (Nat.cast_nonneg (α := ℝ) h)
          linarith
        · simpa using (tendsto_one_div_add_atTop_nhds_zero_nat.comp (hJtop p hp hcp)).const_mul
            (h : ℝ)
      have := (Circle.exp.continuous.tendsto 0).comp hang
      rw [Circle.exp_zero] at this
      refine this.congr' ?_
      filter_upwards [hmain p hp hcp 1 h one_ne_zero] with x hx
      change Circle.exp _ = f (x + h) * (f x)⁻¹
      simp only [f, hx.2.2.1]
      rw [mul_sub, Circle.exp_sub, div_eq_mul_inv]
    refine ulim_eq ?_
    have := hquot.mul (tendsto_ulim p f)
    rw [one_mul] at this
    exact this.congr fun x ↦ inv_mul_cancel_right _ _
  · refine ulim_eq ?_
    have hquot : Tendsto (fun x ↦ f (n * x) * (f x)⁻¹) r (𝓝 (χ n)) := by
      refine ((ht n hn).comp (hJtop r hr hcr)).congr' ?_
      filter_upwards [hmain r hr hcr n 0 hn] with x hx
      obtain ⟨hx0, hxn, -, -⟩ := hx
      change Circle.exp (t (J x) * Real.log n) = f (n * x) * (f x)⁻¹
      simp only [f, hxn]
      rw [Nat.cast_mul, Real.log_mul (by exact_mod_cast hn) (by exact_mod_cast hx0), mul_add,
        Circle.exp_add, mul_inv_cancel_right]
    exact (hquot.mul (tendsto_ulim r f)).congr fun x ↦ inv_mul_cancel_right _ _

/-- An equality of limits passes to the closure of a family of ultrafilters. -/
private theorem ulim_eq_of_closure {S : Set (Ultrafilter ℕ)} {w : Ultrafilter ℕ}
    (hw : ∀ A ∈ w, ∃ v ∈ S, A ∈ v) {f g : ℕ → Circle}
    (h : ∀ v ∈ S, ulim v f = ulim v g) : ulim w f = ulim w g := by
  by_contra hne
  set d := dist (ulim w f) (ulim w g) with hd
  have hd0 : 0 < d := dist_pos.mpr hne
  have h1 := (tendsto_ulim w f).eventually (Metric.ball_mem_nhds _ (by linarith : 0 < d / 3))
  have h2 := (tendsto_ulim w g).eventually (Metric.ball_mem_nhds _ (by linarith : 0 < d / 3))
  obtain ⟨v, hv, hA⟩ := hw _ (inter_mem h1 h2)
  have h3 : ulim v f ∈ Metric.closedBall (ulim w f) (d / 3) :=
    Metric.isClosed_closedBall.mem_of_tendsto (tendsto_ulim v f)
      (mem_of_superset hA fun x hx ↦ Metric.ball_subset_closedBall hx.1)
  have h4 : ulim v g ∈ Metric.closedBall (ulim w g) (d / 3) :=
    Metric.isClosed_closedBall.mem_of_tendsto (tendsto_ulim v g)
      (mem_of_superset hA fun x hx ↦ Metric.ball_subset_closedBall hx.2)
  rw [Metric.mem_closedBall] at h3 h4
  rw [h v hv, dist_comm] at h3
  have := dist_triangle (ulim w f) (ulim v g) (ulim w g)
  linarith

/-- The character of the `2`-adic valuation with period `M`. -/
private noncomputable def valChar (M x : ℕ) : Circle :=
  Circle.exp (2 * Real.pi * (multiplicity 2 x : ℝ) / M)

private theorem mult_valChar (M : ℕ) : Mult (valChar M) := by
  intro m n hm hn
  rw [valChar, valChar, valChar, Nat.multiplicity_mul hm hn, ← Circle.exp_add]
  congr 1
  push_cast
  ring

private theorem valChar_injective {e e' : ℕ}
    (h : Circle.exp (2 * Real.pi * (e : ℝ) / (e + e' + 1 : ℕ)) =
      Circle.exp (2 * Real.pi * (e' : ℝ) / (e + e' + 1 : ℕ))) : e = e' := by
  obtain ⟨m, hm⟩ := Circle.exp_eq_exp.mp h
  set M : ℕ := e + e' + 1 with hM
  have hM0 : (M : ℝ) ≠ 0 := by positivity
  have h1 : (e : ℝ) = e' + m * M := by
    have h2 : 2 * Real.pi * (e : ℝ) = 2 * Real.pi * (e' + m * M) := by
      field_simp at hm
      linear_combination (2 * Real.pi) * hm
    exact mul_left_cancel₀ (by positivity) h2
  have h3 : (e : ℤ) = e' + m * M := by exact_mod_cast h1
  have h4 : m = 0 := by
    by_contra h0
    rcases lt_or_gt_of_ne h0 with h5 | h5
    · have : m * (M : ℤ) ≤ (-1) * M := Int.mul_le_mul_of_nonneg_right (by lia) (by lia)
      lia
    · have : 1 * (M : ℤ) ≤ m * M := Int.mul_le_mul_of_nonneg_right (by lia) (by lia)
      lia
  rw [h4] at h3
  lia

/-- The odd part of `x`, as a unit modulo `2 ^ k`. -/
private noncomputable def oddUnit (k x : ℕ) : (ZMod (2 ^ k))ˣ :=
  if h : (ordCompl[2] x).Coprime (2 ^ k) then ZMod.unitOfCoprime _ h else 1

private theorem coe_oddUnit (k : ℕ) {x : ℕ} (hx : x ≠ 0) :
    (oddUnit k x : ZMod (2 ^ k)) = (ordCompl[2] x : ℕ) := by
  have h : (ordCompl[2] x).Coprime (2 ^ k) :=
    ((Nat.coprime_ordCompl Nat.prime_two hx).pow_left k).symm
  unfold oddUnit
  split_ifs
  exact ZMod.coe_unitOfCoprime _ _

private theorem mult_char_oddUnit (k : ℕ) (ψ : AddChar (Additive (ZMod (2 ^ k))ˣ) Circle) :
    Mult fun x ↦ ψ (Additive.ofMul (oddUnit k x)) := by
  intro m n hm hn
  have h : oddUnit k (m * n) = oddUnit k m * oddUnit k n := by
    ext
    rw [Units.val_mul, coe_oddUnit k hm, coe_oddUnit k hn, coe_oddUnit k (mul_ne_zero hm hn),
      Nat.ordCompl_mul, Nat.cast_mul]
  change ψ _ = ψ _ * ψ _
  rw [h, ofMul_mul, AddChar.map_add_eq_mul]

private theorem cast_eq_two_pow_mul (k : ℕ) {x : ℕ} (hx : x ≠ 0) :
    (x : ZMod (2 ^ k)) = 2 ^ multiplicity 2 x * (oddUnit k x : ZMod (2 ^ k)) := by
  rw [coe_oddUnit k hx, ← Nat.factorization_def x Nat.prime_two]
  conv_lhs => rw [← Nat.ordProj_mul_ordCompl_eq_self x 2]
  push_cast
  ring

private theorem eventually_const {α : Type*} [Finite α] (u : Ultrafilter ℕ) (f : ℕ → α) :
    ∃ a, ∀ᶠ x in (u : Filter ℕ), f x = a := by
  obtain ⟨a, ha⟩ := (u.map f).eq_pure_of_finite
  refine ⟨a, ?_⟩
  have h : {a} ∈ u.map f := by
    rw [ha]
    exact mem_singleton a
  exact h

/-- Only finitely many translates of a free ultrafilter can share the limits of all completely
multiplicative functions. -/
private theorem finite_of_same_limits (p : Ultrafilter ℕ) (hp : (p : Filter ℕ) ≤ cofinite)
    (H : Set ℕ) (hsame : ∀ χ : ℕ → Circle, Mult χ → ∀ h ∈ H, ∀ h' ∈ H,
      ulim p (fun x ↦ χ (x + h)) = ulim p (fun x ↦ χ (x + h'))) : H.Finite := by
  classical
  by_contra hHinf
  change H.Infinite at hHinf
  let All : ℕ → Prop := fun h ↦ ∀ k : ℕ, ∀ᶠ x in (p : Filter ℕ), ((x + h : ℕ) : ZMod (2 ^ k)) = 0
  have hsmall : ∀ h h' k : ℕ, h + h' < 2 ^ k →
      ∀ x : ℕ, ((x + h : ℕ) : ZMod (2 ^ k)) = ((x + h' : ℕ) : ZMod (2 ^ k)) → h = h' := by
    intro h h' k hk x hx
    rw [Nat.cast_add, Nat.cast_add, add_left_cancel_iff, ZMod.natCast_eq_natCast_iff] at hx
    exact hx.eq_of_lt_of_lt (by lia) (by lia)
  have hAll : {h | All h}.Subsingleton := by
    intro h hh h' hh'
    have hk : h + h' < 2 ^ (h + h') := Nat.lt_two_pow_self
    obtain ⟨x, hx1, hx2⟩ := ((hh (h + h')).and (hh' (h + h'))).exists
    exact hsmall h h' _ hk x (hx1.trans hx2.symm)
  obtain ⟨h, ⟨hhH, hhA⟩, h', ⟨hh'H, hh'A⟩, hne⟩ :=
    (hHinf.sdiff hAll.finite).nontrivial
  have hne0 : ∀ h : ℕ, ¬ All h → ∀ᶠ x in (p : Filter ℕ), x + h ≠ 0 := by
    intro h _
    have h0 : ∀ᶠ x in (p : Filter ℕ), x ≠ 0 := hp (eventually_cofinite_ne 0)
    filter_upwards [h0] with x hx
    lia
  have hval : ∀ h : ℕ, ¬ All h → ∃ e : ℕ, ∀ᶠ x in (p : Filter ℕ), multiplicity 2 (x + h) = e := by
    intro h hh
    simp only [All, not_forall] at hh
    obtain ⟨k, hk⟩ := hh
    have h1 : ∀ᶠ x in (p : Filter ℕ), ((x + h : ℕ) : ZMod (2 ^ k)) ≠ 0 :=
      Ultrafilter.eventually_not.mpr hk
    have h2 : ∀ᶠ x in (p : Filter ℕ), multiplicity 2 (x + h) < k := by
      filter_upwards [h1] with x hx
      by_contra hcon
      exact hx ((ZMod.natCast_eq_zero_iff _ _).mpr
        ((pow_dvd_pow 2 (not_lt.mp hcon)).trans (pow_multiplicity_dvd _ _)))
    have h3 : ∀ᶠ x in (p : Filter ℕ), ∃ e ∈ Iio k, multiplicity 2 (x + h) = e :=
      h2.mono fun x hx ↦ ⟨_, hx, rfl⟩
    obtain ⟨e, -, he⟩ := (Ultrafilter.eventually_exists_mem_iff (finite_Iio k)).mp h3
    exact ⟨e, he⟩
  obtain ⟨e, he⟩ := hval h hhA
  obtain ⟨e', he'⟩ := hval h' hh'A
  have hee : e = e' := by
    have key : ∀ (h e : ℕ), (∀ᶠ x in (p : Filter ℕ), multiplicity 2 (x + h) = e) → ∀ M : ℕ,
        ulim p (fun x ↦ valChar M (x + h)) = Circle.exp (2 * Real.pi * (e : ℝ) / M) := by
      intro h e he M
      refine ulim_eq (tendsto_const_nhds.congr' ?_)
      filter_upwards [he] with x hx
      rw [valChar, hx]
    have := hsame _ (mult_valChar (e + e' + 1)) h hhH h' hh'H
    rw [key h e he, key h' e' he'] at this
    exact valChar_injective this
  let k := h + h'
  have hk : h + h' < 2 ^ k := Nat.lt_two_pow_self
  obtain ⟨w, hw⟩ := eventually_const p fun x ↦ oddUnit k (x + h)
  obtain ⟨w', hw'⟩ := eventually_const p fun x ↦ oddUnit k (x + h')
  have hww : w = w' := by
    have hch : ∀ ψ : AddChar (Additive (ZMod (2 ^ k))ˣ) Circle,
        ψ (Additive.ofMul w) = ψ (Additive.ofMul w') := by
      intro ψ
      have key : ∀ (h : ℕ) (w : (ZMod (2 ^ k))ˣ),
          (∀ᶠ x in (p : Filter ℕ), oddUnit k (x + h) = w) →
          ulim p (fun x ↦ ψ (Additive.ofMul (oddUnit k (x + h)))) = ψ (Additive.ofMul w) := by
        intro h w hw
        refine ulim_eq (tendsto_const_nhds.congr' ?_)
        filter_upwards [hw] with x hx
        rw [hx]
      have := hsame _ (mult_char_oddUnit k ψ) h hhH h' hh'H
      rwa [key h w hw, key h' w' hw'] at this
    by_contra hww
    have hd : Additive.ofMul w - Additive.ofMul w' ≠ 0 := by
      rw [sub_ne_zero]
      exact fun e ↦ hww (Additive.ofMul.injective e)
    obtain ⟨ψ, hψ⟩ := AddChar.exists_apply_ne_zero.mpr hd
    let φ : AddChar (Additive (ZMod (2 ^ k))ˣ) Circle := AddChar.circleEquivComplex.symm ψ
    have hφ : ∀ a, (φ a : ℂ) = ψ a := by
      intro a
      have e : AddChar.circleEquivComplex φ = ψ := AddEquiv.apply_symm_apply _ _
      rw [← e]
      rfl
    apply hψ
    rw [← hφ, sub_eq_add_neg, AddChar.map_add_eq_mul, hch φ, ← AddChar.map_add_eq_mul,
      add_neg_cancel, AddChar.map_zero_eq_one, Circle.coe_one]
  obtain ⟨x, ⟨⟨⟨⟨hx1, hx2⟩, hx3⟩, hx4⟩, hx5⟩, hx6⟩ :=
    (((((he.and he').and hw).and hw').and (hne0 h hhA)).and (hne0 h' hh'A)).exists
  refine hne (hsmall h h' k hk x ?_)
  rw [cast_eq_two_pow_mul k hx5, cast_eq_two_pow_mul k hx6, hx1, hx2, hx3, hx4, hee, hww]

/-- No sum of free ultrafilters on `ℕ` is a product of free ultrafilters. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.Opit1SetTheoretic.HartVanMillBetaNatPlusEqualsTimes := by
  classical
  rintro ⟨⟨p, hp⟩, ⟨q, hq⟩, ⟨r, hr⟩, ⟨s, hs⟩, hA⟩
  replace hp : (p : Filter ℕ) ≤ cofinite := hp
  replace hq : (q : Filter ℕ) ≤ cofinite := hq
  replace hr : (r : Filter ℕ) ≤ cofinite := hr
  replace hs : (s : Filter ℕ) ≤ cofinite := hs
  let T : ℕ → Ultrafilter ℕ := fun h ↦ p.map (· + h)
  let D : ℕ → Ultrafilter ℕ := fun n ↦ r.map (· * n)
  have hsum : ∀ A : Set ℕ, {h | A ∈ T h} ∈ q ↔ {n | A ∈ D n} ∈ s := hA
  have hlimT : ∀ (h : ℕ) (f : ℕ → Circle), ulim (T h) f = ulim p (fun x ↦ f (x + h)) :=
    fun h f ↦ rfl
  have hlimD : ∀ (n : ℕ) (f : ℕ → Circle), ulim (D n) f = ulim r (fun x ↦ f (n * x)) := by
    intro n f
    change ulim r (fun x ↦ f (x * n)) = _
    simp only [mul_comm]
  -- the dilates lying in the closure of the translates, and conversely
  let InL : ℕ → Prop := fun n ↦ ∀ A ∈ D n, ∃ h, A ∈ T h
  let H : Set ℕ := {h | ∀ A ∈ T h, ∃ n, n ≠ 0 ∧ A ∈ D n}
  have hphase : ∀ χ : ℕ → Circle, Mult χ → ∃ f : ℕ → Circle,
      (∀ h, ulim (T h) f = ulim p f) ∧ ∀ n, n ≠ 0 → ulim (D n) f = χ n * ulim r f := by
    intro χ hχ
    obtain ⟨f, h1, h2⟩ := exists_phase_function hχ p r hp hr
    exact ⟨f, fun h ↦ (hlimT h f).trans (h1 h), fun n hn ↦ (hlimD n f).trans (h2 n hn)⟩
  have hL : ∀ (n : ℕ) (f : ℕ → Circle), InL n → (∀ h, ulim (T h) f = ulim p f) →
      ulim (D n) f = ulim p f := by
    intro n f hn hf
    have h := ulim_eq_of_closure (S := range T) (w := D n)
      (fun A hA' ↦ let ⟨h, hh⟩ := hn A hA'; ⟨T h, mem_range_self h, hh⟩)
      (f := f) (g := fun _ ↦ ulim p f) (by
        rintro v ⟨h, rfl⟩
        rw [hf h]
        exact (ulim_eq tendsto_const_nhds).symm)
    exact h.trans (ulim_eq tendsto_const_nhds)
  -- at most one dilate is in the closure of the translates
  have huniq : ∀ n m, n ≠ 0 → m ≠ 0 → InL n → InL m → n = m := by
    intro n m hn hm hLn hLm
    have hchar : ∀ χ : ℕ → Circle, Mult χ → χ n = χ m := by
      intro χ hχ
      obtain ⟨f, h1, h2⟩ := hphase χ hχ
      have e := (hL n f hLn h1).trans (hL m f hLm h1).symm
      rw [h2 n hn, h2 m hm] at e
      exact mul_right_cancel e
    refine Nat.eq_of_factorization_eq hn hm fun ℓ ↦ ?_
    by_cases hℓ : ℓ.Prime
    · have : Fact ℓ.Prime := ⟨hℓ⟩
      let M := n.factorization ℓ + m.factorization ℓ + 1
      have hmult : Mult fun x ↦ Circle.exp (2 * Real.pi * (multiplicity ℓ x : ℝ) / M) := by
        intro a b ha hb
        change Circle.exp _ = Circle.exp _ * Circle.exp _
        rw [Nat.multiplicity_mul ha hb, ← Circle.exp_add]
        congr 1
        push_cast
        ring
      have h := hchar _ hmult
      rw [← Nat.factorization_def n hℓ, ← Nat.factorization_def m hℓ] at h
      exact valChar_injective h
    · rw [Nat.factorization_eq_zero_of_not_prime _ hℓ, Nat.factorization_eq_zero_of_not_prime _ hℓ]
  -- the equation forces infinitely many translates into the closure of the dilates
  have hHq : H ∈ q := by
    by_contra hHq
    have hHc : Hᶜ ∈ q := Ultrafilter.compl_mem_iff_notMem.mpr hHq
    have hU : ∀ h, ∃ U : Set ℕ, h ∉ H → U ∈ T h ∧ ∀ n, n ≠ 0 → U ∉ D n := by
      intro h
      by_cases hh : h ∈ H
      · exact ⟨∅, fun h' ↦ absurd hh h'⟩
      · simp only [H, mem_ofPred_eq, not_forall, not_exists, not_and] at hh
        obtain ⟨U, hU, hn⟩ := hh
        exact ⟨U, fun _ ↦ ⟨hU, hn⟩⟩
    have hV : ∀ n, ∃ V : Set ℕ, ¬ InL n → V ∈ D n ∧ ∀ h, V ∉ T h := by
      intro n
      by_cases hn : InL n
      · exact ⟨∅, fun h' ↦ absurd hn h'⟩
      · simp only [InL, not_forall, not_exists] at hn
        obtain ⟨V, hV, hh⟩ := hn
        exact ⟨V, fun _ ↦ ⟨hV, hh⟩⟩
    choose U hU using hU
    choose V hV using hV
    let N : Set ℕ := {n | n ≠ 0 ∧ ¬ InL n}
    let E : Set ℕ := {x | ∃ h, h ∉ H ∧ x ∈ U h ∧ ∀ n ≤ h, n ∈ N → x ∉ V n}
    have hET : ∀ h, h ∉ H → E ∈ T h := by
      intro h hh
      have h1 : ∀ᶠ x in (T h : Filter ℕ), ∀ n ∈ Iic h, n ∈ N → x ∉ V n := by
        refine (finite_Iic h).eventually_all.mpr fun n _ ↦ ?_
        by_cases hn : n ∈ N
        · have : (V n)ᶜ ∈ T h := Ultrafilter.compl_mem_iff_notMem.mpr ((hV n hn.2).2 h)
          exact mem_of_superset this fun x hx _ ↦ hx
        · exact Eventually.of_forall fun x h' ↦ absurd h' hn
      filter_upwards [(hU h hh).1, h1] with x hx1 hx2
      exact ⟨h, hh, hx1, fun n hn ↦ hx2 n hn⟩
    have hED : ∀ n ∈ N, E ∉ D n := by
      intro n hn hE
      have h1 : ∀ᶠ x in (D n : Filter ℕ), ∀ h ∈ Iio n, h ∉ H → x ∉ U h := by
        refine (finite_Iio n).eventually_all.mpr fun h _ ↦ ?_
        by_cases hh : h ∈ H
        · exact Eventually.of_forall fun x h' ↦ absurd hh h'
        · have : (U h)ᶜ ∈ D n := Ultrafilter.compl_mem_iff_notMem.mpr ((hU h hh).2 n hn.1)
          exact mem_of_superset this fun x hx _ ↦ hx
      have h2 : ∀ᶠ x in (D n : Filter ℕ), False := by
        filter_upwards [h1, (hV n hn.2).1, hE] with x hx1 hx2 hx3
        obtain ⟨h, hh, hxU, hxV⟩ := hx3
        rcases lt_or_ge h n with hlt | hle
        · exact hx1 h hlt hh hxU
        · exact hxV n hle hn hx2
      exact h2.exists.elim fun _ h ↦ h
    have h1 : {h | E ∈ T h} ∈ q := mem_of_superset hHc fun h hh ↦ hET h hh
    have h2 := (hsum E).mp h1
    have hN : ∀ᶠ n in (s : Filter ℕ), n ∈ N := by
      refine hs (eventually_cofinite.mpr ?_)
      have hsub : {n | n ≠ 0 ∧ InL n}.Subsingleton := fun n hn m hm ↦
        huniq n m hn.1 hm.1 hn.2 hm.2
      refine ((finite_singleton 0).union hsub.finite).subset fun n hn ↦ ?_
      by_cases h0 : n = 0
      · exact Or.inl h0
      · exact Or.inr ⟨h0, not_not.mp fun h ↦ hn ⟨h0, h⟩⟩
    obtain ⟨n, hn1, hn2⟩ := s.nonempty_of_mem (inter_mem hN h2)
    exact hED n hn1 hn2
  have hHinf : H.Infinite := fun hfin ↦ by
    have h1 : Hᶜ ∈ q := hq hfin.compl_mem_cofinite
    exact Ultrafilter.compl_mem_iff_notMem.mp h1 hHq
  -- all translates in the closure of the dilates have the same multiplicative limits
  have hsame : ∀ χ : ℕ → Circle, Mult χ → ∀ h ∈ H, ∀ h' ∈ H,
      ulim p (fun x ↦ χ (x + h)) = ulim p (fun x ↦ χ (x + h')) := by
    intro χ hχ
    obtain ⟨f, h1, h2⟩ := hphase χ hχ
    have hD : ∀ n, n ≠ 0 → ulim (D n) χ = χ n * ulim r χ := by
      intro n hn
      rw [hlimD]
      refine ulim_eq (((tendsto_ulim r χ).const_mul (χ n)).congr' ?_)
      have h0 : ∀ᶠ x in (r : Filter ℕ), x ≠ 0 := hr (eventually_cofinite_ne 0)
      filter_upwards [h0] with x hx
      exact (hχ n x hn hx).symm
    have key : ∀ h ∈ H, ulim (T h) χ * ulim r f = ulim p f * ulim r χ := by
      intro h hh
      have hlim : ∀ (w : Ultrafilter ℕ) (g : ℕ → Circle) (c : Circle),
          ulim w (fun x ↦ g x * c) = ulim w g * c :=
        fun w g c ↦ ulim_eq ((tendsto_ulim w g).mul_const c)
      have e := ulim_eq_of_closure (S := D '' {n | n ≠ 0}) (w := T h)
        (fun A hA' ↦ let ⟨n, hn, hn'⟩ := hh A hA'; ⟨D n, mem_image_of_mem D hn, hn'⟩)
        (f := fun x ↦ χ x * ulim r f) (g := fun x ↦ f x * ulim r χ) (by
          rintro v ⟨n, hn, rfl⟩
          rw [hlim, hlim, hD n hn, h2 n hn, mul_right_comm])
      rw [hlim, hlim, h1] at e
      exact e
    intro h hh h' hh'
    rw [← hlimT, ← hlimT]
    exact mul_right_cancel ((key h hh).trans (key h' hh').symm)
  exact hHinf (finite_of_same_limits p hp H hsame)

end TopologyByExample.OpenProblems.Resolved.TbeOp0063
