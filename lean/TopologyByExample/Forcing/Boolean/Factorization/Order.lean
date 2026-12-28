/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Relation
public import TopologyByExample.Forcing.Boolean.Quotient.Poset

/-!
# A ground relation for the quotient order

An ordered pair of `Q` survives just when its stronger endpoint survives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}
  (i : CompleteEmbedding P Q)

/-- Pairs of `Q` whose stronger endpoint is reduced by the indicated condition. -/
def orderReductions : ZFSet.{u} :=
  ZFSet.pairSep (fun p t ↦ ∃ q ∈ Q.P, ∃ r ∈ Q.P, t = ZFSet.pair q r ∧ i.Reduces p q)
    P.P Q.le

theorem orderReductions_mem : i.orderReductions ∈ M := by
  have hd : Definable2 M (fun p t ↦ ∃ q ∈ Q.P, ∃ r ∈ Q.P,
      t = ZFSet.pair q r ∧ i.Reduces p q) :=
    (Delta0Pred.bex_const trans Q.P_mem (Delta0Pred.bex_const trans Q.P_mem
      ((Delta0Pred.isPair trans nonempty 1 0 3).and (i.delta0_reduces 2 1)))).toDefinable
  exact pairSep_mem hd P.P_mem Q.le_mem

theorem mem_orderReductions {p q r : ZFSet.{u}} :
    ZFSet.pair p (ZFSet.pair q r) ∈ i.orderReductions ↔ Q.Le q r ∧ i.Reduces p q := by
  constructor
  · intro h
    obtain ⟨p', -, t, ht, he, q', -, r', -, rfl, hr⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨ht, hr⟩
  · rintro ⟨hl, hr⟩
    exact ZFSet.mem_pairSep.mpr ⟨p, hr.1, _, hl, rfl, q, hl.mem_left, r,
      hl.mem_right, rfl, hr⟩

end Ground

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

theorem val_orderReductions :
    val G (P.relationName Q.le i.orderReductions) = (i.quotient hG).le := by
  ext t
  rw [ForcingPoset.val_relationName hG, ForcingPoset.mem_readRelation hG.subset]
  constructor
  · rintro ⟨ht, p, hp, hr⟩
    obtain ⟨q, -, r, -, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset ht)
    exact (i.quotient_le_iff hG).mpr ⟨(i.mem_quotientSet_iff_reduces hG).mpr
      ⟨p, hp, ((i.mem_orderReductions).mp hr).2⟩, ht⟩
  · intro ht
    obtain ⟨q, -, r, -, rfl⟩ := ZFSet.mem_prod.mp ((i.quotient hG).le_subset ht)
    obtain ⟨hq, hl⟩ := (i.quotient_le_iff hG).mp ht
    obtain ⟨p, hp, hr⟩ := (i.mem_quotientSet_iff_reduces hG).mp hq
    exact ⟨hl, p, hp, i.mem_orderReductions.mpr ⟨hl, hr⟩⟩

end TopologyByExample.Forcing.CompleteEmbedding
