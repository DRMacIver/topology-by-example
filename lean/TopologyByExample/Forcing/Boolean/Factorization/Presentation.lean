/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Event
public import TopologyByExample.Forcing.Boolean.Factorization.Refinement
public import TopologyByExample.Forcing.Boolean.Quotient.Generic

/-!
# Presentations of a quotient by any full pool of names

An iteration using any name that evaluates to the required quotient admits
the same comparison on pairs. The chosen pool enters only through its
fullness property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}

/-- A second-stage name that evaluates to exactly the quotient in every fibre. -/
structure PresentsQuotient (i : CompleteEmbedding P Q) (D : ForcedPosetData M P) : Prop where
  /-- The order, carrier and top agree for each generic. -/
  eval : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric P G), D.eval hG = i.quotient hG

variable (i : CompleteEmbedding P Q) {D : ForcedPosetData M P}

/-- Test the Boolean event using the two coordinates of the generic. -/
theorem point_factorPair {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    {p σ : ZFSet.{u}} (hs : ZFSet.pair p σ ∈ twoStepP M P D) :
    hH.point (i.factorValue (ZFSet.pair p σ)) ↔
      p ∈ i.preimage H ∧ val (i.preimage H) σ ∈ H :=
  i.point_factorValue hH (trans D.B_mem (mem_twoStepP.mp hs).2.1)
    (D.B_names _ (mem_twoStepP.mp hs).2.1)

namespace PresentsQuotient

variable {i} (h : i.PresentsQuotient D) {s p q : ZFSet.{u}}

include h

theorem generic {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    IsGeneric (D.eval (i.preimage_isGeneric hH)) H := by
  rw [h.eval]
  exact i.quotient_isGeneric hH

theorem positive (hs : s ∈ (twoStepPoset M P D).P) : i.factorCode s ∈ Q.positive := by
  obtain ⟨p, σ, rfl⟩ := TwoStep.pair_of_mem hs
  obtain ⟨G, hG, hp⟩ := exists_generic M P (mem_twoStepP.mp hs).1
  have hσ := TwoStep.eval_mem hG hs hp
  rw [h.eval] at hσ
  obtain ⟨H, hH, he, hv⟩ := (i.mem_quotient_iff_exists hG).mp hσ
  have ht := (i.point_factorPair hH hs).mpr (by rw [he]; exact ⟨hp, hv⟩)
  obtain ⟨w, hw, hwc⟩ := (hH.point_apply _).mp ht
  refine Q.mem_positive.mpr ⟨_, (i.factorValue _).property, fun hb ↦ ?_, rfl⟩
  rw [hb, Q.openCode_bot] at hwc
  exact ZFSet.notMem_empty w hwc

theorem factorValue_first (hp : p ∈ P.P) :
    i.factorValue (ZFSet.pair p D.qOne) = Q.atCondition (i.apply_mem_P hp) := by
  refine eq_of_point fun H hH ↦ ?_
  have hG := i.preimage_isGeneric hH
  rw [i.point_factorPair hH (pair_one_mem_twoStepP hp),
    hH.point_atCondition (i.apply_mem_P hp), ← D.eval_one hG, h.eval]
  exact ⟨fun h' ↦ h'.1.2, fun hx ↦ ⟨⟨hp, hx⟩, hH.one_mem⟩⟩

theorem factorCode_first (hp : p ∈ P.P) :
    i.factorCode (ZFSet.pair p D.qOne) = Q.basicOpen (apply i.fn p) := by
  rw [factorCode, h.factorValue_first hp, basicOpen_eq (i.apply_mem_P hp)]
  rfl

/-- Choose a pair with a prescribed old second coordinate on the whole cone. -/
theorem pair_of_reduction (hr : i.Reduces p q) :
    ∃ τ, ZFSet.pair p τ ∈ twoStepP M P D ∧
      ∀ G, IsGeneric P G → p ∈ G → val G τ = q := by
  have hm := check_mem P.one_mem (trans Q.P_mem hr.mem)
  have hn := isName_check P.one_mem_P q
  have hf : ForcesMem P p (check P.one q) D.qP := by
    refine (forcesMem_iff_forall_generic M P hr.1 hm D.Q_P_mem hn D.Q_P_name).mpr
      fun G hG hp ↦ ?_
    rw [val_check hG.one_mem, ← D.eval_P hG, h.eval]
    exact (i.mem_quotientSet_iff_reduces hG).mpr ⟨p, hp, hr⟩
  obtain ⟨τ, ht, he⟩ := TwoStep.pool_pair (D := D) hr.1 hm hn hf
  exact ⟨τ, ht, fun G hG hp ↦ (he G hG hp).trans (val_check hG.one_mem q)⟩

end PresentsQuotient

end TopologyByExample.Forcing.CompleteEmbedding
