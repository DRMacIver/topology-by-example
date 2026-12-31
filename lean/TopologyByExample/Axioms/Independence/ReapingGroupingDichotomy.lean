/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReapingDichotomy.Bridge
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.Forcing.Principles.Miller
public import TopologyByExample.Theorems.ReapingGroupingDichotomy
import TopologyByExample.Forcing.ReapingDichotomy.Ground
import TopologyByExample.Forcing.ReapingDichotomy.Grouping
import TopologyByExample.Forcing.ReapingDichotomy.Model

/-!
# Consistency of reaping, grouping and the P-ideal dichotomy

Starting with a supercompact cardinal, obtain a proper forcing axiom
preserving one P-point from a model of CH. Its base gives reaping. Miller
forcing and the P-ideal order both preserve it, giving the other two
principles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open CoverGames

/-- Reaping, grouping and the P-ideal dichotomy as a single sentence. -/
@[expose] def reapingGroupingDichotomySentence : ZFFormula :=
  .and MillerReapingIn.exists_sentence.choose
    (.and MillerGroupingIn.exists_sentence.choose PIdealDichotomyIn.exists_sentence.choose)

theorem isSentence_reapingGroupingDichotomySentence :
    reapingGroupingDichotomySentence.IsSentence := by
  change max _ (max _ _) = 0
  rw [MillerReapingIn.exists_sentence.choose_spec.1, MillerGroupingIn.exists_sentence.choose_spec.1,
    PIdealDichotomyIn.exists_sentence.choose_spec.1]
  rfl

theorem reapingGroupingDichotomySentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N reapingGroupingDichotomySentence ↔
      MillerReapingIn N ∧ MillerGroupingIn N ∧ PIdealDichotomyIn N :=
  and_congr (MillerReapingIn.exists_sentence.choose_spec.2 N)
    (and_congr (MillerGroupingIn.exists_sentence.choose_spec.2 N)
      (PIdealDichotomyIn.exists_sentence.choose_spec.2 N))

theorem reapingGroupingDichotomySentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) reapingGroupingDichotomySentence ↔
      ReapingGroupingDichotomy.{0} :=
  (reapingGroupingDichotomySentence_iff Set.univ).trans (and_congr MillerReapingIn.univ_iff
    (and_congr MillerGroupingIn.univ_iff PIdealDichotomyIn.univ_iff))

/-- Relative to a countable transitive model with a supercompact cardinal,
there is one satisfying all three principles. -/
theorem exists_ctm_reapingGroupingDichotomy (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) :
    ∃ N : CTM.{u}, MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      PIdealDichotomyIn N.carrier := by
  obtain ⟨N, _, hr, ha⟩ := exists_ctm_reaping_properPPoint M hSC
  exact ⟨N, hr, ha.grouping, ha.dichotomy⟩

/-- The joint principle is consistent relative to a supercompact cardinal. -/
def reapingGroupingDichotomyConsistent :
    ConsistentRelativeToSupercompact ReapingGroupingDichotomy.{0} where
  sentence := reapingGroupingDichotomySentence
  isSentence := isSentence_reapingGroupingDichotomySentence
  faithful := reapingGroupingDichotomySentence_univ_iff
  model := fun M _ hSC ↦
    let ⟨N, h⟩ := exists_ctm_reapingGroupingDichotomy M hSC
    ⟨N, (reapingGroupingDichotomySentence_iff N.carrier).mpr h⟩

end TopologyByExample.Forcing
