/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Density

/-!
# Variation limits and equivalence of codes

Regularity and the increasing approximation of an open set by finite levels
transfer null sets from a sequence of probabilities to its variation limit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory
open scoped ENNReal

variable (U : Set (ℕ → Bool))

open scoped Classical in
private def inside {k : ℕ} (s : Fin k → Bool) : Set (ℕ → Bool) :=
  if cell (List.ofFn s) ⊆ U then cell (List.ofFn s) else ∅

private def inner (k : ℕ) := {x | PiNat.cylinder x k ⊆ U}

private theorem inner_subset (k : ℕ) : inner U k ⊆ U :=
  fun x hx => hx (PiNat.self_mem_cylinder x k)

private theorem inner_mono : Monotone (inner U) :=
  fun _ _ h x hx => (PiNat.cylinder_anti x h).trans hx

private theorem inner_union (hU : IsOpen U) : (⋃ k, inner U k) = U := by
  refine Subset.antisymm (iUnion_subset (inner_subset U)) fun x hx => ?_
  obtain ⟨s, hs, h⟩ := firstInside_exists hU hx
  exact mem_iUnion.mpr ⟨s.length, show PiNat.cylinder x _ ⊆ U by rw [← cell_eq h]; exact hs.1⟩

private theorem inner_level (k : ℕ) :
    inner U k = ⋃ s : Fin k → Bool, inside U s := by
  classical
  ext x
  constructor
  · intro h
    refine mem_iUnion.mpr ⟨fun i => x i.val, ?_⟩
    change x ∈ (if cell (word k x) ⊆ U then cell (word k x) else ∅)
    change PiNat.cylinder x k ⊆ U at h
    rw [cell_word, ite_eq_left h]
    exact PiNat.self_mem_cylinder _ _
  · intro h
    obtain ⟨s, hs⟩ := mem_iUnion.mp h
    unfold inside at hs
    split at hs
    · rename_i hsub
      rw [cell_eq hs, List.length_ofFn] at hsub
      exact hsub
    · exact hs.elim

private theorem inner_le (k : ℕ) (μ ν : CantorProbMeasure) :
    (coded ν).real (inner U k) ≤ (coded μ).real U + tv μ ν := by
  have hd : Pairwise (Disjoint on fun s : Fin k → Bool => inside U s) := by
    intro s t hst
    change Disjoint (inside U s) (inside U t)
    unfold inside
    split_ifs <;> first | exact level_disjoint k hst | simp
  have hm (s : Fin k → Bool) : MeasurableSet (inside U s) := by
    unfold inside
    split
    · exact cell_measurable _
    · exact MeasurableSet.empty
  refine le_trans ?_ (add_le_add (measureReal_mono (inner_subset U k)) (tvk_le k μ ν))
  rw [inner_level, measureReal_iUnion_fintype hd hm, measureReal_iUnion_fintype hd hm,
    tvk, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun s _ => ?_
  unfold inside
  split
  · rw [measureReal_def, measureReal_def, coded_cell, coded_cell,
      ENNReal.toReal_ofReal (μ.property.1 _), ENNReal.toReal_ofReal (ν.property.1 _)]
    linarith [neg_le_abs (μ.val (List.ofFn s) - ν.val (List.ofFn s))]
  · simp

/-- Variation controls discrepancies on open sets. -/
theorem open_le_tv (hU : IsOpen U) (μ ν : CantorProbMeasure) :
    coded ν U ≤ ENNReal.ofReal ((coded μ).real U + tv μ ν) := by
  rw [← congrArg (coded ν) (inner_union U hU), (inner_mono U).measure_iUnion]
  refine iSup_le fun k => ?_
  have h := inner_le U k μ ν
  exact (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top _ _)
    (measureReal_nonneg.trans h)).mpr h

private theorem limit_ac (μ ν : CantorProbMeasure) (f : ℕ → CantorProbMeasure)
    (hf : ∀ n, EquivMeasure μ (f n))
    (hv : Tendsto (fun n => tv (f n) ν) atTop (𝓝 0)) : coded ν ≪ coded μ := by
  intro A hA
  by_contra hn
  let ε := (coded ν).real A
  have hε : 0 < ε := ENNReal.toReal_pos hn (measure_ne_top _ _)
  obtain ⟨n, hn⟩ := (hv.eventually (gt_mem_nhds (half_pos hε))).exists
  have ha : coded (f n) A = 0 := ((equivMeasure_iff μ (f n)).mp (hf n)).2 hA
  obtain ⟨V, hAV, hV, hV'⟩ := A.exists_isOpen_lt_of_lt (μ := coded (f n))
    (ENNReal.ofReal (ε / 2)) (by rw [ha]; positivity)
  have hsmall : (coded (f n)).real V < ε / 2 := ENNReal.toReal_lt_of_lt_ofReal hV'
  have hlt : (coded (f n)).real V + tv (f n) ν < ε := by linarith
  have hbad := (measure_mono hAV).trans_lt
    ((open_le_tv V hV (f n) ν).trans_lt ((ENNReal.ofReal_lt_ofReal_iff hε).mpr hlt))
  exact (lt_irrefl ε) (ENNReal.toReal_lt_of_lt_ofReal hbad)

/-- Limits taken in both directions imply mutual absolute continuity. -/
theorem tv_limit_equiv (μ ν : CantorProbMeasure) (f g : ℕ → CantorProbMeasure)
    (hf : ∀ n, EquivMeasure μ (f n)) (hg : ∀ n, EquivMeasure ν (g n))
    (hfv : Tendsto (fun n => tv (f n) ν) atTop (𝓝 0))
    (hgv : Tendsto (fun n => tv (g n) μ) atTop (𝓝 0)) : EquivMeasure μ ν :=
  (equivMeasure_iff μ ν).mpr ⟨limit_ac ν μ g hg hgv, limit_ac μ ν f hf hfv⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
