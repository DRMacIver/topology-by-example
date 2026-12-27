/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Order
public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Forcing.Boolean.Equality

/-!
# One ground name for all quotients of a complete embedding

The quotient is a suborder of the original forcing. Checks of all original
conditions fit into the same full pool of names for subsets of a fixed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- A ground name for the quotient forcing of `Q` by the image of `P`. -/
def quotientName : ForcedPosetData M P where
  B := subCheckPool P (ZFSet.sUnion Q.P)
  qP := P.relationName Q.P i.reductions
  qLe := P.relationName Q.le i.orderReductions
  qOne := check P.one Q.one
  B_mem := subCheckPool_mem P (sUnion_mem Q.P_mem)
  Q_P_mem := P.relationName_mem Q.P_mem i.reductions_mem
  Q_le_mem := P.relationName_mem Q.le_mem i.orderReductions_mem
  Q_one_mem := check_mem P.one_mem Q.one_mem
  B_names := fun _ ↦ isName_of_mem_subCheckPool P (sUnion_mem Q.P_mem)
  Q_P_name := P.isName_relationName _ _
  Q_le_name := P.isName_relationName _ _
  Q_one_name := isName_check P.one_mem_P _
  Q_one_mem_B := P.check_mem_subCheckPool Q.P_mem Q.one_mem_P
  evalPoset := fun h ↦ ⟨i.quotient h, (ForcingPoset.val_relationName h _ _).symm,
    (i.val_orderReductions h).symm, (val_check h.one_mem _).symm⟩
  B_full := by
    intro r hr σ hσ hn hf
    refine exists_subCheckPool_eq M P (sUnion_mem Q.P_mem) hr hσ hn fun G h hg ↦ ?_
    have hv := (truth_mem h hσ (P.relationName_mem Q.P_mem i.reductions_mem) hn
      (P.isName_relationName _ _)).mpr ⟨r, hg, hf⟩
    rw [ForcingPoset.val_relationName h] at hv
    have hq := ((i.mem_quotientSet h).mp hv).1
    exact fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨_, hq, hx⟩

/-- The name evaluates to the original quotient, including its order and top. -/
theorem quotientName_eval : i.quotientName.eval hG = i.quotient hG :=
  ForcingPoset.ext_fields ((i.quotientName.eval_P hG).trans (ForcingPoset.val_relationName hG _ _))
    ((i.quotientName.eval_le hG).trans (i.val_orderReductions hG))
    ((i.quotientName.eval_one hG).trans (val_check hG.one_mem _))

theorem check_mem_quotientPool {q : ZFSet.{u}} (hq : q ∈ Q.P) :
    check P.one q ∈ i.quotientName.B :=
  P.check_mem_subCheckPool Q.P_mem hq

/-- A reduction witnesses that the old condition survives in the named quotient. -/
theorem pair_check_mem {p q : ZFSet.{u}} (hr : i.Reduces p q) :
    ZFSet.pair p (check P.one q) ∈ twoStepP M P i.quotientName := by
  refine mem_twoStepP.mpr ⟨hr.1, i.check_mem_quotientPool hr.mem,
    (forcesMem_iff_forall_generic M P hr.1 (check_mem P.one_mem (trans Q.P_mem hr.mem))
      i.quotientName.Q_P_mem (isName_check P.one_mem_P q) i.quotientName.Q_P_name).mpr
        fun G h hg ↦ ?_⟩
  rw [val_check h.one_mem, ← i.quotientName.eval_P h, i.quotientName_eval h]
  exact (i.mem_quotientSet_iff_reduces h).mpr ⟨p, hg, hr⟩

end TopologyByExample.Forcing.CompleteEmbedding
