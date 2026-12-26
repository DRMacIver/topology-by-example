/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.MetricSpace.Equicontinuity
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Reparametrising a family of paths

Uniform bounds on the number of pieces of small diameter suffice to make
a path family equicontinuous by individual changes of parameter. At each
scale a piecewise linear change gives equal time to each subdivision
interval. A weighted average with the identity gives a single increasing
homeomorphism controlling all the scales at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function
open scoped unitInterval

namespace TopologyByExample.UniformPaths

variable {X : Type*} [MetricSpace X]

/-- At every positive scale all paths can be subdivided into the same number
of intervals, each mapped to a set of diameter at most that scale. -/
def BoundedSubdivisions (P : Set C(I, X)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 0 < n ∧ ∀ p ∈ P, ∃ t : Fin (n + 1) → I,
    t 0 = 0 ∧ t (Fin.last n) = 1 ∧ StrictMono t ∧ ∀ i : Fin n, ∀ s r : I,
      t i.castSucc ≤ s → s ≤ t i.succ → t i.castSucc ≤ r → r ≤ t i.succ →
      dist (p s) (p r) < ε

private theorem one_scale {ε : ℝ} (hε : 0 < ε) (p : I → X) {n : ℕ} (hn : 0 < n)
    (t : Fin (n + 1) → I) (ht₀ : t 0 = 0) (ht₁ : t (Fin.last n) = 1)
    (ht : StrictMono t) (hd : ∀ i : Fin n, ∀ s r : I, t i.castSucc ≤ s → s ≤ t i.succ →
      t i.castSucc ≤ r → r ≤ t i.succ → dist (p s) (p r) < ε) :
    ∃ v : I → ℝ, Continuous v ∧ Monotone v ∧ v 0 = 0 ∧ v 1 = 1 ∧
      ∀ s r : I, s ≤ r → v r - v s < 1 / n → dist (p s) (p r) < 2 * ε := by
  let a (i : Fin n) := (t i.castSucc : ℝ)
  let b (i : Fin n) := (t i.succ : ℝ)
  have hab (i : Fin n) : 0 < b i - a i := sub_pos.mpr (ht Fin.castSucc_lt_succ)
  let R (i : Fin n) (s : I) := min 1 (max 0 (((s : ℝ) - a i) / (b i - a i)))
  have hR (i : Fin n) : Monotone (R i) := by
    intro s r h
    exact min_le_min le_rfl (max_le_max le_rfl
      (div_le_div_of_nonneg_right (sub_le_sub_right
        (show (s : ℝ) ≤ r from h) _) (hab i).le))
  have h₀ (i : Fin n) (s : I) (h : s ≤ t i.castSucc) : R i s = 0 := by
    have hl := div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (show (s : ℝ) ≤ a i from h))
      (hab i).le
    unfold R
    rw [max_eq_left hl, min_eq_right zero_le_one]
  have h₁ (i : Fin n) (s : I) (h : t i.succ ≤ s) : R i s = 1 := by
    refine min_eq_left ((le_max_right _ _).trans' ?_)
    rw [le_div_iff₀ (hab i), one_mul]
    exact sub_le_sub_right (show b i ≤ (s : ℝ) from h) _
  let v (s : I) := (∑ i : Fin n, R i s) / n
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  refine ⟨v, by unfold v R; fun_prop, fun _ _ h ↦ div_le_div_of_nonneg_right
    (Finset.sum_le_sum fun i _ ↦ hR i h) hn'.le, ?_, ?_, fun s r hsr hsmall ↦ ?_⟩
  · simp only [v, show ∀ i, R i 0 = 0 from fun i ↦ h₀ i 0 (t i.castSucc).property.1,
      Finset.sum_const_zero, zero_div]
  · simp [v, show ∀ i, R i 1 = 1 from fun i ↦ h₁ i 1 (t i.succ).property.2, hn'.ne']
  have no_whole (i : Fin n) (hs : s ≤ t i.castSucc) (hr : t i.succ ≤ r) : False := by
    apply (not_le_of_gt hsmall)
    unfold v
    rw [← sub_div, ← Finset.sum_sub_distrib]
    refine div_le_div_of_nonneg_right ?_ hn'.le
    have hb := Finset.single_le_sum (f := fun j ↦ R j r - R j s)
      (fun j _ ↦ sub_nonneg.mpr (hR j hsr)) (Finset.mem_univ i)
    rwa [h₀ i s hs, h₁ i r hr, sub_zero] at hb
  rcases hsr.eq_or_lt with rfl | hsr
  · rw [dist_self]
    positivity
  obtain ⟨i, hsi, his⟩ : ∃ i : Fin n, t i.castSucc ≤ s ∧ s < t i.succ := by
    by_contra! hu
    have hv (j : Fin (n + 1)) : t j ≤ s := by
      induction j using Fin.induction with
      | zero => rw [ht₀]; exact s.property.1
      | succ j ih => exact hu j ih
    exact hsr.not_ge (r.property.2.trans (show (1 : I) ≤ s from ht₁ ▸ hv (Fin.last n)))
  rcases le_or_gt r (t i.succ) with hr | hr
  · exact (hd i s r hsi his.le (hsi.trans hsr.le) hr).trans (by linarith)
  have hlast : i.succ ≠ Fin.last n := by
    intro he
    rw [he, ht₁] at hr
    exact hr.not_ge r.property.2
  let j := i.succ.castPred hlast
  have hj : j.castSucc = i.succ := Fin.castSucc_castPred _ _
  have hjr : r ≤ t j.succ := le_of_not_ge (no_whole j (hj ▸ his.le))
  have hi := ht.monotone (show i.castSucc < i.succ from Fin.castSucc_lt_succ).le
  refine (dist_triangle (p s) (p (t i.succ)) (p r)).trans_lt ?_
  rw [two_mul]
  exact add_lt_add (hd i _ _ hsi his.le hi le_rfl)
    (hd j _ _ (by rw [hj]) (hr.le.trans hjr) (by rw [hj]; exact hr.le) hjr)

private theorem average (v : ℕ → I → ℝ) (hc : ∀ k, Continuous (v k))
    (hm : ∀ k, Monotone (v k)) (hz : ∀ k, v k 0 = 0) (ho : ∀ k, v k 1 = 1) :
    ∃ w : I ≃o I, ∀ k : ℕ, ∀ s r : I, s ≤ r →
      (1 / 2 : ℝ) ^ k * (v k r - v k s) ≤ 3 * ((w r : ℝ) - (w s : ℝ)) := by
  let u (k : ℕ) (s : I) := (1 / 2 : ℝ) ^ k * v k s
  have hu (k : ℕ) : Monotone (u k) := fun _ _ h ↦
    mul_le_mul_of_nonneg_left (hm k h) (by positivity)
  have hb (k : ℕ) (s : I) : ‖u k s‖ ≤ (1 / 2 : ℝ) ^ k := by
    have h₀ : 0 ≤ u k s := by simpa [u, hz] using hu k (show (0 : I) ≤ s from s.property.1)
    rw [Real.norm_eq_abs, abs_of_nonneg h₀]
    simpa [u, ho] using hu k (show s ≤ (1 : I) from s.property.2)
  have hg : Summable (fun k : ℕ ↦ (1 / 2 : ℝ) ^ k) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hs (s : I) : Summable (fun k ↦ u k s) :=
    hg.of_norm_bounded (fun k ↦ hb k s)
  let f (s : I) := ((s : ℝ) + ∑' k, u k s) / 3
  have hf : Continuous f :=
    (continuous_subtypeVal.add (continuous_tsum
      (fun k ↦ continuous_const.mul (hc k)) hg hb)).div_const _
  have hfm : StrictMono f := by
    intro s r h
    exact div_lt_div_of_pos_right (add_lt_add_of_lt_of_le (show (s : ℝ) < r from h)
      ((hs s).tsum_le_tsum (fun k ↦ hu k h.le) (hs r))) (by norm_num)
  have hf₀ : f 0 = 0 := by simp [f, u, hz]
  have hf₁ : f 1 = 1 := by
    simp only [f, u, ho, mul_one, Set.Icc.coe_one,
      tsum_geometric_of_lt_one (show (0 : ℝ) ≤ 1 / 2 by norm_num) (by norm_num)]
    norm_num
  let g (s : I) : I := ⟨f s, hf₀ ▸ hfm.monotone (show (0 : I) ≤ s from s.property.1),
    hf₁ ▸ hfm.monotone (show s ≤ (1 : I) from s.property.2)⟩
  have hgm : StrictMono g := fun _ _ h ↦ hfm h
  have hgs : Surjective g := by
    intro t
    obtain ⟨s, hs'⟩ := intermediate_value_univ 0 1 hf
      (show (t : ℝ) ∈ Icc (f 0) (f 1) by rw [hf₀, hf₁]; exact t.property)
    exact ⟨s, Subtype.ext hs'⟩
  refine ⟨hgm.orderIsoOfSurjective g hgs, fun k s r h ↦ ?_⟩
  change _ ≤ 3 * (f r - f s)
  have hle := ((hs r).sub (hs s)).le_tsum k (fun j _ ↦ sub_nonneg.mpr (hu j h))
  rw [(hs r).tsum_sub (hs s)] at hle
  rw [mul_sub]
  change u k r - u k s ≤ _
  unfold f
  linarith [show (s : ℝ) ≤ r from h]

/-- Every family admitting uniform bounds on subdivision counts can be made
uniformly equicontinuous by increasing homeomorphisms of the interval. -/
theorem BoundedSubdivisions.reparametrize {P : Set C(I, X)} (h : BoundedSubdivisions P) :
    ∃ w : P → I ≃o I, UniformEquicontinuous (fun p : P ↦ fun s ↦ p.val (w p s)) := by
  let ε (k : ℕ) := 1 / ((k : ℝ) + 1)
  have hε (k : ℕ) : 0 < ε k := by unfold ε; positivity
  choose n hn hp using fun k ↦ h (ε k) (hε k)
  have aux (p : P) (k : ℕ) : ∃ v : I → ℝ, Continuous v ∧ Monotone v ∧
      v 0 = 0 ∧ v 1 = 1 ∧ ∀ s r : I, s ≤ r → v r - v s < 1 / n k →
      dist (p.val s) (p.val r) < 2 * ε k := by
    obtain ⟨t, ht₀, ht₁, ht, hd⟩ := hp k p.val p.property
    exact one_scale (hε k) p.val (hn k) t ht₀ ht₁ ht hd
  choose v hc hm hz ho hd using aux
  choose w hw using fun p : P ↦ average (v p) (hc p) (hm p) (hz p) (ho p)
  refine ⟨fun p ↦ (w p).symm, Metric.uniformEquicontinuous_iff.mpr ?_⟩
  intro η hη
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hη)
  have hη' : 2 * ε k < η := by unfold ε; linarith
  let δ := (1 / 2 : ℝ) ^ k * (1 / n k) / 3
  have hn' := hn k
  have hsmall (s r : I) (hl : s ≤ r) (hsr : dist s r < δ) (p : P) :
      dist (p.val ((w p).symm s)) (p.val ((w p).symm r)) < η := by
    have hle := (w p).symm.monotone hl
    refine (hd p k _ _ hle ?_).trans hη'
    have hh := hw p k _ _ hle
    rw [OrderIso.apply_symm_apply, OrderIso.apply_symm_apply] at hh
    rw [dist_comm, Subtype.dist_eq, Real.dist_eq, abs_of_nonneg
      (sub_nonneg.mpr (show (s : ℝ) ≤ r from hl))] at hsr
    apply lt_of_mul_lt_mul_left _ (show (0 : ℝ) ≤ (1 / 2) ^ k by positivity)
    unfold δ at hsr
    linarith
  refine ⟨δ, by unfold δ; positivity, fun s r hsr p ↦ ?_⟩
  rcases le_total s r with hl | hl
  · exact hsmall s r hl hsr p
  · rw [dist_comm]
    exact hsmall r s hl (by rwa [dist_comm]) p

end TopologyByExample.UniformPaths
