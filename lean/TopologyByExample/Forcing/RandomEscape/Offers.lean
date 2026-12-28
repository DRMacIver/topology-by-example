/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Poset.Basic
import TopologyByExample.Forcing.CohenEscape.Meeting

/-!
# A dense relation of answers to finite positive tests

A condition makes an offer when it extends both a witness to a record and
witnesses to all the branch bits requested by that record. At inputs where
no extension can make an offer, give the condition the dummy answer zero.
This gives a dense set of answers at every input. A filter containing an
offer at an input can see only genuine answers there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The condition witnesses a record and every positive bit in its finite observation. -/
def Offer (P : ForcingPoset M) (F H a m k q : ZFSet.{u}) : Prop :=
  ∃ s ∈ finSubsetsIn M (aleph1In M), s ⊆ a ∧
    (∃ r ∈ apply F (ZFSet.pair a (ZFSet.pair m (ZFSet.pair k s))), ZFSet.pair q r ∈ P.le) ∧
    ∀ i ∈ s, ∃ r ∈ apply H i, ZFSet.pair q r ∈ P.le

/-- An offer or the dummy answer zero if no extension can make an offer. -/
def Answer (P : ForcingPoset M) (F H a m k q : ZFSet.{u}) : Prop :=
  Offer P F H a m k q ∨ (k = ∅ ∧ ¬∃ t ∈ ZFSet.omega, ∃ v ∈ P.P,
    ZFSet.pair v q ∈ P.le ∧ Offer P F H a m t v)

variable {P : ForcingPoset M} {F H a m k q v t : ZFSet.{u}}

/-- Strengthening preserves every witness used for an offer. -/
theorem Offer.mono (h : Offer P F H a m k q) (hv : P.Le v q) :
    Offer P F H a m k v := by
  obtain ⟨s, hs, hsa, ⟨r, hr, hqr⟩, hi⟩ := h
  refine ⟨s, hs, hsa, ⟨r, hr, P.le_trans hv hqr⟩, fun i h ↦ ?_⟩
  obtain ⟨p, hp, hqp⟩ := hi i h
  exact ⟨p, hp, P.le_trans hv hqp⟩

/-- The dummy answer also persists under strengthening. -/
theorem Answer.mono (h : Answer P F H a m k q) (hv : P.Le v q) :
    Answer P F H a m k v := by
  rcases h with h | ⟨hk, h⟩
  · exact .inl (h.mono hv)
  refine .inr ⟨hk, ?_⟩
  rintro ⟨t, ht, p, hp, hpv, ho⟩
  exact h ⟨t, ht, p, hp, P.le_trans hpv hv, ho⟩

/-- A compatible genuine offer at this input rules out the dummy. -/
theorem Answer.offer_of_compat (h : Answer P F H a m k q) (ht : t ∈ ZFSet.omega)
    (hv : Offer P F H a m t v) (hc : P.Compat q v) : Offer P F H a m k q := by
  obtain ⟨p, hp, hpq, hpv⟩ := hc
  exact h.resolve_right fun hd ↦ hd.2 ⟨t, ht, p, hp, hpq, hv.mono hpv⟩

private theorem below_value_iff {f d l : ZFSet.{u}} :
    (∃ r ∈ apply f d, ZFSet.pair q r ∈ l) ↔
      ∃ A ∈ ran f, ZFSet.pair d A ∈ f ∧ ∃ r ∈ A, ZFSet.pair q r ∈ l := by
  simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
  exact ⟨fun ⟨r, ⟨A, ⟨ha, hd⟩, hr⟩, hq⟩ ↦ ⟨A, ha, hd, r, hr, hq⟩,
    fun ⟨A, ha, hd, r, hr, hq⟩ ↦ ⟨r, ⟨A, ⟨ha, hd⟩, hr⟩, hq⟩⟩

private theorem definable_offer (P : ForcingPoset M) (hf : F ∈ M) (hh : H ∈ M) (ha : a ∈ M) :
    Definable3 M (Offer P F H a) := by
  have hs : finSubsetsIn M (aleph1In M) ∈ M := finSubsetsIn_mem aleph1In_mem
  have hl := P.le_mem
  -- After choosing the observation the environment is [s,m,k,q,S,F,H,a,le].
  have record := PureDelta0.bex_ran 5 ((CohenEscape.record_pair_mem.{u} 8 2 3 1 0 6).and
    (PureDelta0.bex 0 (PureDelta0.pair_mem 5 0 10)))
  have bits := PureDelta0.ball 0 (PureDelta0.bex_ran 7
    ((PureDelta0.pair_mem.{u} 1 0 8).and (PureDelta0.bex 0 (PureDelta0.pair_mem 6 0 11))))
  have d := (PureDelta0.bex 3 ((PureDelta0.subset 0 7).and (record.and bits))).toDefinable3
    (M := M) [finSubsetsIn M (aleph1In M), F, H, a, P.le] (by
      intro x hx
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact d.of_iff fun _ _ ↦ by
    simp only [Offer, below_value_iff, envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]

private theorem definable_answer (P : ForcingPoset M) (hf : F ∈ M) (hh : H ∈ M) (ha : a ∈ M) :
    Definable3 M (Answer P F H a) := by
  have d := definable_offer P hf hh ha
  exact d.or ((Delta0Pred.isEmpty trans nonempty 1).toDefinable.and
    (DefinablePred.bex_const trans omega_mem (DefinablePred.bex_const trans P.P_mem
      ((Delta0Pred.pair_mem_const trans nonempty P.le_mem 0 4).toDefinable.and
        (d.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))).not)

/-- A ground-model relation of answers dense at every input. -/
theorem exists_answers (P : ForcingPoset M) (hf : F ∈ M) (hh : H ∈ M) (ha : a ∈ aleph1In M) :
    ∃ U ∈ M, (∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ q ∈ P.P,
      ZFSet.pair (ZFSet.pair m k) q ∈ U ↔ Answer P F H a m k q) ∧
      ∀ m ∈ ZFSet.omega, ∀ p ∈ P.P, ∃ k ∈ ZFSet.omega, ∃ q ∈ P.P,
        ZFSet.pair (ZFSet.pair m k) q ∈ U ∧ ZFSet.pair q p ∈ P.le := by
  let R (x q : ZFSet.{u}) := ∃ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
    x = ZFSet.pair m k ∧ Answer P F H a m k q
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have d := definable_answer P hf hh (trans aleph1In_mem ha)
  have dr : Definable2 M R :=
    DefinablePred.bex_const trans hw (DefinablePred.bex_const trans hw
      ((Delta0Pred.isPair trans nonempty 1 0 2).toDefinable.and
        (d.reindex (fun | 0 => 1 | 1 => 0 | _ => 3))))
  let U := ZFSet.pairSep R (ZFSet.prod ZFSet.omega ZFSet.omega) P.P
  have hU (m) (hm : m ∈ ZFSet.omega) (k) (hk : k ∈ ZFSet.omega) (q) (hq : q ∈ P.P) :
      ZFSet.pair (ZFSet.pair m k) q ∈ U ↔ Answer P F H a m k q := by
    constructor
    · intro h
      obtain ⟨_, _, _, _, he, _, _, _, _, he', h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact h
    exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hm, hk⟩,
      q, hq, rfl, m, hm, k, hk, rfl, h⟩
  refine ⟨U, pairSep_mem dr (prod_mem hw hw) P.P_mem, hU, fun m hm p hp ↦ ?_⟩
  by_cases h : ∃ t ∈ ZFSet.omega, ∃ v ∈ P.P, ZFSet.pair v p ∈ P.le ∧ Offer P F H a m t v
  · obtain ⟨k, hk, q, hq, hqp, h⟩ := h
    exact ⟨k, hk, q, hq, (hU m hm k hk q hq).mpr (.inl h), hqp⟩
  exact ⟨∅, ZFSet.omega_zero, p, hp, (hU m hm _ ZFSet.omega_zero p hp).mpr
    (.inr ⟨rfl, h⟩), P.le_refl p hp⟩

end TopologyByExample.Forcing.RandomEscape
