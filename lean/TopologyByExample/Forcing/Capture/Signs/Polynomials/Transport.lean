/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Spectral
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Weight
import Mathlib.Algebra.BigOperators.Group.Finset.Preimage

/-!
# Moving polynomial coefficients along embeddings

Restricting the inputs to a smaller vocabulary of signs preserves the
weight bound. Enlarging a vocabulary by an embedding uses zero coefficients
for the unused monomials. Both operations have concrete descriptions when
the smaller vocabulary is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

variable {ι κ : Type*} {d : ℕ} {C : ℝ} (p : ι ↪ κ)

/-- Transport the polynomial injectively, extending unused coefficients by zero. -/
def carry (f : Series ι) : Series κ :=
  Function.extend (Finset.map p) f (fun _ ↦ 0)

theorem carry_map (f : Series ι) (a : Finset ι) : carry p f (a.map p) = f a :=
  (Finset.map_injective p).extend_apply f _ a

theorem carry_zero (f : Series ι) {a : Finset κ} (ha : a ∉ Set.range (Finset.map p)) :
    carry p f a = 0 := Function.extend_apply' _ _ a ha

theorem char_map (a : Finset ι) (z : κ → Bool) : char (a.map p) z = char a (z ∘ p) := by
  simp [char]

theorem value_carry (f : Series ι) (z : κ → Bool) :
    value (carry p f) z = value f (z ∘ p) := by
  have hh : Function.support (fun a ↦ carry p f a * char a z) ⊆ Set.range (Finset.map p) :=
    fun a ha ↦ by_contra fun he ↦ ha (by simp [carry_zero p f he])
  rw [value, ← (Finset.map_injective p).tsum_eq hh]
  simp only [carry_map, char_map, value]

theorem Weight.carry {f : Series ι} (h : Weight f d C) : Weight (carry p f) d C := by
  refine ⟨fun a ha ↦ ?_, fun s ↦ ?_⟩
  · by_cases he : a ∈ Set.range (Finset.map p)
    · obtain ⟨b, rfl⟩ := he
      rw [carry_map]
      exact h.degree _ (by simpa using ha)
    exact carry_zero _ _ he
  rw [← Finset.sum_preimage _ s (Finset.map_injective p).injOn _
    (fun a _ he ↦ by rw [carry_zero _ _ he, abs_zero])]
  simp only [carry_map]
  exact h.cost _

theorem Weight.pull {f : Series κ} (h : Weight f d C) :
    Weight (fun a ↦ f (a.map p)) d C := by
  refine ⟨fun a ha ↦ h.degree _ (by simpa using ha), fun s ↦ ?_⟩
  simpa only [Finset.sum_map] using!
    h.cost (s.map (Finset.mapEmbedding p).toEmbedding)

variable [DecidableEq ι] [Fintype ι]

/-- Realization of a coefficient array on a finite subcube. -/
def cut (f : Series κ) (z : ι → Bool) : ℝ :=
  ∑ a : Finset ι, f (a.map p) * char a z

theorem coeff_cut (f : Series κ) (a : Finset ι) :
    coeff (cut p f) a = f (a.map p) := by
  have hh : coeff (cut p f) a =
      ∑ b : Finset ι, f (b.map p) * coeff (char b) a := by
    simp only [coeff, cut, Finset.sum_mul, mul_assoc, Mass.avg_sum, Mass.mul_avg]
  simp [hh, coeff_char]

theorem Weight.cut {f : Series κ} (h : Weight f d C) : Limited (cut p f) d C := by
  refine ⟨fun a ha ↦ by rw [coeff_cut]; exact (h.pull p).degree a ha, ?_⟩
  simp only [coeff_cut]
  exact (h.pull p).cost _

theorem Limited.weight {f : (ι → Bool) → ℝ} (h : Limited f d C) :
    Weight (coeff f) d C :=
  ⟨h.degree, fun s ↦ (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ s)
    (fun _ _ _ ↦ abs_nonneg _)).trans h.cost⟩

theorem value_coeff (f : (ι → Bool) → ℝ) (z : ι → Bool) :
    value (coeff f) z = f z := by rw [value, tsum_fintype, expand]

end Walsh

end TopologyByExample.Forcing.CaptureSmall
