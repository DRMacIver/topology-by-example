/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Read
public import TopologyByExample.Forcing.PPoint.LimitPairs
public import TopologyByExample.Forcing.PPoint.LimitSetup
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# The first labels of a fusion at a limit stage

A fusion at a limit stage of a countable support iteration starts with a condition of an earlier
stage. Record the requested label wherever the prefix extends its restriction, and the empty
continuation on incompatible prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open PPointLimit PPointLimit.Setup TransitiveModel

variable {M : CTM.{u}} {κ k l β θ N p q₀ : ZFSet.{u}}
  {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}

/-- The empty continuation applies below every prefix. -/
theorem empty_app (hlb : l ⊆ β) (hl : l ∈ insert κ κ) (s : ZFSet.{u}) :
    App (P S hβ) ∅ l s ∅ := by
  intro _ _ v hv hvs
  exact ⟨v, hv, hvs, csIter_le_restrict_self S hl hβ hlb hv,
    fun j hj ↦ (ZFSet.notMem_empty j hj).elim⟩

/-- There is a valid set of labels which gives the label `p` to all prefixes below its
restriction. -/
theorem start (hm : Model M.carrier θ N) (hb : k ⊆ β)
    (hq : q₀ ∈ (P S hk).P) (hp : p ∈ (P S hβ).P) (hpn : p ∈ N) :
    ∃ F ∈ Pool S hβ, Valid (P S hβ) ∅ ∅ N ∅ k ∅ q₀ F ∧
      ∀ t, (P S hβ).Le t (restrict p k) → ZFSet.pair t p ∈ F := by
  let Q := P S hβ
  let R (t s) := (Q.Le t (restrict p k) ∧ s = p) ∨ (¬Q.Compat t (restrict p k) ∧ s = ∅)
  let F := ZFSet.pairSep R Q.P Q.P
  have hpm := hm.trans hpn
  have hkm := restrict_mem hpm (csIter_mem_M S hk)
  have h0 := empty_mem M.carrier
  have he := nonempty (M := M.carrier)
  have hd : Definable2 M.carrier R :=
    ((((Q.delta0_le 1 0).spec hkm).and ((Delta0Pred.eq he 2 0).spec hpm)).or
      (((Q.delta0_compat 1 0).spec hkm).not.and ((Delta0Pred.eq he 2 0).spec h0))).toDefinable
  have hiff (t s) : ZFSet.pair t s ∈ F ↔ t ∈ Q.P ∧ s ∈ Q.P ∧ R t s := by
    constructor
    · intro h
      obtain ⟨_, ht, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨ht, hs, h⟩
    exact fun ⟨ht, hs, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, ht, _, hs, rfl, h⟩
  have hs : F ⊆ ZFSet.prod Q.P Q.P := by
    intro z hz
    obtain ⟨a, ha, s, hs, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hs⟩
  have hzero : (∅ : ZFSet.{u}) ∈ Q.P := Q.one_mem_P
  have hyes (t) (h : Q.Le t (restrict p k)) : ZFSet.pair t p ∈ F :=
    (hiff t p).mpr ⟨h.mem_left, hp, .inl ⟨h, rfl⟩⟩
  refine ⟨F, (mem_powersetIn (prod_mem Q.P_mem Q.P_mem)).mpr
    ⟨pairSep_mem hd Q.P_mem Q.P_mem, hs⟩, ⟨?_, ?_, ?_⟩, hyes⟩
  · apply (dense_iff hk hb hq).mpr
    intro t ht
    by_cases h : Q.Compat t (restrict p k)
    · obtain ⟨u, -, hut, hup⟩ := h
      have htu := proj_le hk hut ht.mem_left
      exact ⟨_, htu, p, hp, hyes _ (lift_le hβ hb (proj_le hk hup (res_mem hk hp)))⟩
    exact ⟨t, .refl ht.mem_left, ∅, hzero,
      (hiff _ _).mpr ⟨(lift_le hβ hb ht).mem_left, hzero, .inr ⟨h, rfl⟩⟩⟩
  · intro t _ s _ hts u _ b _ hub htu
    obtain ⟨z, hz, hzt, hzu⟩ := htu
    rcases (hiff _ _).mp hts |>.2.2 with ⟨h, rfl⟩ | ⟨h, rfl⟩ <;>
      rcases (hiff _ _).mp hub |>.2.2 with ⟨h', rfl⟩ | ⟨h', rfl⟩
    · rfl
    · exact (h' ⟨z, hz, hzu, hzt.trans h⟩).elim
    · exact (h ⟨z, hz, hzt, hzu.trans h'⟩).elim
    rfl
  intro t ht s hs hts
  refine ⟨?_, ?_, Q.le_one _ hs, fun i hi ↦ (ZFSet.notMem_empty i hi).elim, empty_app hb hk s⟩
  · rcases (hiff _ _).mp hts |>.2.2 with ⟨h, rfl⟩ | ⟨_, rfl⟩
    · exact h
    have h0k : restrict ∅ k = ∅ := by ext; simp [mem_restrict]
    rw [h0k]
    exact Q.le_one _ ht
  rcases (hiff _ _).mp hts |>.2.2 with ⟨_, rfl⟩ | ⟨_, rfl⟩
  · exact hpn
  exact elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hpn⟩

end TopologyByExample.Forcing.LaverHitting
