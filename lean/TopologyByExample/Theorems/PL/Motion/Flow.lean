/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Motion.Cumulative
public import TopologyByExample.Theorems.PL.Motion.Compact
public import TopologyByExample.Theorems.PL.Motion.Ramp
public import TopologyByExample.Theorems.OrderRealizationProduct
import Mathlib.Tactic.Linarith

/-!
# A motion up the chains of a finite poset

Every lower set loses mass unless it carries the entire mass or none.
Moving the cumulative weights in this way preserves all open faces and
fixes precisely the vertices at every positive time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologyByExample TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

open scoped unitInterval

variable {P : Type*} [PartialOrder P] [Fintype P]

local notation "R" => McCord.Realization P

/-- Apply an increasing bijection fixing zero and one to all cumulative
masses of a probability distribution supported on a chain. -/
def reparametrize (f : ℝ ≃o ℝ) (h₀ : f 0 = 0) (h₁ : f 1 = 1) (x : R) : R := by
  have hc := chain_increment f.strictMono x.chainMass
  exact ⟨increment f x.weight, hc.nonneg,
    by rw [sum_increment h₀ x.chainMass, x.sum_weight, h₁], hc.comparable⟩

theorem reparametrize_weight (f : ℝ ≃o ℝ) (h₀ : f 0 = 0) (h₁ : f 1 = 1) (x : R) :
    (reparametrize f h₀ h₁ x).weight = increment f x.weight := rfl

theorem reparametrize_inverse {f g : ℝ ≃o ℝ} {h₀ : f 0 = 0} {h₁ : f 1 = 1}
    {h₀' : g 0 = 0} {h₁' : g 1 = 1} (h : LeftInverse g f) (x : R) :
    reparametrize g h₀' h₁' (reparametrize f h₀ h₁ x) = x := by
  apply Subtype.ext
  change increment g (increment f x.weight) = x.weight
  rw [increment_comp h₀ x.chainMass, show g ∘ f = id from funext h, increment_id]

theorem reparametrize_bijective (f : ℝ ≃o ℝ) (h₀ : f 0 = 0) (h₁ : f 1 = 1) :
    Bijective (reparametrize (P := P) f h₀ h₁) := by
  have g₀ := f.symm_apply_eq.mpr h₀.symm
  have g₁ := f.symm_apply_eq.mpr h₁.symm
  exact bijective_iff_has_inverse.mpr ⟨reparametrize f.symm g₀ g₁,
    reparametrize_inverse (f.symm_apply_apply), reparametrize_inverse (f.apply_symm_apply)⟩

/-- The cumulative distribution function at time `t`. -/
def shift (t : I) : ℝ ≃o ℝ :=
  StrictMono.orderIsoOfSurjective (slide 0 1 1 (-t.val / 8))
    (slide_strictMono _ _ _ (abs_lt.mpr ⟨by linarith [t.property.2], by linarith [t.property.1]⟩))
    (slide_surjective _ _ _ _)

theorem shift_apply (t : I) (x : ℝ) : shift t x = slide 0 1 1 (-t.val / 8) x := rfl

theorem shift_zero (t : I) : shift t 0 = 0 := slide_eq _ (.inr (.inl le_rfl))

theorem shift_one (t : I) : shift t 1 = 1 := slide_eq _ (.inr (.inr le_rfl))

theorem shift_start : (shift 0 : ℝ → ℝ) = id := by
  funext x
  simp [shift_apply, slide]

theorem shift_lt {t : I} (ht : 0 < t) {x : ℝ} (hx : 0 < x) (hx' : x < 1) :
    shift t x < x := by
  rw [shift_apply, slide]
  exact add_lt_of_neg_right _ (mul_neg_of_neg_of_pos
    (div_neg_of_neg_of_pos (neg_neg_of_pos (unitInterval.coe_pos.mpr ht)) (by norm_num))
    (ramp_pos.mpr ⟨one_pos, hx, hx'⟩))

theorem shift_le (t : I) (x : ℝ) : shift t x ≤ x :=
  add_le_of_nonpos_right (mul_nonpos_of_nonpos_of_nonneg
    (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr t.property.1) (by norm_num))
    (ramp_nonneg ..))

theorem sub_lt_shift {t : I} (ht : 0 < t) (x : ℝ) :
    x - t.val / 8 < shift t x := by
  have h : ramp 0 1 1 x < 1 := by
    rw [ramp, max_lt_iff, min_lt_iff, min_lt_iff]
    refine ⟨one_pos, Or.inr ?_⟩
    rcases lt_or_ge x 1 with h | h
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  have hk : 0 < t.val / 8 := div_pos (unitInterval.coe_pos.mpr ht) (by norm_num)
  rw [shift_apply, slide, neg_div, neg_mul, ← sub_eq_add_neg]
  exact sub_lt_sub_left (mul_lt_of_lt_one_right hk h) _

attribute [local instance] McCord.compactSpace_realization McCord.Realization.t2Space

/-- Move barycentric mass towards higher members of the supporting chain. -/
def flow (P : Type*) [PartialOrder P] [Fintype P] : Isotopy (McCord.Realization P) := by
  refine Isotopy.ofCompact (fun t ↦ reparametrize (shift t) (shift_zero t) (shift_one t)) ?_ ?_
    (fun _ ↦ reparametrize_bijective ..)
  · refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    have hp : Continuous (fun p : I × McCord.Realization P ↦ prior p.2.weight i) :=
      continuous_finsetSum _ fun j _ ↦ (McCord.Realization.continuous_weight j).comp continuous_snd
    have ht : Continuous (fun p : I × McCord.Realization P ↦ p.1.val) :=
      continuous_subtypeVal.comp continuous_fst
    exact (continuous_slide continuous_const continuous_const continuous_const (ht.neg.div_const _)
      (hp.add ((McCord.Realization.continuous_weight i).comp continuous_snd))).sub
      (continuous_slide continuous_const continuous_const continuous_const (ht.neg.div_const _) hp)
  · intro x
    apply Subtype.ext
    change increment (shift 0) x.weight = x.weight
    rw [shift_start, increment_id]

theorem flow_weight (t : I) (x : R) :
    ((flow P).map t x).weight = increment (shift t) x.weight := rfl

theorem flow_pos (t : I) (x : R) (i : P) :
    0 < ((flow P).map t x).weight i ↔ 0 < x.weight i :=
  increment_pos (shift t).strictMono x.weight i

theorem flow_prior (t : I) (x : R) (i : P) :
    prior ((flow P).map t x).weight i = shift t (prior x.weight i) :=
  prior_increment (shift_zero t) x.chainMass i

theorem flow_through (t : I) (x : R) (i : P) :
    prior ((flow P).map t x).weight i + ((flow P).map t x).weight i =
      shift t (prior x.weight i + x.weight i) := by
  rw [flow_prior, flow_weight, increment, add_sub_cancel]

theorem prior_nonneg (x : R) (i : P) : 0 ≤ prior x.weight i :=
  Finset.sum_nonneg fun _ _ ↦ x.weight_nonneg _

theorem prior_add_le (x : R) (i : P) : prior x.weight i + x.weight i ≤ 1 := by
  classical
  rw [prior, add_comm, ← Finset.sum_insert (by simp : i ∉ lower i), ← x.sum_weight]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
    fun _ _ _ ↦ x.weight_nonneg _

/-- At positive time, every fixed point carries all its mass on a single vertex. -/
theorem flow_fixed {t : I} (ht : 0 < t) {x : R} (hx : (flow P).map t x = x) :
    ∃ i, x.weight i = 1 := by
  obtain ⟨i, hi⟩ := x.exists_pos_weight
  have h := flow_prior t x i
  have h' := flow_through t x i
  rw [hx] at h h'
  have hp := prior_add_le x i
  have hz : prior x.weight i = 0 := by
    refine le_antisymm (not_lt.mp fun hg ↦ ?_) (prior_nonneg x i)
    exact (shift_lt ht hg (by linarith only [hi, hp])).ne h.symm
  rw [hz, zero_add] at h' hp
  exact ⟨i, hp.eq_or_lt.resolve_right fun hl ↦ (shift_lt ht hi hl).ne h'.symm⟩

end TopologyByExample.PL
