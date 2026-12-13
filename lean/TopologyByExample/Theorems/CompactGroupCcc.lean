/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Compact topological groups satisfy the countable chain condition

Every compact space admitting a compatible topological group structure has a finite Haar measure
that is strictly positive on every nonempty open set, and therefore satisfies the countable chain
condition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample

/-- Every compact space admitting a compatible topological group structure satisfies the countable
chain condition. -/
theorem compact_admitsGroup_implies_ccc {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [hG : AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hS hdisj
  rcases isEmpty_or_nonempty X with hEmpty | hNonempty
  · have hSe : S = ∅ := eq_empty_iff_forall_notMem.mpr fun s hs =>
      let ⟨x, _⟩ := (hS s hs).2; hEmpty.false x
    rw [hSe]
    exact countable_empty
  · obtain ⟨grp, htop⟩ := hG.out
    let : Group X := grp
    have : IsTopologicalGroup X := htop
    borelize X
    let K₀ : TopologicalSpace.PositiveCompacts X := ⟨⟨univ, isCompact_univ⟩, by simp⟩
    let μ : Measure X := Measure.haarMeasure K₀
    have hprob : IsProbabilityMeasure μ := ⟨Measure.haarMeasure_self (K₀ := K₀)⟩
    have hpos : ∀ s ∈ S, 0 < μ s := fun s hs => (hS s hs).1.measure_pos μ (hS s hs).2
    -- Decompose `S` into layers `S_n = {s ∈ S | (n + 1)⁻¹ ≤ μ s}`, each of which is finite.
    let layer (n : ℕ) : Set (Set X) := {s ∈ S | ((n + 1 : ℕ) : ENNReal)⁻¹ ≤ μ s}
    have hcov : S ⊆ ⋃ n : ℕ, layer n := by
      intro s hs
      have h0 : μ s ≠ 0 := (hpos s hs).ne'
      obtain ⟨n, hn⟩ := ENNReal.exists_inv_nat_lt h0
      exact mem_iUnion.mpr ⟨n, hs, le_of_lt (lt_of_le_of_lt
        (ENNReal.inv_le_inv.mpr (by exact_mod_cast Nat.le_succ n)) hn)⟩
    refine (countable_iUnion fun n => ?_).mono hcov
    refine Set.Finite.countable ?_
    by_contra hinf
    have hinf' : Infinite (layer n) := Set.infinite_coe_iff.mpr hinf
    let f := Infinite.natEmbedding (layer n)
    have hf_inj : Function.Injective f := f.injective
    let F : Finset ℕ := Finset.range (n + 2)
    have hdisjF : (F : Set ℕ).PairwiseDisjoint (fun k => (f k).val) := fun i _ j _ hij =>
      hdisj (f i).property.1 (f j).property.1 (fun h => hij (hf_inj (Subtype.ext h)))
    have hmeasF : ∀ k ∈ F, MeasurableSet (f k).val := fun k _ =>
      (hS (f k).val (f k).property.1).1.measurableSet
    have hsum : ∑ k ∈ F, μ (f k).val ≤ 1 := by
      rw [← measure_biUnion_finset hdisjF hmeasF]
      calc μ (⋃ k ∈ F, (f k).val) ≤ μ univ := measure_mono (subset_univ _)
        _ = 1 := hprob.measure_univ
    have hlow : ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹ ≤ ∑ k ∈ F, μ (f k).val := by
      calc ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹
          = ∑ _k ∈ F, ((n + 1 : ℕ) : ENNReal)⁻¹ := by simp [F]
        _ ≤ ∑ k ∈ F, μ (f k).val := Finset.sum_le_sum fun k _ => (f k).property.2
    have hle : ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹ ≤ 1 := hlow.trans hsum
    have hne0 : ((n + 1 : ℕ) : ENNReal) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero n)
    have hnetop : ((n + 1 : ℕ) : ENNReal) ≠ ⊤ := ENNReal.natCast_ne_top (n + 1)
    have hmul : ((n + 2 : ℕ) : ENNReal) ≤ ((n + 1 : ℕ) : ENNReal) := by
      calc ((n + 2 : ℕ) : ENNReal)
          = ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹ * ((n + 1 : ℕ) : ENNReal) := by
            rw [mul_assoc, ENNReal.inv_mul_cancel hne0 hnetop, mul_one]
        _ ≤ 1 * ((n + 1 : ℕ) : ENNReal) := mul_le_mul_left hle _
        _ = ((n + 1 : ℕ) : ENNReal) := one_mul _
    have hnat : n + 2 ≤ n + 1 := Nat.cast_le.mp hmul
    omega

end TopologyByExample
