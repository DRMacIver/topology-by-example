/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczSquare.Main
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Avoiding null sets in all finite powers under CH

Each new point avoids all null sections of the tests seen so far over earlier tuples.
An induction on arity using Fubini then shows that every null test is eventually passed
by all tuples of distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set MeasureTheory Filter Cardinal Function

namespace TopologyByExample.SierpinskiDensity

/-- An injective sequence of irrational numbers in the unit interval whose late tuples
avoid each null set. -/
structure System where
  /-- The sequence indexed by countable ordinals. -/
  x : OmegaOne → ℝ
  /-- No point repeats. -/
  inj : Injective x
  /-- Points belong to the unit interval. -/
  bounds : ∀ a, x a ∈ Ioo 0 1
  /-- Rational endpoints miss the sequence. -/
  avoids : ∀ a (r : ℚ), x a ≠ r
  /-- In every arity, the injective tuples on some final segment avoid the given null set. -/
  late : ∀ n (N : Set (Fin n → ℝ)), volume N = 0 → ∃ b : OmegaOne,
    ∀ a : Fin n → OmegaOne, Injective a → (∀ i, b ≤ a i) → x ∘ a ∉ N

private def insertAt {n : ℕ} (i : Fin (n + 1)) (v : Fin n → ℝ) (t : ℝ) : Fin (n + 1) → ℝ :=
  (MeasurableEquiv.piFinSuccAbove (fun _ ↦ ℝ) i).symm (t, v)

private theorem ae_good {n : ℕ} (i : Fin (n + 1)) (N : Set (Fin (n + 1) → ℝ))
    (hN : volume N = 0) : ∀ᵐ v ∂volume, ∀ᵐ t ∂volume, insertAt i v t ∉ N := by
  have h : ∀ᵐ v ∂volume, v ∉ N := ae_iff.mpr (by simpa using hN)
  have e := (volume_preserving_piFinSuccAbove (fun _ ↦ ℝ) i).symm
  exact Measure.ae_ae_of_ae_prod
    ((e.comp Measure.measurePreserving_swap).quasiMeasurePreserving.ae h)

private def Allowed (N : ∀ n : ℕ, OmegaOne → Set (Fin (n + 1) → ℝ))
    (a : OmegaOne) (f : Iio a → ℝ) (t : ℝ) : Prop :=
  t ∈ Ioo 0 1 ∧ (∀ r : ℚ, t ≠ r) ∧ (∀ b, t ≠ f b) ∧
    ∀ n (b : Iic a) (i : Fin (n + 1)) (v : Fin n → Iio a),
      (∀ᵐ u ∂volume, insertAt i (f ∘ v) u ∉ N n b) → insertAt i (f ∘ v) t ∉ N n b

private theorem exists_allowed (N : ∀ n : ℕ, OmegaOne → Set (Fin (n + 1) → ℝ))
    (a : OmegaOne) (f : Iio a → ℝ) : ∃ t, Allowed N a f t := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let : Countable (Iic a) := ((OmegaOne.countable_Iio (Order.succ a)).mono
    (show Iic a ⊆ Iio (Order.succ a) from fun _ h ↦ lt_of_le_of_lt h (Order.lt_succ a))).to_subtype
  have R : ∀ᵐ t ∂volume, ∀ r : ℚ, t ≠ (r : ℝ) := ae_all_iff.mpr fun _ ↦ volume.ae_ne _
  have P : ∀ᵐ t ∂volume, ∀ b, t ≠ f b := ae_all_iff.mpr fun _ ↦ volume.ae_ne _
  have Q : ∀ᵐ t ∂volume, ∀ n (b : Iic a) (i : Fin (n + 1)) (v : Fin n → Iio a),
      (∀ᵐ u ∂volume, insertAt i (f ∘ v) u ∉ N n b) → insertAt i (f ∘ v) t ∉ N n b := by
    refine ae_all_iff.mpr fun n ↦ ae_all_iff.mpr fun b ↦ ae_all_iff.mpr fun i ↦
      ae_all_iff.mpr fun v ↦ ?_
    by_cases h : ∀ᵐ u ∂volume, insertAt i (f ∘ v) u ∉ N n b
    · exact h.mono fun _ hx _ ↦ hx
    · exact Eventually.of_forall fun _ ha ↦ (h ha).elim
  have h : volume (Ioo (0 : ℝ) 1) ≠ 0 := by simp
  exact Measure.exists_mem_of_measure_ne_zero_of_ae h (ae_restrict_of_ae (R.and (P.and Q)))

/-- Under CH one can avoid all Borel null tests in all finite powers eventually. -/
theorem exists_system (hCH : continuum.{0} = aleph 1) : Nonempty System := by
  classical
  choose N _ hall using fun n : ℕ ↦ HurewiczSquare.Tasks.enumerate_null
    (volume : Measure (Fin (n + 1) → ℝ)) hCH
  let step (a : OmegaOne) (f : ∀ b, b < a → ℝ) :=
    (exists_allowed N a (fun b ↦ f b b.property)).choose
  let x : OmegaOne → ℝ := wellFounded_lt.fix step
  have hx (a : OmegaOne) : Allowed N a (fun b ↦ x b) (x a) := by
    have h : x a = step a (fun b _ ↦ x b) := wellFounded_lt.fix_eq _ _
    rw [h]
    exact Classical.choose_spec _
  have inj : Injective x := by
    intro a b h
    rcases lt_trichotomy a b with hab|hab|hab
    · exact ((hx b).2.2.1 ⟨a, hab⟩ h.symm).elim
    · exact hab
    · exact ((hx a).2.2.1 ⟨b, hab⟩ h).elim
  refine ⟨x, inj, fun a ↦ (hx a).1, fun a ↦ (hx a).2.1, ?_⟩
  intro n
  induction n with
  | zero =>
    intro M hM
    refine ⟨Classical.arbitrary _, fun a _ _ hm ↦ ?_⟩
    have h : M = Set.univ := eq_univ_of_forall fun v ↦ (Subsingleton.elim (x ∘ a) v) ▸ hm
    rw [h] at hM
    have h1 : volume (Set.univ : Set (Fin 0 → ℝ)) = 1 := by
      simpa using volume_pi_pi (α := fun _ : Fin 0 ↦ ℝ) (fun _ ↦ Set.univ)
    exact one_ne_zero (h1.symm.trans hM)
  | succ n ih =>
    intro M hM
    obtain ⟨b, hb⟩ := hall n _ (measurableSet_toMeasurable volume M)
      ((measure_toMeasurable M).trans hM)
    have H (i : Fin (n + 1)) :=
      ih _ (ae_iff.mp (ae_good i _ ((measure_toMeasurable M).trans hM)))
    choose c hc using H
    obtain ⟨d, hd, hd'⟩ := ((eventually_ge_atTop b).and
      (eventually_all.mpr fun i ↦ eventually_ge_atTop (c i))).exists
    refine ⟨d, fun a ha ha' hbad ↦ ?_⟩
    obtain ⟨i, _, hi⟩ := Finset.exists_max_image Finset.univ a Finset.univ_nonempty
    have hv (j : Fin n) : a (i.succAbove j) < a i :=
      lt_of_le_of_ne (hi _ (Finset.mem_univ _)) (ha.ne (i.succAbove_ne j))
    let v (j : Fin n) : Iio (a i) := ⟨_, hv j⟩
    have good : ∀ᵐ t ∂volume, insertAt i (x ∘ a ∘ i.succAbove) t ∉ toMeasurable volume M :=
      not_not.mp (hc i (a ∘ i.succAbove) (ha.comp i.succAbove_right_injective)
        (fun j ↦ (hd' i).trans (ha' _)))
    have hold := (hx (a i)).2.2.2 n ⟨b, hd.trans (ha' i)⟩ i v
    dsimp only at hold
    rw [hb] at hold
    apply hold good
    have h : insertAt i (x ∘ a ∘ i.succAbove) (x (a i)) = x ∘ a :=
      (MeasurableEquiv.piFinSuccAbove (fun _ ↦ ℝ) i).symm_apply_apply (x ∘ a)
    exact h.symm ▸ subset_toMeasurable volume M hbad

end TopologyByExample.SierpinskiDensity
