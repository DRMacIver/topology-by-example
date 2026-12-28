/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Fractions
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Weight
import Mathlib.Tactic.Linarith

/-!
# Finite rational approximations of sign series

Trim the tail in absolute mass and approximate each remaining coefficient
towards zero. The degree and weight bounds survive, as do all upper bounds
on individual absolute coefficients. The approximation test uses only
inequalities on finite sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter Topology Language

variable {κ : Type*} {d : ℕ} {C ε : ℝ} {f g : Series κ}

/-- A coefficientwise decrease with a specified error budget. -/
structure Trims (f g : Series κ) (ε : ℝ) : Prop where
  /-- No absolute coefficient increases. -/
  le : ∀ m, |g m| ≤ |f m|
  /-- A bound on the total change. -/
  error : ∀ s : Finset (Finset κ), ∑ m ∈ s, |f m - g m| ≤ ε

theorem Trims.weight (h : Trims f g ε) (hf : Weight f d C) : Weight g d C := by
  refine ⟨fun m hm ↦ ?_, fun s ↦ (Finset.sum_le_sum fun m _ ↦ h.le m).trans (hf.cost s)⟩
  have he := h.le m
  rwa [hf.degree m hm, abs_zero, abs_nonpos_iff] at he

/-- Trimming changes the value at every sign assignment by at most the budget. -/
theorem Trims.eval (h : Trims f g ε) (hf : Weight f d C) (z : κ → Bool) :
    |value f z - value g z| ≤ ε := by
  have hg := h.weight hf
  rw [← hf.value_sub hg]
  exact (show Weight (fun m ↦ f m - g m) d ε from
    ⟨(hf.sub hg).degree, h.error⟩).bound z

/-- A finite list of monomials with rational coefficients. -/
abbrev RationalCode (κ : Type*) := Finset (Finset κ × Fraction)

/-- Add the entries with a given monomial. -/
def coefficients [DecidableEq κ] (P : RationalCode κ) : Series κ :=
  fun m ↦ ∑ a ∈ P, if a.1 = m then fraction a.2 else 0

private theorem towards_zero (x : ℝ) (he : 0 < ε) :
    ∃ q, |fraction q| ≤ |x| ∧ |x - fraction q| ≤ ε := by
  rcases lt_trichotomy x 0 with hx | rfl | hx
  · obtain ⟨q, hq, hq'⟩ := between.mp (lt_min hx (lt_add_of_pos_right _ he))
    rw [lt_min_iff] at hq'
    exact ⟨q, by rw [abs_of_neg hq'.1, abs_of_neg hx]; linarith,
      by rw [abs_of_neg (sub_neg.mpr hq)]; linarith⟩
  · exact ⟨(0, 0, 0), by simp, by simpa using he.le⟩
  obtain ⟨q, hq, hq'⟩ := between.mp (max_lt hx (sub_lt_self _ he))
  rw [max_lt_iff] at hq
  exact ⟨q, by rw [abs_of_pos hq.1, abs_of_pos hx]; exact hq'.le,
    by rw [abs_of_pos (sub_pos.mpr hq')]; linarith⟩

private theorem trim_support [DecidableEq κ] (T : Finset (Finset κ)) (q : Finset κ → Fraction)
    (m : Finset κ) :
    coefficients (T.image fun a ↦ (a, q a)) m = if m ∈ T then fraction (q m) else 0 := by
  unfold coefficients
  rw [Finset.sum_image]
  · simp
  exact fun _ _ _ _ h ↦ (Prod.mk.inj h).1

/-- A finite rational approximation preserving all coefficient bounds. -/
theorem Weight.exists_trim [DecidableEq κ] (hf : Weight f d C) (he : 0 < ε) :
    ∃ P : RationalCode κ, Trims f (coefficients P) ε := by
  let c := ∑' m, |f m|
  have ht : Tendsto (fun s : Finset (Finset κ) ↦ ∑ m ∈ s, |f m|) atTop (𝓝 c) :=
    hf.summable.hasSum
  obtain ⟨T, hT⟩ := (ht.eventually (lt_mem_nhds (sub_lt_self c (half_pos he)))).exists
  let r := (ε / 2) / (T.card + 1 : ℝ)
  have hr : 0 < r := div_pos (half_pos he) (by positivity)
  choose q hq hq' using fun m ↦ towards_zero (f m) hr
  let g := coefficients (T.image fun m ↦ (m, q m))
  refine ⟨T.image fun m ↦ (m, q m), fun m ↦ ?_, fun s ↦ ?_⟩
  · rw [trim_support]
    split
    · exact hq _
    simp
  have h₁ : ∑ m ∈ s ∩ T, |f m - g m| ≤ ε / 2 := by
    calc
      _ ≤ ∑ _m ∈ s ∩ T, r := Finset.sum_le_sum fun m hm ↦ by
        unfold g
        rw [trim_support, ite_eq_left (Finset.mem_inter.mp hm).2]
        exact hq' m
      _ = ((s ∩ T).card : ℝ) * r := by simp
      _ ≤ (T.card + 1 : ℝ) * r := by
        gcongr
        exact (Nat.cast_le.mpr (Finset.card_le_card Finset.inter_subset_right)).trans
          (le_add_of_nonneg_right zero_le_one)
      _ = ε / 2 := mul_div_cancel₀ _ (by positivity)
  have h₂ : ∑ m ∈ s \ T, |f m - g m| ≤ ε / 2 := by
    have hu : ∑ m ∈ (s \ T) ∪ T, |f m| ≤ c :=
      hf.summable.sum_le_tsum _ fun _ _ ↦ abs_nonneg _
    rw [Finset.sum_union Finset.sdiff_disjoint] at hu
    refine le_trans (Finset.sum_le_sum (g := fun m ↦ |f m|) ?_) (by linarith)
    intro m hm
    have hz : g m = 0 := (trim_support T q m).trans (ite_eq_right (Finset.mem_sdiff.mp hm).2)
    rw [hz, sub_zero]
  change ∑ m ∈ s, |f m - g m| ≤ ε
  rw [← Finset.sum_inter_add_sum_sdiff s T]
  linarith

end TopologyByExample.Forcing.CaptureSmall.Walsh
