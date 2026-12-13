/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0768.Grid
public import TopologyByExample.OpenProblems.Solutions.TbeOp0768.Trial

/-!
# Capacity of the union of two layers

The shell estimate bounds the energy of the interaction between two different
layers. For a single layer we add the diagonal terms using the individual trial
measures. Combining the two estimates gives an admissible measure on the union.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Set Metric MeasureTheory
open scoped ENNReal

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasureSpace E] [BorelSpace E]

variable {n m : ℕ} (c : Coordinates E)

theorem cross_bound (hnm : n < m)
    (t : Trial (center c n)) (u : Trial (center c m)) :
    energy t.mix u.mix ≤ ENNReal.ofReal 1000 := by
  apply Trial.mix_bound
  intro j
  obtain ⟨b, hb, hs, hd⟩ := grid_bound c hnm.le j
  calc
    _ ≤ ∑ i, ENNReal.ofReal (b i) :=
      Finset.sum_le_sum fun i _ => t.energy_le u (hd i fun h => (hnm.ne h).elim)
    _ ≤ _ := by
      rw [← ENNReal.ofReal_sum_of_nonneg (fun i _ => hb i), mul_comm]
      exact ENNReal.ofReal_le_ofReal hs

theorem self_bound (hfinE : baseEnergy E < ∞) (t : Trial (center c n)) :
    energy t.mix t.mix ≤ ENNReal.ofReal (1000 + 1.1 * (cost E) / budget) := by
  apply Trial.mix_bound
  intro j
  obtain ⟨b, hb, hs, hd⟩ := grid_bound c (le_refl n) j
  let d := 1.1 * (cost E) / rad n
  have hd0 : 0 ≤ d := by have := (cost_pos hfinE); have := rad_pos n; unfold d; positivity
  calc
    _ ≤ ∑ i, (ENNReal.ofReal (b i) + if i = j then ENNReal.ofReal d else 0) := by
      refine Finset.sum_le_sum fun i _ => ?_
      split
      · subst i
        exact (t.bound j).trans le_add_self
      · rename_i hij
        rw [add_zero]
        exact t.energy_le t (hd i fun h => by simpa using hij)
    _ ≤ _ := by
      rw [Finset.sum_add_distrib, ← ENNReal.ofReal_sum_of_nonneg (fun i _ => hb i),
        Finset.sum_ite_eq', ite_eq_left (Finset.mem_univ j),
        ← ENNReal.ofReal_add (Finset.sum_nonneg fun i _ => hb i) hd0]
      apply ENNReal.ofReal_le_ofReal
      refine (add_le_add_left hs d).trans_eq ?_
      have := size_pos n
      have := budget_pos
      unfold count d rad
      field_simp

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
private theorem addition (μ ν ρ : Measure E) :
    energy (μ + ν) ρ = energy μ ρ + energy ν ρ := by
  rw [energy, lintegral_add_measure]
  rfl

private theorem pair_bound (hfinE : baseEnergy E < ∞) (hnm : n < m)
    (t : Trial (center c n)) (u : Trial (center c m)) :
    let ρ := ENNReal.ofReal (0.625 * (unitMass E)) • (t.mix + u.mix)
    energy ρ ρ ≤ 1 := by
  let a := 1000 + 1.1 * (cost E) / budget
  have hp := (cost_pos hfinE)
  have ht := (unitMass_pos hfinE)
  have ha : 0 ≤ a := by have := budget_pos; unfold a; positivity
  dsimp
  rw [energy_smul, addition, energy_comm t.mix (t.mix + u.mix),
    energy_comm u.mix (t.mix + u.mix), addition, addition, energy_comm u.mix t.mix]
  have hc := cross_bound c hnm t u
  refine le_trans (mul_le_mul_right (add_le_add (add_le_add (self_bound c hfinE t) hc)
    (add_le_add hc (self_bound c hfinE u))) _) ?_
  change _ * _ * (ENNReal.ofReal a + ENNReal.ofReal 1000 +
    (ENNReal.ofReal 1000 + ENNReal.ofReal a)) ≤ 1
  rw [← ENNReal.ofReal_add ha (by norm_num), ← ENNReal.ofReal_add (by norm_num) ha,
    ← ENNReal.ofReal_add (by positivity) (by positivity), ← ENNReal.ofReal_mul (by positivity),
    ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_one]
  apply ENNReal.ofReal_le_ofReal
  have hs := (unitMass_sq hfinE)
  have hsmall := mul_le_mul_of_nonneg_left (cost_lower hfinE) (sq_nonneg (unitMass E))
  unfold a budget
  unfold budget at hs
  norm_num at hs ⊢
  nlinarith

theorem capacity_lower (hfinE : baseEnergy E < ∞) (hnm : n < m) :
    ENNReal.ofReal (1.25 * (unitMass E)) ≤
      outerCapacity (layer (center c n) ∪ layer (center c m)) := by
  obtain ⟨t⟩ := exists_trial hfinE (center c n)
  obtain ⟨u⟩ := exists_trial hfinE (center c m)
  let K := layer (center c n) ∪ layer (center c m)
  have hk : IsCompact K := (layer_compact _).union (layer_compact _)
  let ρ := ENNReal.ofReal (0.625 * (unitMass E)) • (t.mix + u.mix)
  have hs : ρ Kᶜ = 0 := by
    have h : t.mix Kᶜ = 0 :=
      measure_mono_null (compl_subset_compl.mpr subset_union_left) t.support_mix
    have h' : u.mix Kᶜ = 0 :=
      measure_mono_null (compl_subset_compl.mpr subset_union_right) u.support_mix
    simp [ρ, h, h']
  have he : energy ρ ρ ≤ 1 := pair_bound c hfinE hnm t u
  have hm : ENNReal.ofReal (1.25 * (unitMass E)) = ρ univ := by
    have := (unitMass_pos hfinE)
    simp only [ρ, smul_apply, add_apply, t.mass_mix, u.mass_mix, smul_eq_mul,
      mul_add, mul_one]
    rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
    congr 1
    ring
  refine le_iInf fun U => le_iInf fun _ => le_iInf fun hU =>
    le_iSup_of_le K (le_iSup_of_le hk (le_iSup_of_le hU ?_))
  exact le_iSup_of_le ρ (le_iSup_of_le hs (le_iSup_of_le he hm.le))

end TopologyByExample.OpenProblems.Solutions.TbeOp0768
