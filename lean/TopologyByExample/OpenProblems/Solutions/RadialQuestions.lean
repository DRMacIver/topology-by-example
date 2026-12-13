/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
import TopologyByExample.Spaces.CompactHausdorffBatch7NyikosBella
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Two groups of questions about compact radial spaces

For radial spaces the Fréchet–Urysohn property, sequentiality and countable tightness
coincide. The separable example also witnesses the countable chain condition questions.
We keep the reverse implication out of the reductions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RadialQuestions

open FrontierMined CompactHausdorff CompactaAndHomogeneity Cardinal

private theorem cellularity {X : Type} [TopologicalSpace X] :
    topCellularity X ≤ ℵ₀ ↔ ∀ S : Set (Set X),
      (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  constructor
  · intro h S ho hd
    apply Cardinal.mk_le_aleph0_iff.mp
    apply le_trans _ h
    refine le_csSup ?_ ⟨S, ho, hd, rfl⟩
    refine ⟨#(Set X), ?_⟩
    rintro _ ⟨T, -, -, rfl⟩
    exact Cardinal.mk_subtype_le _
  · intro h
    refine csSup_le' ?_
    rintro _ ⟨S, ho, hd, rfl⟩
    exact Cardinal.mk_le_aleph0_iff.mpr (h S ho hd)

/-- The cellularity formulation of 1776 is exactly the ccc formulation of 4820. -/
theorem op1776_iff_4820 : EgtCompactRadialCccNonFrechetZfc ↔ ChFrontier31CccAndNotFuAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hr, hm, hn⟩
    exact ⟨X, _, hc, ht, cellularity.mp hm, hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hr, cellularity.mpr hm, hn⟩

/-- On radial spaces, failure of sequentiality is equivalent to failure of countable tightness. -/
private theorem not_seq {X : Type} [TopologicalSpace X] [RadialSpace X] :
    ¬ SequentialSpace X ↔ ¬ CountablyTightSpace X :=
  not_congr ⟨fun _ ↦ sequential_countablyTight, fun _ ↦ by
    have := radial_countablyTight_frechetUrysohn (X := X)
    infer_instance⟩

private theorem not_fu {X : Type} [TopologicalSpace X] [RadialSpace X] :
    ¬ FrechetUrysohnSpace X ↔ ¬ CountablyTightSpace X :=
  not_congr ⟨fun _ ↦ sequential_countablyTight, fun _ ↦ radial_countablyTight_frechetUrysohn⟩

/-- Transfer 4820 to the tightness formulation. -/
theorem op4820_iff_4822 :
    ChFrontier31CccAndNotFuAndRadial ↔
      ChFrontier33CccAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mpr hn, hr⟩

/-- Transfer 4821 to the tightness formulation. -/
theorem op4821_iff_4822 :
    ChFrontier32CccAndNotSequentialAndRadial ↔
      ChFrontier33CccAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mpr hn, hr⟩

/-- Transfer 4841 to the tightness formulation. -/
theorem op4841_iff_4843 :
    ChFrontier40SeparableAndNotFuAndRadial ↔
      ChFrontier42SeparableAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mpr hn, hr⟩

/-- Transfer 4842 to the tightness formulation. -/
theorem op4842_iff_4843 :
    ChFrontier41SeparableAndNotSequentialAndRadial ↔
      ChFrontier42SeparableAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mpr hn, hr⟩

/-- A separable example also settles all the ccc cases. -/
theorem op4822_of_4843 (h : ChFrontier42SeparableAndNotCountTightAndRadial) :
    ChFrontier33CccAndNotCountTightAndRadial := by
  obtain ⟨X, _, hc, ht, hs, hn, hr⟩ := h
  exact ⟨X, _, hc, ht, countableChainCondition_of_separableSpace, hn, hr⟩

/-- The Nyikos–Bella compactum supplies the positive side of both groups under CH. -/
theorem op4843_of_ch (h : continuum.{0} = aleph 1) :
    ChFrontier42SeparableAndNotCountTightAndRadial :=
  ⟨NyikosBellaChRadial.Space h, inferInstance, NyikosBellaChRadial.compactSpace h,
    NyikosBellaChRadial.t2Space h, NyikosBellaChRadial.separableSpace h,
    NyikosBellaChRadial.not_countablyTightSpace h, NyikosBellaChRadial.radialSpace h⟩

end TopologyByExample.OpenProblems.Solutions.RadialQuestions
