/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.OpenProblems.Resolved.BorelPowers.Blocks
import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.MeasureTheory.Function.StronglyMeasurable.Basic
import Mathlib.Analysis.Real.Cardinality

/-!
# Universally measurable sets under the continuum hypothesis

A Borel probability measure on the line is concentrated off a dense `Gδ` set, and a Luzin set meets
the complement of such a set in a countable set. So every subset of a Luzin set is universally
measurable, and under the continuum hypothesis there are more than continuum many universally
measurable sets of reals.

The argument is classical. P. Larson, I. Neeman and S. Shelah, *Universally measurable sets in
generic extensions*, Fund. Math. 208 (2010), 173–192, show that consistently there are only
continuum many universally measurable sets of reals; that part is not proved here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set MeasureTheory Topology Cardinal
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Resolved.UniversalMeasurability

/-- A finite Borel measure on the line vanishes on some dense `Gδ` set. -/
theorem exists_dense_null (ν : Measure ℝ) [IsFiniteMeasure ν] :
    ∃ G : Set ℝ, MeasurableSet G ∧ ν G = 0 ∧ IsMeagre Gᶜ := by
  have hD : {x : ℝ | ν {x} ≠ 0}.Countable := by
    have := Measure.countable_meas_pos_of_disjoint_iUnion (μ := ν) (As := fun x : ℝ ↦ {x})
      (fun x ↦ measurableSet_singleton x) fun x y hxy ↦ disjoint_singleton.mpr hxy
    exact this.mono fun x hx ↦ pos_iff_ne_zero.mpr hx
  have hd : Dense {x : ℝ | ν {x} ≠ 0}ᶜ := hD.dense_compl ℝ
  obtain ⟨Q, hQs, hQc, hQd⟩ := hd.exists_countable_dense_subset
  have hQ : ν Q = 0 := by
    rw [← biUnion_of_singleton Q]
    exact (measure_biUnion_null_iff hQc).mpr fun x hx ↦ not_not.mp (hQs hx)
  have hU (n : ℕ) : ∃ U ⊇ Q, IsOpen U ∧ ν U ≤ 1 / (n + 1 : ℝ≥0∞) := by
    obtain ⟨U, hU, ho, hle⟩ := Q.exists_isOpen_le_add ν (ε := 1 / (n + 1 : ℝ≥0∞)) (by simp)
    exact ⟨U, hU, ho, by simpa [hQ] using hle⟩
  choose U hQU ho hle using hU
  refine ⟨⋂ n, U n, MeasurableSet.iInter fun n ↦ (ho n).measurableSet, ?_, ?_⟩
  · refine le_antisymm (ENNReal.le_of_forall_pos_le_add fun ε hε _ ↦ ?_) bot_le
    obtain ⟨n, hn⟩ := ENNReal.exists_inv_nat_lt (ENNReal.coe_pos.mpr hε).ne'
    rw [zero_add]
    refine ((measure_mono (iInter_subset U n)).trans (hle n)).trans (le_trans ?_ hn.le)
    rw [one_div]
    exact ENNReal.inv_le_inv.mpr le_self_add
  · rw [IsMeagre, compl_compl]
    exact countable_iInter_mem.mpr fun n ↦
      residual_of_dense_open (ho n) (hQd.mono (hQU n))

/-- Every subset of a Luzin set of reals is universally measurable. -/
theorem universallyMeasurable_of_luzin {L : Set ℝ} (hL : SetTheory.IsLuzinSet L) {A : Set ℝ}
    (hA : A ⊆ L) : EncyclopediaAndHandbook.IsUniversallyMeasurableReal A := by
  intro μ hμ h0 h1 hsum
  have hb {B : Set ℝ} (hB : MeasurableSet B) : EncyclopediaAndHandbook.IsBorelSet B :=
    BorelPowers.borel_iff.mpr (BorelSpace.measurable_eq (α := ℝ) ▸ hB)
  let ν : Measure ℝ := Measure.ofMeasurable (fun B _ ↦ ENNReal.ofReal (μ B)) (by simp [h0])
    fun f hf hd ↦ by
      have h2 := hsum f (fun n ↦ hb (hf n)) hd
      rw [← h2.tsum_eq]
      exact ENNReal.ofReal_tsum_of_nonneg (fun n ↦ (hμ _ (hb (hf n))).1) h2.summable
  have hν {B : Set ℝ} (hB : MeasurableSet B) : ν B = ENNReal.ofReal (μ B) :=
    Measure.ofMeasurable_apply B hB
  have : IsFiniteMeasure ν := ⟨by rw [hν MeasurableSet.univ]; exact ENNReal.ofReal_lt_top⟩
  obtain ⟨G, hG, hG0, hGm⟩ := exists_dense_null ν
  have hsub : A \ G ⊆ L ∩ Gᶜ := fun x hx ↦ ⟨hA hx.1, hx.2⟩
  have hc : (A \ G).Countable := (hL.2 Gᶜ hGm).mono hsub
  have hd : MeasurableSet ((A \ G ∪ G) \ (A \ G)) :=
    (hc.measurableSet.union hG).diff hc.measurableSet
  refine ⟨A \ G, A \ G ∪ G, hb hc.measurableSet, hb (hc.measurableSet.union hG), sdiff_subset,
    fun x hx ↦ (em (x ∈ G)).elim Or.inr fun h ↦ Or.inl ⟨hx, h⟩, ?_⟩
  have h2 : ν ((A \ G ∪ G) \ (A \ G)) = 0 :=
    measure_mono_null (fun x hx ↦ hx.1.resolve_left hx.2) hG0
  rw [hν hd, ENNReal.ofReal_eq_zero] at h2
  exact le_antisymm h2 (hμ _ (hb hd)).1

/-- Under the continuum hypothesis there are more than continuum many universally measurable sets
of reals. -/
theorem op1313 (hCH : continuum.{0} = aleph 1) :
    EncyclopediaAndHandbook.MauldinMoreThanContinuumUniversallyMeasurable := by
  obtain ⟨L, hL⟩ := SetTheory.exists_luzinSet_of_ch (X := ℝ) (fun x ↦ by
    rw [IsNowhereDense, closure_singleton, interior_singleton]) hCH
  have hLc : continuum.{0} ≤ #L := by
    rw [hCH, ← succ_aleph0, Order.succ_le_iff]
    exact not_le.mp fun h ↦ hL.1 (mk_le_aleph0_iff.mp h).to_set
  have h1 : #(𝒫 L) ≤ #{A : Set ℝ | EncyclopediaAndHandbook.IsUniversallyMeasurableReal A} :=
    mk_le_mk_of_subset fun A hA ↦ universallyMeasurable_of_luzin hL hA
  rw [mk_powerset] at h1
  exact ((cantor _).trans_le (power_le_power_left two_ne_zero hLc)).trans_le h1

end TopologyByExample.OpenProblems.Resolved.UniversalMeasurability
