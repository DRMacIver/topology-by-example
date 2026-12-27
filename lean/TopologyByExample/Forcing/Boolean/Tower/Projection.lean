/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Canonical
public import TopologyByExample.Forcing.Boolean.Tower.Decode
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
# A coded projection in the intermediate model

The extension contains the evaluation graph on the set of labels.
Filtering it by membership in the given carrier and adding defaults
therefore gives a projection belonging to the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace OrderNames

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (A : OrderNames P)
  {G : Set ZFSet.{u}} (hg : IsGeneric P G)

variable (Q : ForcingPoset (M.extend P hg).carrier) {x y q : ZFSet.{u}}

theorem decode_definable :
    Definable2 (M.extend P hg).carrier (fun x y => y = A.decode hg Q x) := by
  obtain ⟨E, he, hn, hv⟩ := exists_evalGraph_name P A.labels.mem
  have hm : val G E ∈ (M.extend P hg).carrier := ⟨E, he, hn, rfl⟩
  have pair {a b : ZFSet.{u}} :
      ZFSet.pair a b ∈ val G E ↔ a ∈ A.labels.X ∧ b = val G a := by
    rw [hv hg.one_mem]
    constructor
    · rintro ⟨c, hc, _, h⟩
      obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp h
      exact ⟨hc, he⟩
    · rintro ⟨ha, rfl⟩
      exact ⟨a, ha, A.label_name ha, rfl⟩
  have pos := (Delta0Pred.pair_mem_const trans nonempty hm 0 1).and
    (Delta0Pred.mem_const Q.P_mem 1)
  have neg := (Delta0Pred.bex_const trans Q.P_mem
    (Delta0Pred.pair_mem_const trans nonempty hm 1 0)).not.and (Delta0Pred.eq_const Q.one_mem 1)
  refine (pos.or neg).toDefinable.of_iff fun ρ _ => ?_
  change ((ZFSet.pair (ρ 0) (ρ 1) ∈ val G E ∧ ρ 1 ∈ Q.P) ∨
    (¬ ∃ q ∈ Q.P, ZFSet.pair (ρ 0) q ∈ val G E) ∧ ρ 1 = Q.one) ↔ ρ 1 = A.decode hg Q (ρ 0)
  have heq : (∃ q ∈ Q.P, ZFSet.pair (ρ 0) q ∈ val G E) ↔
      ρ 0 ∈ A.labels.X ∧ val G (ρ 0) ∈ Q.P := by
    simp only [pair]
    exact ⟨fun ⟨_, hq, ha, hy⟩ => ⟨ha, hy ▸ hq⟩, fun h => ⟨_, h.2, h.1, rfl⟩⟩
  rw [heq, pair, decode]
  split
  next h =>
    simp only [h.1, true_and, h.2, not_true, false_and, or_false]
    exact ⟨And.left, fun hy => ⟨hy, hy.symm ▸ h.2⟩⟩
  next h =>
    have no : ¬ ((ρ 0 ∈ A.labels.X ∧ ρ 1 = val G (ρ 0)) ∧ ρ 1 ∈ Q.P) :=
      fun k => h ⟨k.1.1, k.1.2 ▸ k.2⟩
    exact (or_iff_right no).trans (and_iff_right h)

namespace Presents

variable {A hg Q} (h : A.Presents hg Q)

include h in
theorem denseMap : CompleteEmbedding.DenseMap (A.stage.eval hg) Q (A.decode hg Q) where
  definable := A.decode_definable hg Q
  maps x _ := A.decode_mem hg Q x
  one := h.decode_one
  mono e := (h.le_iff e.mem_left e.mem_right).mp e
  compatible := by
    rintro x hx y hy ⟨q, hq, hqx, hqy⟩
    obtain ⟨z, hz, rfl⟩ := h.onto hq
    exact ⟨z, hz, (h.le_iff hz hx).mpr hqx, (h.le_iff hz hy).mpr hqy⟩
  dense := by
    intro q hq
    obtain ⟨x, hx, rfl⟩ := h.onto hq
    exact ⟨x, hx, .refl hq⟩

/-- The projection in the actual intermediate model. -/
def projection : CompleteEmbedding (A.stage.eval hg) Q := h.denseMap.embedding

theorem projection_dense : h.projection.Dense := h.denseMap.embedding_dense

theorem projection_apply (hx : x ∈ A.labels.X) :
    apply h.projection.fn x = A.decode hg Q x := h.denseMap.apply_graph hx

end Presents

/-- Every forcing in an extension has a ground stage presenting it at that point. -/
theorem exists_stage :
    ∃ (L : GroundLabels M.carrier) (F : BooleanStage P L),
      ∃ i : CompleteEmbedding (F.eval hg) Q, i.Dense ∧
        ∀ q ∈ Q.P, ∃ x ∈ L.X, apply i.fn x = q := by
  obtain ⟨A, ha⟩ := exists_presentation hg Q
  refine ⟨_, A.stage, ha.projection, ha.projection_dense, fun q hq => ?_⟩
  obtain ⟨x, hx, h⟩ := ha.onto hq
  exact ⟨x, hx, (ha.projection_apply hx).trans h⟩

end OrderNames

end TopologyByExample.Forcing
