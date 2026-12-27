/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Equations.Normalizer
public import Mathlib.Analysis.Normed.Module.Normalize

/-!
# Relative coordinates of linear equations

Record each pair of coordinates after division by their maximum
absolute value, with a positive cutoff to ensure continuity near
zero. When the cutoff goes to zero the equations become homogeneous.
Any two solutions must have proportional values on each pair of
test vectors. Thus, for a total family of tests, a single normalized
equation suffices whenever the common kernel is proper.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.Banach.EquationField

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Bounded data on ordered pairs of test vectors. -/
abbrev Directions (ι : Type*) := ι → ι → Icc (-1 : ℝ) 1

/-- The equations imposed by the given relative coordinates at a
specified cutoff. -/
def agrees (S : ι → E) (r : ℝ) (a : Directions ι) (L : WeakDual ℝ E) : Prop :=
  ∀ i j, L (S i) = max r (max |L (S i)| |L (S j)|) * (a i j).val

/-- Record a continuous family of relative coordinates at a positive
cutoff. -/
def record (S : ι → E) {r : ℝ} (hr : 0 < r) (L : StrongDual ℝ E) : Directions ι :=
  fun i j ↦ ⟨L (S i) / max r (max |L (S i)| |L (S j)|), by
    have hp : 0 < max r (max |L (S i)| |L (S j)|) := hr.trans_le (le_max_left _ _)
    rw [mem_Icc, ← abs_le, abs_div, abs_of_pos hp, div_le_iff₀ hp, one_mul]
    exact (le_max_left _ _).trans (le_max_right _ _)⟩

variable {S : ι → E} {r : ℝ} {a : Directions ι}

/-- The original equation satisfies its recorded relative coordinates. -/
theorem agrees_record (S : ι → E) (hr : 0 < r) (L : StrongDual ℝ E) :
    agrees S r (record S hr L) (StrongDual.toWeakDual L) := by
  intro i j
  exact (mul_div_cancel₀ _ (hr.trans_le (le_max_left _ _)).ne').symm

/-- Relative coordinates at positive cutoff depend continuously on
the equation in operator norm. -/
theorem continuous_record (S : ι → E) (hr : 0 < r) :
    Continuous (record S hr : StrongDual ℝ E → Directions ι) := by
  apply continuous_pi
  intro i
  apply continuous_pi
  intro j
  have hi : Continuous (fun L : StrongDual ℝ E ↦ L (S i)) :=
    (ContinuousLinearMap.apply ℝ ℝ (S i)).continuous
  have hj : Continuous (fun L : StrongDual ℝ E ↦ L (S j)) :=
    (ContinuousLinearMap.apply ℝ ℝ (S j)).continuous
  exact (hi.div (continuous_const.max (hi.abs.max hj.abs))
    (fun _ ↦ (hr.trans_le (le_max_left _ _)).ne')).subtype_mk _

/-- Agreement is closed jointly in the cutoff, all relative
coordinates and the equation with its weak-star topology. -/
theorem isClosed_agrees (S : ι → E) {X : Type*} [TopologicalSpace X]
    {u : X → ℝ} {v : X → Directions ι} {f : X → WeakDual ℝ E}
    (hu : Continuous u) (hv : Continuous v) (hf : Continuous f) :
    IsClosed {x | agrees S (u x) (v x) (f x)} := by
  unfold agrees
  simp only [ofPred_forall]
  refine isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ ?_
  have hi := WeakDual.continuous_eval hf (S i)
  have hj := WeakDual.continuous_eval hf (S j)
  exact isClosed_eq hi ((hu.max (hi.abs.max hj.abs)).mul
    (continuous_subtypeVal.comp ((continuous_apply j).comp ((continuous_apply i).comp hv))))

variable {L M : WeakDual ℝ E}

/-- At zero cutoff the constraints are preserved under nonnegative scaling. -/
theorem agrees.smul (h : agrees S 0 a L) {c : ℝ} (hc : 0 ≤ c) :
    agrees S 0 a (c • L) := by
  intro i j
  change c * L (S i) = max 0 (max |c * L (S i)| |c * L (S j)|) * _
  rw [abs_mul, abs_mul, abs_of_nonneg hc, ← mul_max_of_nonneg _ _ hc,
    ← mul_zero c, ← mul_max_of_nonneg _ _ hc, mul_assoc, ← h i j]

/-- Two solutions of one system have zero minors on every pair
of test vectors. -/
theorem agrees.minor (h : agrees S r a L) (h' : agrees S r a M) (i j : ι) :
    L (S i) * M (S j) = L (S j) * M (S i) := by
  have he (P : WeakDual ℝ E) (hp : agrees S r a P) :
      P (S j) = max r (max |P (S i)| |P (S j)|) * (a j i).val := by
    rw [max_comm |P (S i)|, ← hp j i]
  calc L (S i) * M (S j)
      = (max r (max |L (S i)| |L (S j)|) * (a i j).val) *
          (max r (max |M (S i)| |M (S j)|) * (a j i).val) :=
        congrArg₂ (· * ·) (h i j) (he M h')
    _ = (max r (max |L (S i)| |L (S j)|) * (a j i).val) *
          (max r (max |M (S i)| |M (S j)|) * (a i j).val) := by ring
    _ = L (S j) * M (S i) := congrArg₂ (· * ·) (he L h).symm (h' i j).symm

/-- If the test vectors detect every nonzero equation, any single
nonzero solution cuts out the common kernel. -/
theorem agrees.vanishes (h : agrees S r a L) (h' : agrees S r a M)
    (hs : ∀ f : WeakDual ℝ E, (∀ i, f (S i) = 0) → f = 0) (hne : L ≠ 0)
    {y : E} (hy : L y = 0) : M y = 0 := by
  obtain ⟨i, hi⟩ := not_forall.mp (mt (hs L) hne)
  have he : L (S i) • M - M (S i) • L = 0 := by
    apply hs
    intro j
    change L (S i) * M (S j) - M (S i) * L (S j) = 0
    rw [h.minor h' i j, mul_comm, sub_self]
  have hv := congrArg (fun f : WeakDual ℝ E ↦ f y) he
  change L (S i) * M y - M (S i) * L y = 0 at hv
  rw [hy, mul_zero, sub_zero] at hv
  exact (mul_eq_zero.mp hv).resolve_left hi

/-- A projective system at zero cutoff admits a single normalized
defining equation, unless it has only the zero solution. -/
theorem exists_equation_of_agrees
    (hs : ∀ f : WeakDual ℝ E, (∀ i, f (S i) = 0) → f = 0) (a : Directions ι) :
    ∃ L : StrongDual ℝ E, (L = 0 ∨ ‖L‖ = 1 ∧ agrees S 0 a (StrongDual.toWeakDual L)) ∧
      ∀ y, (∀ M : WeakDual ℝ E, agrees S 0 a M → M y = 0) ↔ L y = 0 := by
  by_cases h : ∃ M : WeakDual ℝ E, agrees S 0 a M ∧ M ≠ 0
  · obtain ⟨M, hM, hn⟩ := h
    let L := NormedSpace.normalize M.toStrongDual
    have hl : ‖L‖ = 1 := NormedSpace.norm_normalize_eq_one_iff.mpr
      (fun he ↦ hn (WeakDual.toStrongDual.injective (he.trans (map_zero _).symm)))
    have ha : agrees S 0 a (StrongDual.toWeakDual L) :=
      hM.smul (inv_nonneg.mpr (norm_nonneg M.toStrongDual))
    have hne : StrongDual.toWeakDual L ≠ 0 := fun he ↦ by
      have hzero : L = 0 := StrongDual.toWeakDual.injective (he.trans (map_zero _).symm)
      simp [hzero] at hl
    exact ⟨L, Or.inr ⟨hl, ha⟩, fun y ↦ ⟨fun hv ↦ hv _ ha,
      fun hv _ hM' ↦ ha.vanishes hM' hs hne hv⟩⟩
  · push Not at h
    exact ⟨0, Or.inl rfl, fun _ ↦ ⟨fun _ ↦ rfl, fun _ M hM ↦ by rw [h M hM]; rfl⟩⟩

end TopologyByExample.Banach.EquationField
