/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Closure
public import TopologyByExample.Theorems.MeasureInterval.Normal
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.OpenSetCount

/-!
# Cardinal functions of the measure refinement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open Cardinal hiding univ
open BooleanSierpinski Cardinals

variable {S : Set ℝ}

/-- The clopen and regular open algebra gives a continuum-sized basis
bound even for nonmeasurable underlying sets. -/
theorem weight_bound (hf : volume S ≠ ∞) : weight (Space S) ≤ 𝔠 :=
  (weight_le_clopenCount _).trans ((clopenCount_le_regularOpenCount _).trans (regular_bound hf))

/-- Every positive-measure part of a subspace yields a closed
discrete subset of cardinality continuum. -/
theorem large_discrete (hf : volume S ≠ ∞) {Y : Type} [TopologicalSpace Y]
    {e : Y → Space S} (he : IsEmbedding e)
    (hm : NullMeasurableSet (range (project ∘ e)) volume)
    (hp : volume (range (project ∘ e)) ≠ 0) :
    ∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ #D = 𝔠 := by
  obtain ⟨B, hb, hB, hq⟩ := hm.exists_measurable_subset_ae_eq
  obtain ⟨D, hc, hd, hk, _⟩ := supported_discrete hf he hb hB ((measure_congr hq).trans_ne hp)
  exact ⟨D, hc, hd, hk⟩

/-- All these bounds are attained on every positive measurable part. -/
def FullSize (Y : Type) [TopologicalSpace Y] : Prop :=
  #Y = 𝔠 ∧ #(Opens Y) = 2 ^ 𝔠 ∧ extent Y = 𝔠 ∧ spread Y = 𝔠 ∧
    hereditaryDensity Y = 𝔠 ∧ hereditaryLindelof Y = 𝔠 ∧ lindelofDegree Y = 𝔠 ∧
    networkWeight Y = 𝔠 ∧ weight Y = 𝔠

/-- A space of cardinality and weight at most continuum with a closed
discrete subset of cardinality continuum has all these exact values. -/
theorem fullSize_of_discrete {Y : Type} [TopologicalSpace Y] (hy : #Y ≤ 𝔠)
    (hw : weight Y ≤ 𝔠) {D : Set Y} (hc : IsClosed D) (hd : IsDiscrete D) (hk : #D = 𝔠) :
    FullSize Y := by
  have he : 𝔠 ≤ extent Y := hk.ge.trans (mk_le_extent hc hd)
  have hs := he.trans (extent_le_spread Y)
  have hl := he.trans (extent_le_lindelofDegree Y)
  have hn := hl.trans (lindelofDegree_le_networkWeight Y)
  have hd' := hs.trans (spread_le_hereditaryDensity Y)
  have hh := hs.trans (spread_le_hereditaryLindelof Y)
  have hN := (networkWeight_le_weight Y).trans hw
  have hL := (lindelofDegree_le_networkWeight Y).trans hN
  have hD := (hereditaryDensity_le_weight Y).trans hw
  have hY := le_antisymm hy (hk.ge.trans (mk_set_le _))
  refine ⟨hY, ?_, le_antisymm ((extent_le_lindelofDegree Y).trans hL) he,
    le_antisymm ((spread_le_hereditaryDensity Y).trans hD) hs,
    le_antisymm hD hd', le_antisymm ((hereditaryLindelof_le_weight Y).trans hw) hh,
    le_antisymm hL hl, le_antisymm hN hn, le_antisymm hw (hn.trans (networkWeight_le_weight Y))⟩
  have := hd.to_subtype
  have h := mk_opens_le_of_inducing (IsInducing.subtypeVal (t := D))
  rw [mk_opens_of_discrete, hk] at h
  exact le_antisymm ((mk_opens_le Y).trans_eq (by rw [hY])) h

/-- Every nondiscrete strongly Choquet subspace has the full values. -/
theorem fullSize_subspace (hf : volume S ≠ ∞) {A : Set (Space S)}
    [h : StronglyChoquetSpace A] (hn : ¬ DiscreteTopology A) : FullSize A := by
  have he := IsEmbedding.subtypeVal (p := (· ∈ A))
  have hm := (strong_iff hf he).mp h
  obtain ⟨D, hc, hd, hk⟩ := large_discrete hf he hm (mt (discrete_of_null he) hn)
  exact fullSize_of_discrete
    ((mk_le_of_injective (project_injective.comp he.injective)).trans_eq mk_real)
    ((weight_subtype_le _).trans (weight_bound hf)) hc hd hk

/-- For a refinement of a positive measurable set the two algebras
also attain the continuum upper bound. -/
theorem fullSize (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    (hp : volume S ≠ 0) : FullSize (Space S) ∧ clopenCount (Space S) = 𝔠 ∧
    regularOpenCount (Space S) = 𝔠 := by
  have h := measurable_image hf hm isOpen_univ.baireMeasurableSet
  rw [image_univ] at h
  obtain ⟨D, hc, hd, hk⟩ := large_discrete hf (IsEmbedding.id (X := Space S)) h
    (project_nonnull hp)
  have he := hk.ge.trans (mk_le_extent hc hd)
  have hw := he.trans ((extent_le_lindelofDegree _).trans (lindelofDegree_le_weight _))
  have hcl := hw.trans (weight_le_clopenCount _)
  have hr := clopenCount_le_regularOpenCount (Space S)
  exact ⟨fullSize_of_discrete ((mk_le_of_injective project_injective).trans_eq mk_real)
    (weight_bound hf) hc hd hk, le_antisymm (hr.trans (regular_bound hf)) hcl,
    le_antisymm (regular_bound hf) (hcl.trans hr)⟩

/-- The clopen sets are the traces of Borel sets, ordered modulo null sets on
the hull, and there are at most continuum many regular open sets. -/
theorem clopen_algebra (hf : volume S ≠ ∞) :
    (∀ W : Set (Space S), IsClopen W ↔
      ∃ U : Set ℝ, MeasurableSet U ∧ W = (model S).trace U) ∧
    (∀ U V : Set ℝ, MeasurableSet U → MeasurableSet V →
      ((model S).trace U ⊆ (model S).trace V ↔ volume ((hull S ∩ U) \ V) = 0)) ∧
    regularOpenCount (Space S) ≤ 𝔠 ∧ weight (Space S) ≤ 𝔠 :=
  ⟨clopen_tests hf, fun _ _ hu hv ↦ trace_subset_iff hf hu hv, regular_bound hf, weight_bound hf⟩

end TopologyByExample.MeasureInterval
