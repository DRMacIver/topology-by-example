/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Measurable
public import TopologyByExample.Theorems.MeasureInterval.Jones
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.MeasureTheory.MeasurableSpace.Card

/-!
# Large null sets and the size of the regular open algebra

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open Cardinal hiding univ
open Cardinals BooleanSierpinski

/-- Every uncountable Borel set in a standard Borel space contains
a Borel null set of size continuum, for any s-finite measure. -/
theorem large_null {X : Type} [MeasurableSpace X] [StandardBorelSpace X] (μ : Measure X)
    [SFinite μ] {A : Set X} (ha : MeasurableSet A) (hu : ¬ A.Countable) :
    ∃ N ⊆ A, MeasurableSet N ∧ μ N = 0 ∧ #N = 𝔠 := by
  have : StandardBorelSpace A := ha.standardBorel
  let q : ℝ × ℝ ≃ᵐ A := PolishSpace.measurableEquivOfNotCountable not_countable
    (fun h ↦ hu (countable_coe_iff.mp h))
  let g : ℝ × ℝ → X := Subtype.val ∘ q
  have hg : MeasurableEmbedding g :=
    (MeasurableEmbedding.subtypeVal ha).comp q.measurableEmbedding
  let N (t : ℝ) := g '' (Prod.fst ⁻¹' {t})
  have hn (t) : MeasurableSet (N t) :=
    hg.measurableSet_image.mpr (measurable_fst (measurableSet_singleton t))
  have hd : Pairwise (Disjoint on N) := by
    intro s t h
    exact (disjoint_image_iff hg.injective).mpr
      (Disjoint.preimage _ (disjoint_singleton.mpr h))
  have hc := Measure.countable_meas_pos_of_disjoint_iUnion (μ := μ) hn hd
  obtain ⟨t, ht⟩ := (ne_univ_iff_exists_notMem {t : ℝ | 0 < μ (N t)}).mp
    fun h ↦ not_countable (countable_univ_iff.mp (h ▸ hc))
  have he : N t = range (fun s : ℝ ↦ g (t, s)) := by
    ext x
    constructor
    · rintro ⟨⟨u, s⟩, hu, rfl⟩
      exact ⟨s, by rw [show u = t from hu]⟩
    rintro ⟨s, rfl⟩
    exact ⟨(t, s), rfl, rfl⟩
  refine ⟨N t, image_subset_iff.mpr (fun x _ ↦ (q x).property), hn t,
    nonpos_iff_eq_zero.mp (le_of_not_gt ht), ?_⟩
  rw [he, mk_range_eq _ (fun _ _ h ↦ congrArg Prod.snd (hg.injective h)), mk_real]

/-- There are at most continuum many Borel tests and each regular
open set is represented by a test. -/
theorem regular_bound {S : Set ℝ} (hf : volume S ≠ ∞) :
    regularOpenCount (Space S) ≤ 𝔠 := by
  let B := {V : Set ℝ | MeasurableSet V}
  have hb : #B ≤ 𝔠 := by
    change Cardinal.mk ↥{s | @MeasurableSet ℝ (borel ℝ) s} ≤ 𝔠
    rw [borel_eq_generateFrom_Iio ℝ]
    exact MeasurableSpace.cardinal_measurableSet_le_continuum (mk_range_le.trans mk_real.le)
  let f := fun V : B ↦ interior ((model S).trace V.val)
  have hs : {U : Set (Space S) | IsRegularOpen U} ⊆ range f := by
    intro U hu
    obtain ⟨V, hv, he⟩ := closure_open hf (IsRegularOpen.isOpen hu)
    exact ⟨⟨V, hv⟩, show interior ((model S).trace V) = U from he ▸ hu⟩
  exact max_le aleph0_le_continuum ((mk_le_mk_of_subset hs).trans (mk_range_le.trans hb))

end TopologyByExample.MeasureInterval
