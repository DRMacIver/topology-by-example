/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConditionalBasesAleph
public import TopologyByExample.Axioms.Independence.CH

/-!
# Failure of the successor-of-continuum threshold under CH

This is a block variant of the argument of J. López-Abad and S. Todorcevic,
*Positional graphs and conditional structure of weakly null sequences*, §§4–5.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Positional


open Cardinal PorterWoodsMonkSetTheory
open scoped Cardinal

/-- TBE-OP-0972, negative consistency direction. Under CH the index order has type ω₂. -/
theorem op0972 (ch : Cardinal.continuum.{0} = ℵ₁) :
    ¬ BanachWeaklyNullUnconditionalSubsequenceThresholdLeSuccContinuum := by
  intro h
  have eq : Order.succ Cardinal.continuum.{0} = aleph 2 := by
    rw [ch, succ_aleph, one_add_one_eq_two]
  apply op0371
  intro E _ _ _ I _ _ card small
  apply h E I (card.trans eq.symm)
  intro i
  exact Order.le_of_lt_succ ((small i).trans_eq eq.symm)

/-- The certified countable transitive model of the exact CH hypothesis in TBE-OP-0972. -/
def chCertificate : Forcing.ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  Forcing.chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.Positional

