/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProjectiveMeasure.ClubTrace
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Continuity
import Mathlib.MeasureTheory.Measure.Real
import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.Tactic.Linarith

/-!
# A regular atomless measure on a sparse product and its superspaces

Measure Borel sets by the Lebesgue measure of their club traces inside
the unit interval. Countable intersections of clubs give continuity at
the empty set. Closed approximations to a trace lift to closed subsets
of the original set. A short closed interval cuts a positive trace down
to a part of strictly smaller positive measure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Resolved.ClubTrace

open QagtPartQ1

private noncomputable abbrev ν : Measure ℝ := volume.restrict (Icc 0 1)

private theorem inner {T : Set ℝ} (ht : MeasurableSet T) {ε : ℝ} (he : 0 < ε) :
    ∃ K ⊆ T, IsClosed K ∧ ν.real T < ν.real K + ε := by
  obtain ⟨K, hk, hc, hu⟩ := ht.exists_isClosed_lt_add (measure_ne_top ν _)
    (ENNReal.ofReal_pos.mpr he).ne'
  have h := (ENNReal.toReal_lt_toReal (measure_ne_top ν _)
    (ENNReal.add_ne_top.mpr ⟨measure_ne_top ν K, ENNReal.ofReal_ne_top⟩)).mpr hu
  rw [ENNReal.toReal_add (measure_ne_top _ _) ENNReal.ofReal_ne_top,
    ENNReal.toReal_ofReal he.le] at h
  exact ⟨K, hk, hc, h⟩

private theorem split_closed {T : Set ℝ} (ht : MeasurableSet T) (hp : 0 < ν.real T) :
    ∃ K ⊆ T, IsClosed K ∧ 0 < ν.real K ∧ ν.real K < ν.real T := by
  obtain ⟨F, hf, hc, hm⟩ := inner ht hp
  have hpos : 0 < ν.real F := by linarith
  let δ := ν.real T / 2
  have hd : 0 < δ := half_pos hp
  let K (q : ℚ) := F ∩ Icc (q : ℝ) ((q : ℝ) + δ)
  have he : ⋃ q, K q = F := by
    refine Subset.antisymm (iUnion_subset fun q ↦ inter_subset_left) fun x hx ↦ ?_
    obtain ⟨q, hq, hxq⟩ := exists_rat_btwn (sub_lt_self x hd)
    exact mem_iUnion.mpr ⟨q, hx, hxq.le, by linarith⟩
  have hne : ν (⋃ q, K q) ≠ 0 := by
    rw [he]
    exact (ENNReal.toReal_pos_iff.mp hpos).1.ne'
  obtain ⟨q, hq⟩ := exists_measure_pos_of_not_measure_iUnion_null hne
  refine ⟨K q, inter_subset_left.trans hf, hc.inter isClosed_Icc,
    ENNReal.toReal_pos hq.ne' (measure_ne_top _ _), ?_⟩
  have hub : ν (K q) ≤ volume (Icc (q : ℝ) ((q : ℝ) + δ)) :=
    (Measure.restrict_le_self (K q)).trans (measure_mono inter_subset_right)
  rw [Real.volume_Icc, add_sub_cancel_left] at hub
  have hle := ENNReal.toReal_mono ENNReal.ofReal_ne_top hub
  rw [ENNReal.toReal_ofReal hd.le] at hle
  exact hle.trans_lt (half_lt_self hp)

variable {r : ℝ → OmegaOne} {X : Type} [TopologicalSpace X] {v : Rows r → X}

private noncomputable def mass (v : Rows r → X) (A : Set X) : ℝ := ν.real (trace v A)

private theorem finite_mass (hv : Continuous v) :
    IsFiniteMeasureOn (BorelSigmaAlgebra X) (mass v) := by
  refine ⟨?_, fun _ _ ↦ ENNReal.toReal_nonneg, ?_, ?_⟩
  · rw [mass, trace_empty, measureReal_empty]
  · intro A ha B hb hd
    obtain ⟨ha', -⟩ := borel hv ha
    obtain ⟨hb', hb''⟩ := borel hv hb
    have hdis : Disjoint (trace v A) (trace v B) :=
      disjoint_left.mpr fun _ hx ↦ ha'.mono hb'.compl
        (fun _ hx hy ↦ disjoint_left.mp hd hx hy) hx
    unfold mass
    rw [(ha'.union hb').trace_eq, measureReal_union hdis hb'']
  intro A ha hm he
  have ht := fun i ↦ (borel hv (ha i)).1
  have hmono : Antitone (fun i ↦ trace v (A i)) :=
    fun i j hij ↦ (ht j).mono (ht i) (hm hij)
  have hlim := tendsto_measure_iInter_atTop (μ := ν)
    (fun i ↦ (borel hv (ha i)).2.nullMeasurableSet) hmono ⟨0, measure_ne_top _ _⟩
  rw [trace_inter_empty ht he, measure_empty] at hlim
  exact (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp hlim

private theorem regular_mass (hv : IsClosedEmbedding v) :
    IsRegularFiniteBorelMeasure (mass v) := by
  refine ⟨finite_mass hv.continuous, ?_⟩
  intro A ha ε he
  obtain ⟨hr, ht⟩ := borel hv.continuous ha
  obtain ⟨K, hk, hc, hm⟩ := inner ht (half_pos he)
  obtain ⟨L, hl, hd, hn⟩ := inner ht.compl (half_pos he)
  obtain ⟨F, hf, hfc, hfe⟩ := hr.lift_closed hv hc hk
  obtain ⟨G, hg, hgc, hge⟩ := hr.compl.lift_closed hv hd hl
  have hgb : G ∈ BorelSigmaAlgebra X := fun _ h _ _ ↦ h G hgc
  have hgr := (borel hv.continuous hgb).1
  refine ⟨F, Gᶜ, hfc, hgc.isOpen_compl, hf, ?_, ?_⟩
  · exact fun _ hx h ↦ hg h hx
  unfold mass
  rw [hgr.compl.trace_eq, hge, hfe, measureReal_compl hd.measurableSet]
  rw [measureReal_compl ht] at hn
  linarith

private theorem not_atomic_mass (hv : IsClosedEmbedding v) :
    ¬IsPurelyAtomicBorelMeasure (mass v) := by
  intro h
  have hp : 0 < mass v univ := by
    rw [mass, trace_univ, measureReal_restrict_apply_univ, Real.volume_real_Icc_of_le zero_le_one]
    simp
  obtain ⟨A, ha, -, hm, hat⟩ := h univ (fun _ hc _ _ ↦ hc _ isClosed_univ) hp
  obtain ⟨hr, ht⟩ := borel hv.continuous ha
  obtain ⟨K, hk, hc, hk₀, hk'⟩ := split_closed ht hm
  obtain ⟨F, hf, hfc, hfe⟩ := hr.lift_closed hv hc hk
  have hh := hat F (fun _ h _ _ ↦ h F hfc) hf
  unfold mass at hh
  rw [hfe] at hh
  exact hh.elim hk₀.ne' hk'.ne

/-- Every space containing the sparse product as a closed subspace carries
a finite regular Borel measure with no atoms and positive total mass. -/
public theorem exists_measure (hv : IsClosedEmbedding v) :
    ∃ μ : Set X → ℝ, IsRegularFiniteBorelMeasure μ ∧ ¬IsPurelyAtomicBorelMeasure μ :=
  ⟨mass v, regular_mass hv, not_atomic_mass hv⟩

end TopologyByExample.OpenProblems.Resolved.ClubTrace
