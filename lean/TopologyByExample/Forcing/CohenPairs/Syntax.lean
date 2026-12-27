/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenPairs.Pairs
import all TopologyByExample.Forcing.Bridge.MeagreCoveringSyntax
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.Cohen.Gaps
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# A closed sentence for the property of pairs of rows

Bind the finite binary strings, ω and ω₁. All the row and string tests are
bounded. The remaining quantifiers concern the array, the dense relation
and the countable exceptional set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.CohenPairs

open PureDelta0 SparseAgreementIn CichonSyntax

private theorem valid_def (w I E : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦ Valid (ρ w) (ρ I) (ρ E)) :=
  ball I (ball (w + 1) (ball (w + 2) (ball (w + 3)
    ((rnd_pureDelta0_pairPairMem 3 2 1 (E + 4)).imp
      ((rnd_pureDelta0_pairPairMem 3 2 0 (E + 4)).imp (eq 1 0))))))

private theorem dense_def (S R : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦ DenseRelation (ρ S) (ρ R)) :=
  ball S (ball (S + 1) (bex (S + 2) (bex (S + 3)
    ((subset 3 1).and ((subset 2 0).and (pair_mem 1 0 (R + 4)))))))

private theorem hit_def (w S R E i j : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦ Hit (ρ w) (ρ S) (ρ R) (ρ E) (ρ i) (ρ j)) :=
  bex S (bex (S + 1) ((pair_mem 1 0 (R + 2)).and
    ((writes_def (w + 2) (E + 2) (i + 2) 1).and
      (writes_def (w + 2) (E + 2) (j + 2) 0))))

private theorem allPairs_def (w I S R E C : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦ AllPairs (ρ w) (ρ I) (ρ S) (ρ R) (ρ E) (ρ C)) :=
  ball I (ball (I + 1) ((mem 1 (C + 2)).not.imp ((mem 0 (C + 2)).not.imp
    ((eq 1 0).not.imp (hit_def (w + 2) (S + 2) (R + 2) (E + 2) 1 0)))))

private def Statement : Body := fun M w I _ S ↦
  ∃ E ∈ M, Valid w I E ∧ ∀ R ∈ M, DenseRelation S R →
    ∃ C ∈ M, HasInjectionIn M C w ∧ AllPairs w I S R E C

private theorem statement_def : Expressible Statement :=
  PureFormula.ex ((valid_def 5 4 0).toPureFormula.and
    (PureFormula.all ((dense_def 2 0).toPureFormula.imp
      (PureFormula.ex ((FormulaMeta.pf_hasInjectionIn 0 7).and
        (allPairs_def 7 6 3 1 2 0).toPureFormula)))))

/-- A sentence expressing the existence of the array on every transitive model. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ HypothesisIn M) :=
  closed statement_def HypothesisIn (fun _ ↦ Iff.rfl)

end TopologyByExample.Forcing.CohenPairs
