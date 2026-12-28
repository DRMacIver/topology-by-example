/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Weight
public import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Tactic.Linarith

/-!
# A product estimate for Hellinger distances

A uniform bound `d` on the changes of the single-coordinate square roots yields a
bound `n d²` on the integral of the squared change of the product. The linear dependence
on the number of coordinates makes the error vanish for shifts of size `O(1/n)`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology MeasureTheory

namespace TopologyByExample.PathAmenability

noncomputable section

variable {Ω : Type} [TopologicalSpace Ω] [MeasurableSpace Ω] [BorelSpace Ω]
  [CompactSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

namespace Weight

variable {J : Type} [Fintype J] (u v : J → Weight μ)

/-- Square root of the product density. -/
def product : Weight (Measure.pi (fun _ : J ↦ μ)) where
  root x := ∏ i, (u i).root (x i)
  cont := continuous_finsetProd _ fun i _ ↦ (u i).cont.comp (continuous_apply i)
  nonneg x := Finset.prod_nonneg fun i _ ↦ (u i).nonneg _
  mass := by
    simp_rw [← Finset.prod_pow]
    rw [integral_fintype_prod_eq_prod (fun i y ↦ (u i).root y ^ 2)]
    simp [Weight.mass]

omit [BorelSpace Ω] in
/-- The affinity of independent product densities is the product of the affinities. -/
theorem product_affinity : (product u).affinity (product v) = ∏ i, (u i).affinity (v i) := by
  simp only [product, affinity, ← Finset.prod_mul_distrib]
  exact integral_fintype_prod_eq_prod (μ := fun _ : J ↦ μ)
    (fun i y ↦ (u i).root y * (v i).root y)

omit [Fintype J] in
private theorem product_gap {d : ℝ} (hd : ∀ i x, |(u i).root x - (v i).root x| ≤ d)
    (s : Finset J) :
    2 * (1 - ∏ i ∈ s, (u i).affinity (v i)) ≤ s.card * d ^ 2 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [Finset.prod_insert hi, Finset.card_insert_of_notMem hi, Nat.cast_succ]
    have h1 := (u i).affinity_gap (v i) (hd i)
    have h2 := mul_le_mul_of_nonneg_left ih ((u i).affinity_nonneg (v i))
    have h3 := mul_le_mul_of_nonneg_right ((u i).affinity_le_one (v i))
      (show 0 ≤ (s.card : ℝ) * d ^ 2 by positivity)
    linarith

variable [SecondCountableTopology Ω]

/-- Tensorization of the squared difference bound. -/
theorem product_bound {d : ℝ} (hd : ∀ i x, |(u i).root x - (v i).root x| ≤ d) :
    (∫ x, ((product u).root x - (product v).root x) ^ 2 ∂Measure.pi (fun _ : J ↦ μ)) ≤
      (Fintype.card J : ℝ) * d ^ 2 := by
  rw [square_diff, product_affinity]
  simpa only [Finset.card_univ] using product_gap u v hd Finset.univ

end Weight

end

end TopologyByExample.PathAmenability
