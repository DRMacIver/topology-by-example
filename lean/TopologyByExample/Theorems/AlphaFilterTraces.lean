/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFanFilter
public import TopologyByExample.Theorems.AlphaOpenTraces
import all TopologyByExample.Theorems.AlphaOpenCodes
import all TopologyByExample.Theorems.AlphaAnalyticTests

/-!
# Restricting an Fσ neighbourhood filter

The topology can be more complicated than the filters at individual
points. The Fσ property passes from the topology to the neighbourhood
filters, and from these to all countable traces of the avoidance ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace TallIdeal MeasureTheory

namespace TopologyByExample.Alpha

private theorem projection {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [CompactSpace Z] {S : Set Y} (hs : IsSigmaCompact S) {C : Set (Y × Z)} (hc : IsClosed C) :
    IsSigmaCompact {z | ∃ y ∈ S, (y, z) ∈ C} := by
  obtain ⟨K, hk, he⟩ := hs
  let T n := Prod.snd '' ((K n ×ˢ (univ : Set Z)) ∩ C)
  refine ⟨T, fun n ↦ (((hk n).prod isCompact_univ).inter_right hc).image continuous_snd, ?_⟩
  ext z
  constructor
  · intro hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    obtain ⟨⟨y, z⟩, ⟨⟨hy, -⟩, h⟩, rfl⟩ := hn
    exact ⟨y, he.subset (mem_iUnion.mpr ⟨n, hy⟩), h⟩
  rintro ⟨y, hy, h⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset hy)
  exact mem_iUnion.mpr ⟨n, (y, z), ⟨⟨hn, mem_univ _⟩, h⟩, rfl⟩

private theorem closed_constraint {Y Z : Type*} (i : Y) (j : Z) (b : Bool) :
    IsClosed {w : (Y → Bool) × (Z → Bool) | w.1 i = true → w.2 j = b} := by
  have h : Continuous (fun w : (Y → Bool) × (Z → Bool) ↦ w.1 i) :=
    (continuous_apply i).comp continuous_fst
  have h' : Continuous (fun w : (Y → Bool) × (Z → Bool) ↦ w.2 j) :=
    (continuous_apply j).comp continuous_snd
  convert ((isOpen_discrete {true}).preimage h).isClosed_compl.union
    (isClosed_eq h' (continuous_const (y := b))) using 1
  ext w
  exact imp_iff_not_or

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- An Fσ topology gives Fσ neighbourhood filters. -/
theorem sigmaCompact_neighbourhoodCodes_of_opens (hf : Surjective f)
    (ha : IsSigmaCompact (openCodes f)) (x : X) : IsSigmaCompact (neighbourhoodCodes x) := by
  classical
  obtain ⟨i, rfl⟩ := hf x
  let C : Set ((ℕ → Bool) × (X → Bool)) :=
    {w | w.1 i = true} ∩ ⋂ j, {w | w.1 j = true → w.2 (f j) = true}
  have hc : IsClosed C :=
    (isClosed_eq ((continuous_apply i).comp continuous_fst) continuous_const).inter
      (isClosed_iInter fun j ↦ closed_constraint j (f j) true)
  have he : neighbourhoodCodes (f i) = {z | ∃ w ∈ openCodes f, (w, z) ∈ C} := by
    ext z
    constructor
    · intro hz
      obtain ⟨U, hu, ho, hi⟩ := mem_nhds_iff.mp hz
      let w (j) := decide (f j ∈ U)
      have hw : decode w = f ⁻¹' U := by
        ext j
        simp only [decode, mem_ofPred_eq, w, decide_eq_true_eq, mem_preimage]
      exact ⟨w, ⟨U, ho, hw⟩, hw.symm.subset hi,
        mem_iInter.mpr fun j hj ↦ hu (hw.subset hj)⟩
    rintro ⟨w, ⟨U, ho, he⟩, hi, h⟩
    refine mem_nhds_iff.mpr ⟨U, ?_, ho, he.subset hi⟩
    intro y hy
    obtain ⟨j, rfl⟩ := hf y
    exact mem_iInter.mp h j (he.symm.subset hy)
  rw [he]
  exact projection ha hc

/-- The sets of indices missing a neighbourhood form an Fσ ideal, even
for a non-injective sequence in a space of arbitrary cardinality. -/
theorem sigmaCompact_avoidingFamily (h : IsSigmaCompact (neighbourhoodCodes x)) (f : ℕ → X) :
    IsSigmaCompact (codes (avoidingFamily x f)) := by
  classical
  let C : Set ((X → Bool) × (ℕ → Bool)) := ⋂ j, {w | w.1 (f j) = true → w.2 j = false}
  have hc : IsClosed C := isClosed_iInter fun j ↦ closed_constraint (f j) j false
  have he : TallIdeal.codes (avoidingFamily x f) =
      {z | ∃ w ∈ neighbourhoodCodes x, (w, z) ∈ C} := by
    ext z
    constructor
    · rintro ⟨U, hu, hn⟩
      let w (y) := decide (y ∈ U)
      exact ⟨w, Filter.mem_of_superset hu fun _ hy ↦ decide_eq_true hy,
        mem_iInter.mpr fun j hj ↦ Bool.eq_false_iff.mpr fun he ↦ hn j he (of_decide_eq_true hj)⟩
    rintro ⟨w, hw, he⟩
    exact ⟨_, hw, fun i hi hm ↦ Bool.noConfusion
      ((show z i = true from hi).symm.trans (mem_iInter.mp he i hm))⟩
  rw [he]
  exact projection h hc

/-- Thus a finite fan strategy supplies analytic tests on all countable supports. -/
theorem Games.FanMarkov.analytic_avoidance (h : Games.FanMarkov .fin x) (f : ℕ → X) :
    AnalyticSet (codes (avoidingFamily x f)) := by
  have : PolishSpace (ℕ → Bool) := {}
  obtain ⟨K, hk, he⟩ := sigmaCompact_avoidingFamily (Games.fanMarkov_fin_iff.mp h) f
  rw [← he]
  exact AnalyticSet.iUnion fun n ↦ (hk n).isClosed.analyticSet

end TopologyByExample.Alpha
