/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Bounds
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ExactCertificate
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SupplyStage
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countable cofinality of the open splitting number (TBE-OP-11792)

Starting from a countable transitive model, take a finite-support iteration
of length ω₁. The first stage adds binary sequences in columns. At later stages,
the reads of countable tables determine which labels are active at a real.
The associated products supply the open sets for the upper bound.

Restricting to the columns and labels of a row gives a complete suborder.
The key successor step uses a column absent from a given countable table.
Changes confined to that column show that the restricted extension contains
enough reals carrying all the labels of the row. In the final order the same
restrictions and single-digit changes give the lower bound at ℵω.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology

open Forcing Forcing.TransitiveModel SplitModel SplitCopy

/-- The two bounds hold in the same countable transitive model. -/
theorem openSplittingModel (M : CTM.{u}) : ∃ N : CTM.{u}, HasSplitModel N.carrier := by
  refine model_of_supply M ?_
  intro D J k hk K β _ hn hβ hf G hg hg₀
  exact SplitCopy.System.supply J hk K hβ hn
    (SplitCopy.System.full_cut J K hβ (hf β (ZFSet.mem_insert _ _))) hg hg₀

/-- Brian–Dow 6.3. It is consistent that the open splitting number on the real
line has countable cofinality. -/
def tbeOp11792Consistent : ConsistentWithZFC OpenSplittingCountableCofinality :=
  Exact.certificate (openSplittingModel (Classical.choice exists_ctm))

/-- ZFC cannot refute the closed sentence used in the certificate. -/
theorem tbeOp11792_not_refutable :
    ¬ Provable zfcTheory (.not tbeOp11792Consistent.sentence) :=
  tbeOp11792Consistent.not_provable_not

assert_standard_axioms tbeOp11792_not_refutable
assert_standard_axioms openSplittingModel
assert_standard_axioms tbeOp11792Consistent

end TopologyByExample.OpenProblems.CondensedTopology
