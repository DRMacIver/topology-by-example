/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.EMetricSpace.Lipschitz

/-!
# Groups of right-continuous step functions

For a group `F`, the group `Step F` consists of the functions `φ : ℝ → F` equal to `1` outside
`[0, 1)` and locally constant from the right: every `t` has some `ε > 0` with `φ` constant on
`[t, t + ε)`. They form a subgroup of the pointwise product `ℝ → F`. The distance between `φ`
and `ψ` is the Lebesgue (outer) measure of the set of `t ∈ [0, 1)` with `φ t ≠ ψ t`.

This distance is a metric: a disagreement at a point `t ∈ [0, 1)` persists on a nondegenerate
interval `[t, t + ε)`, which has positive measure. Multiplication and inversion are pointwise, so
the disagreement set of a product lies in the union of the disagreement sets of the factors, and
inversion preserves disagreement sets; hence `Step F` is a metrizable topological group. The
evaluations `φ ↦ φ t` are homomorphisms to `F`, two elements at distance `< 1` agree somewhere in
`[0, 1)`, and the pulses `pulse a r` (equal to `a` on `[0, r)` for `0 ≤ r ≤ 1` and `1` elsewhere)
form a continuous path in `r`.

The use of this test group was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. It is not claimed as new: it is a
step-function group of the kind introduced by Hartman and Mycielski.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3572.StepGroup

variable (F : Type) [Group F]

/-- Functions `ℝ → F` equal to `1` off `[0, 1)` and locally constant from the right. -/
def stepSubgroup : Subgroup (ℝ → F) where
  carrier := {φ | (∀ t ∉ Ico (0 : ℝ) 1, φ t = 1) ∧
    ∀ t : ℝ, ∃ ε > (0 : ℝ), ∀ s ∈ Ico t (t + ε), φ s = φ t}
  one_mem' := ⟨fun _ _ => rfl, fun _ => ⟨1, one_pos, fun _ _ => rfl⟩⟩
  mul_mem' := by
    rintro φ ψ ⟨hφ, hφ'⟩ ⟨hψ, hψ'⟩
    refine ⟨fun t ht => by simp [hφ t ht, hψ t ht], fun t => ?_⟩
    obtain ⟨ε, hε, h⟩ := hφ' t
    obtain ⟨δ, hδ, h'⟩ := hψ' t
    refine ⟨min ε δ, lt_min hε hδ, fun s hs => ?_⟩
    have h1 : s ∈ Ico t (t + ε) := ⟨hs.1, hs.2.trans_le (by simp)⟩
    have h2 : s ∈ Ico t (t + δ) := ⟨hs.1, hs.2.trans_le (by simp)⟩
    simp [h s h1, h' s h2]
  inv_mem' := by
    rintro φ ⟨hφ, hφ'⟩
    refine ⟨fun t ht => by simp [hφ t ht], fun t => ?_⟩
    obtain ⟨ε, hε, h⟩ := hφ' t
    exact ⟨ε, hε, fun s hs => by simp [h s hs]⟩

/-- The group of right-continuous step functions `ℝ → F` supported in `[0, 1)`. -/
def Step : Type := ↥(stepSubgroup F)

/-- The pointwise group structure on step functions. -/
instance : Group (Step F) := inferInstanceAs (Group ↥(stepSubgroup F))

/-- An element of `Step F` is a function `ℝ → F`. -/
instance : FunLike (Step F) ℝ F where
  coe φ := Subtype.val (p := (· ∈ stepSubgroup F)) φ
  coe_injective := Subtype.val_injective

variable {F}

/-- The defining properties of an element of `Step F`. -/
theorem Step.prop (φ : Step F) :
    (∀ t ∉ Ico (0 : ℝ) 1, φ t = 1) ∧ ∀ t : ℝ, ∃ ε > (0 : ℝ), ∀ s ∈ Ico t (t + ε), φ s = φ t :=
  Subtype.prop (p := (· ∈ stepSubgroup F)) φ

/-- The identity step function is `1` at every time. -/
@[simp]
theorem one_apply (t : ℝ) : (1 : Step F) t = 1 := rfl

/-- Multiplication of step functions is pointwise. -/
@[simp]
theorem mul_apply (φ ψ : Step F) (t : ℝ) : (φ * ψ) t = φ t * ψ t := rfl

/-- Inversion of step functions is pointwise. -/
@[simp]
theorem inv_apply (φ : Step F) (t : ℝ) : φ⁻¹ t = (φ t)⁻¹ := rfl

/-- Step functions agreeing at every time are equal. -/
@[ext]
theorem ext {φ ψ : Step F} (h : ∀ t, φ t = ψ t) : φ = ψ :=
  DFunLike.ext _ _ h

/-- The disagreement set of two step functions, within `[0, 1)`. -/
def disagree (φ ψ : Step F) : Set ℝ := {t | φ t ≠ ψ t} ∩ Ico 0 1

/-- The disagreement set has measure at most `1`. -/
theorem volume_disagree_le (φ ψ : Step F) : volume (disagree φ ψ) ≤ 1 := by
  calc volume (disagree φ ψ) ≤ volume (Ico (0 : ℝ) 1) := measure_mono inter_subset_right
    _ = 1 := by simp

/-- The disagreement set has finite measure. -/
theorem volume_disagree_ne_top (φ ψ : Step F) : volume (disagree φ ψ) ≠ ⊤ :=
  ne_top_of_le_ne_top ENNReal.one_ne_top (volume_disagree_le φ ψ)

/-- The disagreement set is symmetric. -/
theorem disagree_comm (φ ψ : Step F) : disagree φ ψ = disagree ψ φ := by
  ext t
  simp [disagree, ne_comm]

/-- The disagreement set satisfies the triangle inclusion. -/
theorem disagree_trans (φ ψ χ : Step F) :
    disagree φ χ ⊆ disagree φ ψ ∪ disagree ψ χ := by
  rintro t ⟨h, ht⟩
  by_cases h1 : φ t = ψ t
  · exact Or.inr ⟨fun h2 => h (h1.trans h2), ht⟩
  · exact Or.inl ⟨h1, ht⟩

/-- Products disagree only where one of the factors disagrees. -/
theorem disagree_mul (φ φ' ψ ψ' : Step F) :
    disagree (φ * φ') (ψ * ψ') ⊆ disagree φ ψ ∪ disagree φ' ψ' := by
  rintro t ⟨h, ht⟩
  by_cases h1 : φ t = ψ t
  · refine Or.inr ⟨fun h2 => h ?_, ht⟩
    simp [h1, h2]
  · exact Or.inl ⟨h1, ht⟩

/-- Inversion preserves the disagreement set. -/
theorem disagree_inv (φ ψ : Step F) : disagree φ⁻¹ ψ⁻¹ = disagree φ ψ := by
  ext t
  simp [disagree]

/-- A disagreement set of measure zero is empty. -/
theorem disagree_eq_empty_of_volume {φ ψ : Step F} (h : volume (disagree φ ψ) = 0) :
    φ = ψ := by
  refine ext fun t => ?_
  by_contra hne
  obtain ⟨hφ, hφ'⟩ := φ.prop
  obtain ⟨hψ, hψ'⟩ := ψ.prop
  have ht : t ∈ Ico (0 : ℝ) 1 := by
    by_contra ht
    exact hne ((hφ t ht).trans (hψ t ht).symm)
  obtain ⟨ε, hε, h1⟩ := hφ' t
  obtain ⟨δ, hδ, h2⟩ := hψ' t
  set e := min (t + min ε δ) 1
  have hte : t < e := lt_min (by linarith [lt_min hε hδ]) ht.2
  have hsub : Ico t e ⊆ disagree φ ψ := by
    intro s hs
    have hs1 : s < t + min ε δ := hs.2.trans_le (min_le_left _ _)
    have hs2 : s < 1 := hs.2.trans_le (min_le_right _ _)
    refine ⟨?_, ⟨ht.1.trans hs.1, hs2⟩⟩
    have e1 : φ s = φ t := h1 s ⟨hs.1, hs1.trans_le (by simp)⟩
    have e2 : ψ s = ψ t := h2 s ⟨hs.1, hs1.trans_le (by simp)⟩
    simp only [mem_ofPred_eq, e1, e2]
    exact hne
  have := measure_mono (μ := volume) hsub
  rw [h, Real.volume_Ico, nonpos_iff_eq_zero, ENNReal.ofReal_eq_zero] at this
  linarith

/-- The measure of the disagreement set in `[0, 1)` is a metric. -/
instance : MetricSpace (Step F) where
  dist φ ψ := (volume (disagree φ ψ)).toReal
  dist_self φ := by simp [disagree]
  dist_comm φ ψ := by simp only [disagree_comm]
  dist_triangle φ ψ χ := by
    rw [← ENNReal.toReal_add (volume_disagree_ne_top _ _) (volume_disagree_ne_top _ _)]
    refine ENNReal.toReal_mono
      (ENNReal.add_ne_top.2 ⟨volume_disagree_ne_top _ _, volume_disagree_ne_top _ _⟩) ?_
    exact (measure_mono (disagree_trans φ ψ χ)).trans (measure_union_le _ _)
  eq_of_dist_eq_zero {φ ψ} h := by
    refine disagree_eq_empty_of_volume ?_
    rcases (ENNReal.toReal_eq_zero_iff _).1 h with h | h
    · exact h
    · exact absurd h (volume_disagree_ne_top _ _)

/-- The distance is the measure of the disagreement set. -/
theorem dist_def (φ ψ : Step F) : dist φ ψ = (volume (disagree φ ψ)).toReal := rfl

/-- The distance between products is at most the sum of the distances. -/
theorem dist_mul_le (φ φ' ψ ψ' : Step F) :
    dist (φ * φ') (ψ * ψ') ≤ dist φ ψ + dist φ' ψ' := by
  simp only [dist_def]
  rw [← ENNReal.toReal_add (volume_disagree_ne_top _ _) (volume_disagree_ne_top _ _)]
  refine ENNReal.toReal_mono
    (ENNReal.add_ne_top.2 ⟨volume_disagree_ne_top _ _, volume_disagree_ne_top _ _⟩) ?_
  exact (measure_mono (disagree_mul φ φ' ψ ψ')).trans (measure_union_le _ _)

/-- Inversion is an isometry. -/
theorem dist_inv_inv' (φ ψ : Step F) : dist φ⁻¹ ψ⁻¹ = dist φ ψ := by
  simp only [dist_def, disagree_inv]

/-- Step functions form a topological group. -/
instance : IsTopologicalGroup (Step F) where
  continuous_mul := by
    refine (LipschitzWith.of_dist_le_mul (K := 2) fun p q => ?_).continuous
    rw [Prod.dist_eq]
    refine (dist_mul_le _ _ _ _).trans ?_
    push_cast
    linarith [le_max_left (dist p.1 q.1) (dist p.2 q.2),
      le_max_right (dist p.1 q.1) (dist p.2 q.2)]
  continuous_inv := by
    refine (LipschitzWith.of_dist_le_mul (K := 1) fun p q => ?_).continuous
    simp [dist_inv_inv']

example : T2Space (Step F) := inferInstance

example : IsTopologicalGroup (Step F) := inferInstance

variable (F) in
/-- Evaluation at time `t`, a homomorphism `Step F →* F`. -/
def evalHom (t : ℝ) : Step F →* F where
  toFun φ := φ t
  map_one' := rfl
  map_mul' _ _ := rfl

/-- Evaluation at `t` applied to a step function. -/
@[simp]
theorem evalHom_apply (t : ℝ) (φ : Step F) : evalHom F t φ = φ t := rfl

/-- Two step functions at distance less than `1` agree at some point of `[0, 1)`. -/
theorem exists_eq_of_dist_lt_one {φ ψ : Step F} (h : dist φ ψ < 1) :
    ∃ t ∈ Ico (0 : ℝ) 1, φ t = ψ t := by
  by_contra hne
  push Not at hne
  have : disagree φ ψ = Ico 0 1 := inter_eq_right.2 fun t ht => hne t ht
  rw [dist_def, this, Real.volume_Ico] at h
  norm_num at h

/-- Membership in `[0, c)` is locally constant from the right. -/
theorem exists_Ico_mem_iff (c t : ℝ) :
    ∃ ε > (0 : ℝ), ∀ s ∈ Ico t (t + ε), (s ∈ Ico 0 c ↔ t ∈ Ico 0 c) := by
  rcases lt_or_ge t 0 with h0 | h0
  · refine ⟨-t, by linarith, fun s hs => ?_⟩
    have : s < 0 := by linarith [hs.2]
    simp only [mem_Ico]
    constructor <;> intro h <;> exact absurd h.1 (by linarith)
  rcases lt_or_ge t c with hc | hc
  · refine ⟨c - t, by linarith, fun s hs => ?_⟩
    have : s < c := by linarith [hs.2]
    simp only [mem_Ico]
    exact ⟨fun _ => ⟨h0, hc⟩, fun _ => ⟨h0.trans hs.1, this⟩⟩
  · refine ⟨1, one_pos, fun s hs => ?_⟩
    simp only [mem_Ico]
    constructor <;> intro h <;> exact absurd h.2 (by linarith [hs.1])

variable (F) in
/-- The pulse with value `a` on `[0, r')` and `1` elsewhere, where `r' = max 0 (min r 1)`. -/
def pulse (a : F) (r : ℝ) : Step F :=
  ⟨fun t => if 0 ≤ t ∧ t < max 0 (min r 1) then a else 1, by
    refine ⟨fun t ht => ?_, fun t => ?_⟩
    · simp only [ite_eq_right_iff]
      rintro ⟨h1, h2⟩
      exact absurd ⟨h1, h2.trans_le (max_le zero_le_one (min_le_right _ _))⟩ ht
    · obtain ⟨ε, hε, h⟩ := exists_Ico_mem_iff (max 0 (min r 1)) t
      refine ⟨ε, hε, fun s hs => ?_⟩
      have := h s hs
      simp only [mem_Ico] at this
      simp only [this]⟩

/-- The value of a pulse at time `t`. -/
theorem pulse_apply (a : F) (r t : ℝ) :
    pulse F a r t = if 0 ≤ t ∧ t < max 0 (min r 1) then a else 1 := rfl

/-- Clamping to `[0, 1]` is `1`-Lipschitz. -/
theorem abs_clamp_sub_clamp_le (r r' : ℝ) :
    |max 0 (min r 1) - max 0 (min r' 1)| ≤ |r - r'| := by
  rw [abs_sub_le_iff]
  constructor <;>
  · rw [abs_eq_max_neg]
    simp only [max_def, min_def]
    split_ifs <;> linarith

/-- Two truncations at `c` and `c'` differ only between `c` and `c'`. -/
theorem mem_Ico_of_ite_ne {c c' t : ℝ} {a : F}
    (h : (if 0 ≤ t ∧ t < c then a else 1) ≠ (if 0 ≤ t ∧ t < c' then a else 1)) :
    t ∈ Ico (min c c') (max c c') := by
  simp only [mem_Ico, min_le_iff, lt_max_iff]
  by_cases h0 : 0 ≤ t
  · by_cases h1 : t < c <;> by_cases h2 : t < c'
    · simp [h0, h1, h2] at h
    · exact ⟨Or.inr (not_lt.1 h2), Or.inl h1⟩
    · exact ⟨Or.inl (not_lt.1 h1), Or.inr h2⟩
    · simp [h1, h2] at h
  · simp [h0] at h

/-- Pulses with nearby lengths are close. -/
theorem dist_pulse_le (a : F) (r r' : ℝ) :
    dist (pulse F a r) (pulse F a r') ≤ |r - r'| := by
  have key : ∀ c c' : ℝ,
      disagree (pulse F a r) (pulse F a r') ⊆ Ico (min c c') (max c c') →
      (volume (disagree (pulse F a r) (pulse F a r'))).toReal ≤ |c - c'| := by
    intro c c' hsub
    calc (volume (disagree (pulse F a r) (pulse F a r'))).toReal
        ≤ (volume (Ico (min c c') (max c c'))).toReal := by
          refine ENNReal.toReal_mono ?_ (measure_mono hsub)
          simp [Real.volume_Ico]
      _ = |c - c'| := by
          rw [Real.volume_Ico, ENNReal.toReal_ofReal (sub_nonneg.2 min_le_max),
            max_sub_min_eq_abs']
  rw [dist_def]
  refine (key _ _ fun t ht => ?_).trans
    (abs_clamp_sub_clamp_le r r')
  exact mem_Ico_of_ite_ne ht.1

/-- A pulse depends continuously on its length. -/
theorem continuous_pulse (a : F) : Continuous (pulse F a) := by
  refine (LipschitzWith.of_dist_le_mul (K := 1) fun r r' => ?_).continuous
  simpa [Real.dist_eq] using dist_pulse_le a r r'

end TopologyByExample.OpenProblems.Solutions.TbeOp3572.StepGroup

end
