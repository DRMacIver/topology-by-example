/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# TBE-OP-0573: a ccc Borel σ-ideal with a positive Borel set containing no positive closed set
modulo the ideal (Sabok, *A note on ccc forcings*, 2008)

Witness: `X = ℝ`, `I` = sets that are both meagre and Lebesgue null, `B` = a dense `G_δ` null set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0573

open Set Filter Topology TopologicalSpace MeasureTheory
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-- The repository's `IsBorelSet` agrees with `MeasurableSet` in a Borel space. -/
theorem isBorelSet_iff {X : Type} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    (s : Set X) : IsBorelSet s ↔ MeasurableSet s := by
  constructor
  · intro h
    exact h {s | MeasurableSet s} (fun U hU => hU.measurableSet) (fun A hA => hA.compl)
      (fun f hf => MeasurableSet.iUnion hf)
  · intro h 𝒮 hO hC hU
    rw [BorelSpace.measurable_eq (α := X), borel] at h
    refine MeasurableSpace.generateFrom_induction _ (fun s _ => s ∈ 𝒮) (fun t ht _ => hO t ht)
      (hO ∅ isOpen_empty) (fun t _ ht => hC t ht) (fun f _ hf => hU f hf) s h

theorem isPolishSpace_real : IsPolishSpace ℝ := by
  refine ⟨inferInstance, dist, fun x y => dist_nonneg, fun x y => dist_eq_zero,
    fun x y => dist_comm x y, fun x y z => dist_triangle x y z, ?_, ?_⟩
  · intro U
    rw [Metric.isOpen_iff]
    refine forall₂_congr fun x _ => ?_
    constructor
    · rintro ⟨r, hr, hb⟩
      exact ⟨r, hr, fun y hy => hb (by rw [Metric.mem_ball, dist_comm]; exact hy)⟩
    · rintro ⟨r, hr, hb⟩
      exact ⟨r, hr, fun y hy => hb y (by rw [Metric.mem_ball, dist_comm] at hy; exact hy)⟩
  · intro u hu
    have hc : CauchySeq u := Metric.cauchySeq_iff.mpr hu
    obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hc
    exact ⟨x, fun ε hε => (Metric.tendsto_atTop.mp hx) ε hε⟩

/-- The witness ideal: meagre and Lebesgue-null sets. -/
def J : Set (Set ℝ) := {S | IsMeagre S ∧ volume S = 0}

theorem isMeagre_iff_compl (S : Set ℝ) : IsMeagre S ↔ Sᶜ ∈ residual ℝ := Iff.rfl

/-- A nonempty open set of `ℝ` is not meagre. -/
theorem not_isMeagre_of_open {V : Set ℝ} (hV : IsOpen V) (hne : V.Nonempty) : ¬ IsMeagre V := by
  intro hm
  have hd : Dense Vᶜ := dense_of_mem_residual hm
  obtain ⟨x, hxV, hxc⟩ := hd.inter_open_nonempty V hV hne
  exact hxc hxV

theorem isMeagre_union {S T : Set ℝ} (hS : IsMeagre S) (hT : IsMeagre T) : IsMeagre (S ∪ T) := by
  unfold IsMeagre at *
  rw [compl_union]
  exact inter_mem hS hT

theorem isBorelSigmaIdeal_J : IsBorelSigmaIdeal J := by
  refine ⟨⟨⟨?_, measure_empty⟩, ?_, ?_, ?_⟩, ?_⟩
  · unfold IsMeagre; simp
  · rintro ⟨-, h⟩
    simp at h
  · rintro A B ⟨hm, hn⟩ hAB
    exact ⟨hm.mono hAB, measure_mono_null hAB hn⟩
  · intro f hf
    refine ⟨?_, measure_iUnion_null fun n => (hf n).2⟩
    unfold IsMeagre
    rw [compl_iUnion]
    exact countable_iInter_mem.mpr fun n => (hf n).1
  · rintro A ⟨hm, hn⟩
    obtain ⟨t, htA, htG, htD⟩ := mem_residual.mp hm
    refine ⟨tᶜ ∩ toMeasurable volume A, ?_, ⟨?_, ?_⟩, ?_⟩
    · rw [isBorelSet_iff]
      exact htG.measurableSet.compl.inter (measurableSet_toMeasurable _ _)
    · refine IsMeagre.mono inter_subset_left ?_
      unfold IsMeagre
      rw [compl_compl]
      exact residual_of_dense_Gδ htG htD
    · exact measure_mono_null inter_subset_right (by rw [measure_toMeasurable]; exact hn)
    · exact subset_inter (subset_compl_comm.mp htA) (subset_toMeasurable _ _)

/-- A non-meagre Borel set is comeagre in some nonempty basic open set. -/
theorem exists_basic {p : Set ℝ} (hp : MeasurableSet p) (hnm : ¬ IsMeagre p) :
    ∃ V ∈ countableBasis ℝ, V.Nonempty ∧ IsMeagre (V \ p) := by
  obtain ⟨u, hu, hpu⟩ := hp.residualEq_isOpen
  have hmeq : IsMeagre {x | ¬ (x ∈ p ↔ x ∈ u)} := by
    unfold IsMeagre
    refine mem_of_superset hpu ?_
    intro x hx hx'
    exact hx' hx
  have hun : u.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    apply hnm
    refine hmeq.mono fun x hx => ?_
    simpa using hx
  obtain ⟨x, hx⟩ := hun
  obtain ⟨V, hVb, hxV, hVu⟩ :=
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx hu
  refine ⟨V, hVb, ⟨x, hxV⟩, hmeq.mono ?_⟩
  rintro y ⟨hyV, hyp⟩
  simp [hyp, hVu hyV]

theorem ccc_J : ∀ A : Set (IdealPoset ℝ J),
    (∀ p ∈ A, ∀ q ∈ A, p ≠ q → p.val ∩ q.val ∈ J) → A.Countable := by
  intro A hA
  have hmeas : ∀ p : IdealPoset ℝ J, MeasurableSet p.val :=
    fun p => (isBorelSet_iff _).mp p.property.1
  -- measure part
  have h1 : {p ∈ A | 0 < volume p.val}.Countable := by
    have hc := Measure.countable_meas_pos_of_disjoint_iUnion₀ (μ := (volume : Measure ℝ))
      (As := fun p : A => p.val.val) (fun p => (hmeas p.val).nullMeasurableSet) (by
        intro p q hpq
        exact (hA p.val p.property q.val q.property (fun h => hpq (Subtype.ext h))).2)
    have := hc.image Subtype.val
    refine this.mono ?_
    rintro p ⟨hpA, hpos⟩
    exact ⟨⟨p, hpA⟩, hpos, rfl⟩
  -- category part
  have h2 : {p ∈ A | ¬ IsMeagre p.val}.Countable := by
    have hch : ∀ p : IdealPoset ℝ J, ∃ V : Set ℝ, ¬ IsMeagre p.val →
        V ∈ countableBasis ℝ ∧ V.Nonempty ∧ IsMeagre (V \ p.val) := by
      intro p
      by_cases h : IsMeagre p.val
      · exact ⟨∅, fun h' => (h' h).elim⟩
      · obtain ⟨V, h1, h2, h3⟩ := exists_basic (hmeas p) h
        exact ⟨V, fun _ => ⟨h1, h2, h3⟩⟩
    choose g hg using hch
    refine MapsTo.countable_of_injOn (f := g) (t := countableBasis ℝ) ?_ ?_
      (countable_countableBasis ℝ)
    · rintro p ⟨-, hp⟩
      exact (hg p hp).1
    · rintro p ⟨hpA, hp⟩ q ⟨hqA, hq⟩ hpq
      by_contra hne
      obtain ⟨hb, hne1, hm1⟩ := hg p hp
      obtain ⟨-, -, hm2⟩ := hg q hq
      rw [← hpq] at hm2
      have hJ := hA p hpA q hqA hne
      have hopen : IsOpen (g p) := (isBasis_countableBasis ℝ).isOpen hb
      apply not_isMeagre_of_open hopen hne1
      refine (isMeagre_union (isMeagre_union hm1 hm2) hJ.1).mono ?_
      intro x hx
      by_cases hxp : x ∈ p.val
      · by_cases hxq : x ∈ q.val
        · exact Or.inr ⟨hxp, hxq⟩
        · exact Or.inl (Or.inr ⟨hx, hxq⟩)
      · exact Or.inl (Or.inl ⟨hx, hxp⟩)
  refine (h1.union h2).mono ?_
  intro p hpA
  by_contra hcon
  have hpos : ¬ 0 < volume p.val := fun h => hcon (Or.inl ⟨hpA, h⟩)
  have hmg : IsMeagre p.val := by
    by_contra h
    exact hcon (Or.inr ⟨hpA, h⟩)
  exact p.property.2 ⟨hmg, le_antisymm (not_lt.mp hpos) bot_le⟩

/-- A dense `G_δ` Lebesgue-null subset of `ℝ`: Borel, null, and not meagre. -/
theorem exists_borel_null_not_meagre :
    ∃ A : Set ℝ, IsBorelSet A ∧ volume A = 0 ∧ ¬ IsMeagre A := by
  have hQ : volume (range ((↑) : ℚ → ℝ)) = 0 := (countable_range _).measure_zero volume
  have hU : ∀ n : ℕ, ∃ U ⊇ range ((↑) : ℚ → ℝ), IsOpen U ∧ volume U < (n : ENNReal)⁻¹ :=
    fun n => Set.exists_isOpen_lt_of_lt _ _
      (by rw [hQ]; exact ENNReal.inv_pos.mpr (ENNReal.natCast_ne_top n))
  choose U hQU hUo hUv using hU
  refine ⟨⋂ n, U n, ?_, ?_, ?_⟩
  · exact (isBorelSet_iff _).mpr (MeasurableSet.iInter fun n => (hUo n).measurableSet)
  · by_contra h
    obtain ⟨n, hn⟩ := ENNReal.exists_inv_nat_lt h
    have := measure_mono (μ := volume) (iInter_subset U n)
    exact absurd (lt_trans (lt_of_le_of_lt this (hUv n)) hn) (lt_irrefl _)
  · intro hm
    have hres : (⋂ n, U n) ∈ residual ℝ :=
      countable_iInter_mem.mpr fun n =>
        residual_of_dense_open (hUo n) ((Rat.denseRange_cast).mono (hQU n))
    have h0 : (∅ : Set ℝ) ∈ residual ℝ := by
      have := inter_mem hres hm
      rwa [inter_compl_self] at this
    obtain ⟨x, hx⟩ := (dense_of_mem_residual h0).nonempty
    exact hx

/-- A closed set that is null modulo a null set is meagre and null. -/
theorem closed_mod_null_mem_J {A F : Set ℝ} (hA : volume A = 0) (hF : IsClosed F)
    (hFA : F \ A ∈ J) : F ∈ J := by
  have hF0 : volume F = 0 :=
    measure_mono_null (fun x hx => by
      by_cases h : x ∈ A
      · exact Or.inl h
      · exact Or.inr ⟨hx, h⟩) (measure_union_null hA hFA.2)
  have hint : interior F = ∅ :=
    (isOpen_interior.measure_eq_zero_iff volume).mp (measure_mono_null interior_subset hF0)
  exact ⟨(hF.isNowhereDense_iff.mpr hint).isMeagre, hF0⟩

/-- Verified resolution of TBE-OP-0573. -/
public theorem disproved : ¬ CccSigmaIdealPositiveBorelContainsPositiveClosedModIdeal := by
  intro h
  obtain ⟨A, hAB, hA0, hAm⟩ := exists_borel_null_not_meagre
  obtain ⟨F, hFc, hFJ, hFA⟩ :=
    h ℝ J isPolishSpace_real isBorelSigmaIdeal_J ccc_J A hAB (fun hAJ => hAm hAJ.1)
  exact hFJ (closed_mod_null_mem_J hA0 hFc hFA)

end TopologyByExample.OpenProblems.Solutions.TbeOp0573
