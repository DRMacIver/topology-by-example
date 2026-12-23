/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealForcing.CountableSection
public import TopologyByExample.Theorems.ParameterizedHL.BaireLevels
import Mathlib.Topology.MetricSpace.Perfect

/-!
# Bounding and non-splitting by perfect subsets of one section

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.IdealForcing.Representation

open CountableSection ParameterizedHL

private abbrev X := ℕ → ℕ
private abbrev Y := ℕ → Bool
private abbrev Z := X × Y

variable {S : Set (ℕ → ℕ)}

/-- On an uncountable section one can make a Borel map continuous
along an embedded Cantor set by taking a Cantor set in its graph. -/
private theorem cantor_graph {B : Set Z} (hb : IsBorelSet B) {x : X}
    (hx : ¬(Prod.mk x ⁻¹' B).Countable) {f : Z → X}
    (hf : ∀ n k, IsBorelSet {z | f z n = k}) :
    ∃ g : Y → Y, range (Prod.mk x ∘ g) ⊆ B ∧ Continuous g ∧ Injective g ∧
      Continuous (f ∘ Prod.mk x ∘ g) := by
  let D : Set (Y × X) := {p | (x, p.1) ∈ B ∧ f (x, p.1) = p.2}
  have hd : MeasurableSet D := by
    have h : Continuous (fun p : Y × X ↦ (x, p.1)) := continuous_const.prodMk continuous_fst
    have he : D = (fun p : Y × X ↦ (x, p.1)) ⁻¹' B ∩
        ⋂ n, ⋃ k, ((fun p : Y × X ↦ (x, p.1)) ⁻¹' {z | f z n = k} ∩ {p | p.2 n = k}) := by
      ext p
      simp only [D, mem_ofPred_eq, mem_inter_iff, mem_preimage, mem_iInter, mem_iUnion]
      exact and_congr_right fun _ ↦ ⟨fun e n ↦ ⟨_, congrFun e n, rfl⟩, fun v ↦ funext fun n ↦ by
        obtain ⟨_, hv, hw⟩ := v n
        exact hv.trans hw.symm⟩
    rw [he]
    exact ((borel_iff.mp hb).preimage h.measurable).inter (MeasurableSet.iInter fun n ↦
      MeasurableSet.iUnion fun k ↦ ((borel_iff.mp (hf n k)).preimage h.measurable).inter
        (isClosed_eq ((continuous_apply n).comp continuous_snd) continuous_const).measurableSet)
  have hu : ¬D.Countable := by
    intro h
    apply hx
    apply (h.image Prod.fst).mono
    exact fun y hy ↦ ⟨(y, f (x, y)), ⟨hy, rfl⟩, rfl⟩
  have : PolishSpace Y := {}
  obtain ⟨p, hp, hpc, hpi⟩ := contains_cantor hd hu
  have e (y : Y) : f (x, (p y).1) = (p y).2 := (hp (mem_range_self y)).2
  refine ⟨Prod.fst ∘ p, ?_, hpc.fst, ?_, ?_⟩
  · rintro _ ⟨t, rfl⟩
    exact (hp (mem_range_self t)).1
  · intro u v h
    exact hpi (Prod.ext h ((e u).symm.trans ((congrArg (f ∘ Prod.mk x) h).trans (e v))))
  exact hpc.snd.congr fun y ↦ (e y).symm

/-- Any Borel name for a sequence is bounded on a positive compact
subset of a single tested fibre. -/
theorem countable_section_bounding (S : Set (ℕ → ℕ)) :
    IsBoundingIdealForcing ((ℕ → ℕ) × (ℕ → Bool)) (countableSections S) := by
  intro B hb hp f hf
  obtain ⟨x, hx, hu⟩ := positive_section hb hp
  obtain ⟨g, hg, hgc, hgi, hfc⟩ := cantor_graph hb hu hf
  have hc : Continuous (Prod.mk x ∘ g) := continuous_const.prodMk hgc
  refine ⟨_, borel_iff.mpr (isCompact_range hc).isClosed.measurableSet, hg,
    positive_range hx hgi, ?_⟩
  have hd (n : ℕ) := ((isCompact_range hfc).image
    (continuous_apply n)).finite_of_discrete.bddAbove
  choose a ha using hd
  refine ⟨a, ?_⟩
  rintro _ ⟨y, rfl⟩ n
  exact ha n (mem_image_of_mem _ (mem_range_self y))

/-- For any sequence of Borel colourings of a positive condition, there
is a compact positive refinement with a common colour on a positive
set of indices. The index ideal need only admit positive diagonals. -/
theorem countable_section_decide {I : Set (Set ℕ)} (hi : DiagonalIdeal I)
    {R : Set ℕ} (hr : R ∉ I) {D : Type} [Finite D] [Nonempty D]
    {B : Set ((ℕ → ℕ) × (ℕ → Bool))} (hb : IsBorelSet B) (hp : B ∉ countableSections S)
    (f : ℕ → ((ℕ → ℕ) × (ℕ → Bool)) → D) (hf : ∀ n e, IsBorelSet {z | f n z = e}) :
    ∃ A ⊆ R, A ∉ I ∧ ∃ e : D, ∃ K ⊆ B, IsCompact K ∧ K ∉ countableSections S ∧
      ∀ n ∈ A, ∀ z ∈ K, f n z = e := by
  have : PolishSpace Y := {}
  obtain ⟨x, hx, hu⟩ := positive_section hb hp
  have hc : Continuous (Prod.mk x : Y → Z) := continuous_const.prodMk continuous_id
  obtain ⟨g, hg, hgc, hgi⟩ :=
    contains_cantor ((borel_iff.mp hb).preimage hc.measurable) hu
  let p : (Fin 1 → Path) → Z := fun y ↦ (x, g (y 0))
  have hpc : Continuous p := hc.comp (hgc.comp (continuous_apply 0))
  obtain ⟨A, ha, hai, e, P, hP, h⟩ := hi.baire_rectangle hr (fun n ↦ f n ∘ p)
    (fun n b ↦ ((borel_iff.mp (hf n b)).preimage hpc.measurable).baireMeasurableSet)
  let := completelyMetrizableMetric Y
  have := complete_completelyMetrizableMetric Y
  obtain ⟨q, hq, hqc, hqi⟩ := (hP 0).2.exists_nat_bool_injection (hP 0).1
  refine ⟨A, ha, hai, e, _, ?_, isCompact_range (hc.comp (hgc.comp hqc)),
    positive_range hx (hgi.comp hqi), ?_⟩
  · rintro _ ⟨t, rfl⟩
    exact hg (mem_range_self _)
  rintro n hn _ ⟨t, rfl⟩
  exact h n hn (fun _ ↦ q t) fun i ↦ Subsingleton.elim (0 : Fin 1) i ▸ hq (mem_range_self t)

/-- Every Borel name for a subset of the naturals is constant on an
infinite set of coordinates after restriction to a positive condition. -/
theorem countable_section_nonsplitting (S : Set (ℕ → ℕ)) :
    AddsNoSplitting ((ℕ → ℕ) × (ℕ → Bool)) (countableSections S) := by
  classical
  intro B hb hp f hf
  let g (n : ℕ) (z : Z) := decide (n ∈ f z)
  have hg (n : ℕ) (e : Bool) : IsBorelSet {z | g n z = e} := by
    cases e
    · simpa only [g, decide_eq_false_iff_not, compl_ofPred] using
        borel_iff.mpr (borel_iff.mp (hf n)).compl
    simpa only [g, decide_eq_true_eq] using hf n
  obtain ⟨A, _, ha, e, K, hk, hkc, hkp, h⟩ :=
    countable_section_decide diagonal_finite (R := univ) infinite_univ hb hp g hg
  refine ⟨A, ha, K, borel_iff.mpr hkc.isClosed.measurableSet, hk, hkp, fun z hz ↦ ?_⟩
  cases e
  · left
    exact finite_empty.subset fun n hn ↦ of_decide_eq_false (h n hn.1 z hz) hn.2
  right
  exact finite_empty.subset fun n hn ↦ hn.2 (of_decide_eq_true (h n hn.1 z hz))

end TopologyByExample.IdealForcing.Representation
