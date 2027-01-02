/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Category
public import TopologyByExample.Forcing.MillerModels.NullHitting
import Mathlib.Probability.Distributions.Uniform
import Mathlib.Probability.Independence.InfinitePi

/-!
# Small null uniformity suffices for an uncountable set of distinguished labels

A single-coordinate probability tends to zero along any infinite
column. We need neither Borel–Cantelli nor a Sierpiński set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.QuasiTwins

open Cardinal hiding univ
open CardinalCharacteristics MeasureTheory
open scoped ENNReal

private def uniform (i : ℕ) : Measure (Alphabet i) := .uniformOfFinset Finset.univ

private instance (i : ℕ) : IsProbabilityMeasure (uniform i) := ⟨by
  rw [uniform, Measure.uniformOfFinset_apply]
  simp only [mem_univ, Finset.filter_true]
  exact ENNReal.div_self (by simp) (ENNReal.natCast_ne_top _)⟩

private def product : Measure Label := Measure.infinitePi uniform

private instance : IsProbabilityMeasure product := by unfold product; infer_instance

private theorem prob_box (i : ℕ) (S : Finset (Alphabet i)) :
    product {z | z i ∈ S} = (S.card : ℝ≥0∞) / (number i : ℝ≥0∞) := by
  have hm := Measure.infinitePi_map_eval uniform i
  have he : product {z | z i ∈ S} = uniform i S :=
    (Measure.map_apply (measurable_pi_apply i)
      S.measurableSet).symm.trans (congrArg (fun m : Measure (Alphabet i) ↦ m S) hm)
  rw [he, uniform, Measure.uniformOfFinset_apply]
  simp [Alphabet, number]

private theorem ratio {a n i : ℕ} (ha : a ≤ (i + 2) ^ i)
    (hn : (i + 2) ^ (i + 1) ≤ n) : (a : ℝ≥0∞) / n ≤ (↑(i + 2 : ℕ) : ℝ≥0∞)⁻¹ := by
  let b : ℝ≥0∞ := (↑(i + 2 : ℕ) : ℝ≥0∞)
  have hb : b ≠ 0 := by simp [b]
  have hfin : b ≠ ∞ := ENNReal.natCast_ne_top _
  calc
    _ ≤ (↑((i + 2) ^ i : ℕ) : ℝ≥0∞) / ↑((i + 2) ^ (i + 1) : ℕ) :=
      (ENNReal.div_le_div_right (Nat.cast_le.mpr ha) _).trans
        (ENNReal.div_le_div_left (Nat.cast_le.mpr hn) _)
    _ = b ^ i / (b ^ i * b) := by rw [Nat.cast_pow, Nat.cast_pow, pow_succ]
    _ = b⁻¹ := by
      rw [div_eq_mul_inv, ENNReal.mul_inv (Or.inl (pow_ne_zero _ hb))
        (Or.inl (ENNReal.pow_ne_top hfin)), ← mul_assoc,
        ENNReal.mul_inv_cancel (pow_ne_zero _ hb) (ENNReal.pow_ne_top hfin), one_mul]

private theorem probability {T : Box} (ht : Slim T) (i : ℕ) :
    product {z | z i ∈ T i} ≤ (↑(i + 2 : ℕ) : ℝ≥0∞)⁻¹ := by
  rw [prob_box]
  exact ratio (ht i) (Nat.le_succ _)

private theorem ae_escapes {T : Box} (ht : Slim T) (j : ℕ) :
    ∀ᵐ z ∂product, ¬Column T j z := by
  rw [ae_iff]
  by_contra he
  obtain ⟨n, hn⟩ := ENNReal.exists_inv_nat_lt he
  let i := Nat.pair j n
  have hi : n ≤ i + 2 := (Nat.right_le_pair j n).trans (Nat.le_add_right _ _)
  refine hn.not_ge ((measure_mono ?_).trans ((probability ht i).trans
    (ENNReal.inv_le_inv.mpr (Nat.cast_le.mpr hi))))
  intro z hz
  exact (not_not.mp hz) i (by simp [i])

theorem escape_nonnull (h : nullUniformityNumber = ℵ₁) : ∃ z, Escapes z := by
  obtain ⟨S, hs, he⟩ := SetTheory.exists_card_le_nullUniformityNumber product
  exact escapes_of_set id (S := S) (hs.trans h.le) fun _ ht ↦
    he _ (ae_all_iff.mpr fun j ↦ ae_escapes ht j)

end TopologyByExample.QuasiTwins
