/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Descent
public import TopologyByExample.Forcing.LadderRows.Souslin
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A lower bound criterion for keeping guides

Suppose every directed set internal to the ground model, consisting of conditions in a given
submodel and meeting its dense sets, has a lower bound. The descent along a guide generates
such a set. A lower bound then forces that the generic filter works for the guide. In particular
the ladder forcing keeps guides at all heights outside the ladder index set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight LadderPoset
open RandomGuess (Has)
open PartitionPromise (Widths Guide)

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {b v s D : ℕ → ZFSet.{u}}
  {A B E K L N W e θ δ : ZFSet.{u}}

/-- Every internal directed set of conditions in the submodel meeting its dense sets admits a
lower bound. -/
@[expose] def HasLower (Q : ForcingPoset M.carrier) (N : ZFSet.{u}) : Prop :=
  ∀ U ∈ M.carrier, U ⊆ Q.P ∩ N →
    (∀ a ∈ U, ∀ b ∈ U, ∃ c ∈ U, Q.Le c a ∧ Q.Le c b) →
    (∀ d ∈ N, d ⊆ Q.P → Q.IsDense d → ∃ a ∈ U, a ∈ d) →
    ∃ q, ∀ a ∈ U, Q.Le q a

/-- The conditions given by a descent generate a directed set meeting all the dense sets.
A lower bound for it bounds the whole descent. -/
theorem Descent.lower (h : Descent Q A B W N b v e s D) (hm : Model M.carrier θ N)
    (hS : finSeqs A ∈ N) (hen : IsSurjection ZFSet.omega (ZFSet.prod N ZFSet.omega) e)
    (hl : HasLower Q N) : ∃ q, ∀ i, Q.Le q (s i) := by
  obtain ⟨R, hR, hr⟩ := h.range
  let U := ZFSet.sep (fun r ↦ ∃ t ∈ R, Q.Le t r) (Q.P ∩ N)
  have hU : U ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [definable_le Q]) (inter_mem Q.P_mem hm.elem.1)
  have hmem (i) : s i ∈ U := ZFSet.mem_sep.mpr
    ⟨ZFSet.mem_inter.mpr ⟨h.cond i, h.inside i⟩, _, (hr _).mpr ⟨i, rfl⟩, Q.le_refl _ (h.cond i)⟩
  have desc {i j : ℕ} (hij : i ≤ j) : Q.Le (s j) (s i) := by
    induction hij with
    | refl => exact Q.le_refl _ (h.cond i)
    | step _ ih => exact (h.le _).trans ih
  have dir (a) (ha : a ∈ U) (c) (hc : c ∈ U) : ∃ t ∈ U, Q.Le t a ∧ Q.Le t c := by
    obtain ⟨_, ha', ha⟩ := (ZFSet.mem_sep.mp ha).2
    obtain ⟨_, hc', hc⟩ := (ZFSet.mem_sep.mp hc).2
    obtain ⟨i, rfl⟩ := (hr _).mp ha'
    obtain ⟨j, rfl⟩ := (hr _).mp hc'
    exact ⟨_, hmem (max i j), (desc (le_max_left _ _)).trans ha,
      (desc (le_max_right _ _)).trans hc⟩
  obtain ⟨q, hq⟩ := hl U hU ZFSet.sep_subset dir fun d hd _ hdense ↦ by
    obtain ⟨i, hi⟩ := Refines.fulfils h.step hen (Model.prod_mem hm hd hS)
    obtain ⟨_, r, hrN, hle, hd'⟩ := hi.dense fun t ht u hu ↦ by
      obtain ⟨t', ht', hle⟩ := hdense t ht
      exact ⟨t', hle.mem_left, u, hu, hle, fun _ h ↦ h, ZFSet.pair_mem_prod.mpr ⟨ht', hu⟩⟩
    exact ⟨r, ZFSet.mem_sep.mpr ⟨ZFSet.mem_inter.mpr ⟨hle.mem_right, hrN⟩, _,
      (hr _).mpr ⟨_, rfl⟩, hle⟩, (ZFSet.pair_mem_prod.mp hd').1⟩
  exact ⟨q, fun i ↦ hq _ (hmem i)⟩

/-- The local lower bound criterion. -/
theorem keepsFor_of_lower (hW : Widths M.carrier A B K W) (hm : Model M.carrier θ N)
    (hIn : InN N A B K W) (hQ : Has N Q)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ)
    (hl : HasLower Q N) : KeepsFor Q A W N := by
  intro b v g p hp hpN i hi Y hY hName Ψ hΨ hI hc
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨P, h0, hP, hpowP, hpr, hprop⟩ := exists_zero_projection hm hQ hpow
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hm.elem.1 omega_mem) omega_mem
    (ZFSet.pair_mem_prod.mpr ⟨hpN, zfNat_mem_omega 0⟩)
    (isCountableIn_prod hm.elem.1 omega_mem hm.elem.2.1 isCountableIn_omega)
  have hD := tab_of_name hW hName
  obtain ⟨hEt, hr, hf⟩ := reads_zero h0 hD hI hc
  obtain ⟨s, D, rfl, rfl, h⟩ := Descent.exists_descent hW hm hIn hP hQ h0 hpowP hpr g hprop he hen
    hp hpN hY hD (Model.prod_mem hm hP.carrier hΨ) hEt hr hf
  obtain ⟨q, hq⟩ := h.lower hm hIn.seqs hen hl
  refine ⟨q, hq 0, fun G hG hqG ↦ ?_⟩
  have H : Thread Q A B W N b v e G s D :=
    ⟨fun i ↦ hG.upward hqG (h.cond i) (hq i), h.table, h.step⟩
  have hS := hm.trans hIn.seqs
  have hmem (i) := hm.trans (h.mem i)
  exact (H.works hG hS hW.values hmem g hen).keepsAt hm hQ hIn hW g hY hD
    fun n _ hw _ ↦ H.free hG hS hW.values hmem g 0 n hw

/-- The ladder order keeps guides at every height outside the ladder index set. -/
theorem keepsAtHeight_ladder (hW : Widths M.carrier A B K W) (S : System M.carrier E L)
    (hδ : δ ∉ E) :
    KeepsAtHeight M (ladderPoset M.carrier (param (aleph1In M.carrier) E L)) A B K W δ := by
  intro θ N hm he hQ hIn hpow _
  exact keepsFor_of_lower hW hm hIn hQ hpow (S.lowerBound hm (he.symm ▸ hδ) hQ.carrier)

assert_standard_axioms keepsFor_of_lower
assert_standard_axioms keepsAtHeight_ladder

end TopologyByExample.Forcing.FanIteration
