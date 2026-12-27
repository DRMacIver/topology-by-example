/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Equality
public import TopologyByExample.Forcing.Boolean.Factorization.Relation
public import TopologyByExample.Forcing.Boolean.Label.Evaluation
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

/-!
# Compiling a Boolean stage into a named iteration

The order is a name for a subset of a ground set of pairs. Use the
standard pool for subsets of the union of the label set, so that names
with different labels on different pieces are also available.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {p r x : ZFSet.{u}}
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- A uniform name for the whole second poset with a full pool. -/
def name : ForcedPosetData M P where
  B := subCheckPool P (ZFSet.sUnion L.X)
  qP := check P.one L.X
  qLe := P.relationName (ZFSet.prod L.X L.X) F.table
  qOne := check P.one L.one
  B_mem := subCheckPool_mem P (sUnion_mem L.mem)
  Q_P_mem := check_mem P.one_mem L.mem
  Q_le_mem := P.relationName_mem (prod_mem L.mem L.mem) F.table_mem
  Q_one_mem := check_mem P.one_mem (trans L.mem L.one_mem)
  B_names := fun _ => isName_of_mem_subCheckPool P (sUnion_mem L.mem)
  Q_P_name := isName_check P.one_mem_P _
  Q_le_name := P.isName_relationName _ _
  Q_one_name := isName_check P.one_mem_P _
  Q_one_mem_B := P.check_mem_subCheckPool L.mem L.one_mem
  evalPoset := fun h => ⟨F.eval h, (val_check h.one_mem _).symm,
    (ForcingPoset.val_relationName h _ _).symm, (val_check h.one_mem _).symm⟩
  B_full := by
    intro r hr σ hσ hn hf
    refine exists_subCheckPool_eq M P (sUnion_mem L.mem) hr hσ hn fun G h hg => ?_
    have hv := (truth_mem h hσ (check_mem P.one_mem L.mem) hn
      (isName_check P.one_mem_P _)).mpr ⟨r, hg, hf⟩
    rw [val_check h.one_mem] at hv
    exact fun _ hx => ZFSet.mem_sUnion.mpr ⟨_, hv, hx⟩

theorem name_eval : F.name.eval hG = F.eval hG :=
  ForcingPoset.ext_fields ((F.name.eval_P hG).trans (val_check hG.one_mem _))
    ((F.name.eval_le hG).trans (ForcingPoset.val_relationName hG _ _))
    ((F.name.eval_one hG).trans (val_check hG.one_mem _))

theorem pair_check (hp : p ∈ P.P) (hx : x ∈ L.X) :
    ZFSet.pair p (check P.one x) ∈ twoStepP M P F.name := by
  refine mem_twoStepP.mpr ⟨hp, P.check_mem_subCheckPool L.mem hx,
    (forcesMem_iff_forall_generic M P hp (check_mem P.one_mem (trans L.mem hx))
      F.name.Q_P_mem (isName_check P.one_mem_P _) F.name.Q_P_name).mpr ?_⟩
  intro G h _
  rw [val_check h.one_mem, ← F.name.eval_P h, F.name_eval h]
  exact hx

end BooleanStage

end TopologyByExample.Forcing
