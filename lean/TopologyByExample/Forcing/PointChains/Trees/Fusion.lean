/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Trees.Table
public import TopologyByExample.Forcing.PointChains.Trees.Common
public import TopologyByExample.Forcing.NoNewReals.Induct
public import TopologyByExample.Forcing.Iteration.Iterand.Mix

/-!
# Fusion with coded tree stages

Use the small tree poset at any set of stages. For fusion it suffices
to check the other stages, using a common name for the top condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel ProperIteration NoNewReals TreePoset

variable {M : CTM.{u}} {I : ZFSet.{u}}

/-- The tree stages use a single auxiliary model. The other stages can
use either of the two local criteria. -/
theorem fusion_mix (A : CSIterSpec M (aleph2In M.carrier)) (hI : I ∈ M.carrier)
    (ha : ∀ i ∈ aleph2In M.carrier, ∀ P L, A.stageQone i P L = ∅) :
    let S := mix A (smallTreeSpec M) hI
    CSIterAllProper M S →
    (∀ {o}, TopName S o → ∀ i (hi : i ∈ aleph2In M.carrier), i ∈ I →
      (∀ G (hG : IsGeneric (before S hi) G), ChainMasters ((csIterStageQ M S hi).eval hG)) ∧
        ∀ θ K, ExtendsAt S o θ K hi) → ∃ o, FusionIter S o := by
  intro S hp hs
  have ht : TopName S (ZFSet.prod (aleph2In M.carrier) {∅}) := by
    refine .constant (empty_mem _) fun i hi ↦ ?_
    rw [csIterStageQ_Qone]
    by_cases h : i ∈ I
    · simp only [S, mix, ite_eq_left h, ha i hi]
    simp only [S, mix, ite_eq_right h]
    change check ∅ ∅ = (∅ : ZFSet.{u})
    ext x
    simp [mem_check]
  obtain ⟨o, ho, hm⟩ := exists_table ht
  have hstage (i) (hi : i ∈ aleph2In M.carrier) :
      (∀ G (hG : IsGeneric (before S hi) G),
        ChainMastersWith ((csIterStageQ M S hi).eval hG) (StageParameters (before S hi) o i G)) ∧
      ∀ θ K, ExtendsAt S o θ K hi := by
    by_cases h : i ∈ I
    · have hv := hs ho i hi h
      exact ⟨fun G hG ↦ ChainMasters.withParams (hv.1 G hG), hv.2⟩
    have h1 (G) (hG : IsGeneric (before S hi) G) := aleph1_stage hp _ hG
    have hc (G) (hG : IsGeneric (before S hi) G) :
        (csIterStageQ M S hi).eval hG = codedPoset (M.extend _ hG).carrier := by
      have he := mix_of_notMem hI (supplies_smallTree M) hi h hG
      rwa [← h1 G hG, codedAt_aleph1] at he
    have ha := parameters (trans aleph2In_mem hi) rfl h1 hc
    exact ⟨ha.masters (hm i hi), fun _ _ ↦ .inl (ExtendsFiltersWith.single
      (extendsFiltersOf ho hi hp (ha.common (hm i hi) h1)))⟩
  have hc : ChainIter S o := ⟨ho, hp, fun i hi ↦ (hstage i hi).1⟩
  exact ⟨o, hc.fusion_of_steps fun i hi ↦ (hstage i hi).2⟩

end TopologyByExample.Forcing.PartitionForcing.SmallTrees
