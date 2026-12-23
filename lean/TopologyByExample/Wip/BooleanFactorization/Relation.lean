/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanQuotient.Trace
public import TopologyByExample.Forcing.Examples.PFADefs

/-!
# Names of sections read by a generic

A relation in the ground gives a single name for the set of labels associated
to members of the generic. For a set of possible conditions from the ground,
checks of its members fit into the usual full pool.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
  {X R q : ZFSet.{u}}

/-- A name for all labels related by `R` to a member of the generic filter. -/
def relationName (X R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ ∃ x ∈ X, τ = check P.one x ∧ ZFSet.pair p x ∈ R)
    (dom (check P.one X)) P.P

theorem relationName_mem (hX : X ∈ M) (hR : R ∈ M) : P.relationName X R ∈ M :=
  pairSep_mem (P := fun τ p ↦ ∃ x ∈ X, τ = check P.one x ∧ ZFSet.pair p x ∈ R)
    (DefinablePred.bex_const trans hX
      ((definable2_check P.one_mem).and
        (Delta0Pred.pair_mem_const trans nonempty hR 2 0).toDefinable))
    (dom_mem (check_mem P.one_mem hX)) P.P_mem

theorem isName_relationName (X R : ZFSet.{u}) : IsName P.P (P.relationName X R) := by
  refine isName_iff.mpr fun _ hz ↦ ?_
  obtain ⟨_, -, p, hp, rfl, x, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨_, p, rfl, hp, isName_check P.one_mem_P x⟩

variable {P}

theorem val_relationName {G : Set ZFSet.{u}} (hG : IsGeneric P G) (X R : ZFSet.{u}) :
    val G (P.relationName X R) = P.readRelation G X R := by
  ext x
  rw [mem_val, mem_readRelation hG.subset]
  constructor
  · rintro ⟨τ, p, h, hp, rfl⟩
    obtain ⟨τ', -, p', -, he, x, hx, hτ, hR⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [hτ, val_check hG.one_mem]
    exact ⟨hx, p, hp, hR⟩
  · rintro ⟨hx, p, hp, hR⟩
    exact ⟨_, p, ZFSet.mem_pairSep.mpr ⟨_, mem_dom_check_iff.mpr ⟨x, hx, rfl⟩,
      p, hG.subset hp, rfl, x, hx, rfl, hR⟩, hp, val_check hG.one_mem x⟩

theorem check_mem_subCheckPool (P : ForcingPoset M) (hX : X ∈ M) (hq : q ∈ X) :
    check P.one q ∈ subCheckPool P (ZFSet.sUnion X) := by
  refine (mem_powersetIn (prod_mem (dom_mem (check_mem P.one_mem (sUnion_mem hX)))
    P.P_mem)).mpr ⟨check_mem P.one_mem (trans hX hq), fun _ h ↦ ?_⟩
  obtain ⟨x, hx, rfl⟩ := mem_check.mp h
  exact ZFSet.pair_mem_prod.mpr
    ⟨mem_dom_check_iff.mpr ⟨x, ZFSet.mem_sUnion.mpr ⟨q, hq, hx⟩, rfl⟩, P.one_mem_P⟩

end TopologyByExample.Forcing.ForcingPoset
