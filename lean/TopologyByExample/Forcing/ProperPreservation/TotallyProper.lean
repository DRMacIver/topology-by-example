/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.OneStep
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Totally proper posets have the Laver property

A totally proper poset adds no new functions on the natural numbers, since below each condition
there is one deciding all values of a given function. In particular it has the Laver property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {X D p : ZFSet.{u}}

/-- Below each condition of a totally proper poset there is one deciding all values recorded in
a table. -/
theorem exists_decides (h : TotallyProper V Q) (hD : Table Q p X D)
    (hp : p ∈ Q.P) :
    ∃ q, Q.Le q p ∧ ∀ n ∈ ZFSet.omega, ∃ x, ZFSet.pair q (ZFSet.pair n x) ∈ D := by
  have hP := Q.P_mem
  have hDm := hD.mem
  have hX := hD.set
  have hpV := trans hP hp
  have hle := definable_le Q
  let R n s := (¬ ∃ t ∈ Q.P, Q.Le t s ∧ Q.Le t p) ∨ ∃ x ∈ X, ZFSet.pair s (ZFSet.pair n x) ∈ D
  let E := ZFSet.pairSep R ZFSet.omega Q.P
  have hE : E ∈ V := pairSep_mem (by unfold R; zfdef [hle]) omega_mem hP
  have hEi {n s} (h : ZFSet.pair n s ∈ E) : R n s := by
    obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact h
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := V) (xs := [Q.P, Q.le, E, p,
    TransitiveModel.powersetIn V Q.P]) (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro x (rfl | rfl | rfl | rfl | rfl)
    exacts [hP, Q.le_mem, hE, hpV, powersetIn_mem hP])
  have hPN := hN Q.P (by simp)
  obtain ⟨q, hqp, hq⟩ := h θ hm.mem hm.regular hm.large (hm.elem.2.2.1 (hN _ (by simp)))
    N hm.elem hPN (hN _ (by simp)) p hp (hN _ (by simp))
  refine ⟨q, hqp, fun n hn ↦ ?_⟩
  have hnN := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩ hn
  obtain ⟨d, hd, -, hqd⟩ := hq _ (hm.section_mem hPN (hN E (by simp)) hnN) ZFSet.sep_subset
    fun v hv ↦ by
      by_cases h : ∃ t ∈ Q.P, Q.Le t v ∧ Q.Le t p
      · obtain ⟨t, -, htv, htp⟩ := h
        obtain ⟨s, hs, x, hx⟩ := hD.dense n hn t htp
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hs.mem_left, ZFSet.mem_pairSep.mpr ⟨_, hn, _, hs.mem_left,
          rfl, .inr ⟨x, (hD.sub _ _ _ hx).2.2, hx⟩⟩⟩, hs.trans htv⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, ZFSet.mem_pairSep.mpr ⟨_, hn, _, hv, rfl, .inl h⟩⟩,
          .refl hv⟩
  rcases hEi (ZFSet.mem_sep.mp hd).2 with h | ⟨x, -, hx⟩
  · exact (h ⟨q, hqd.mem_left, hqd, hqp⟩).elim
  · exact ⟨x, hD.down _ _ _ _ hx hqd⟩

/-- **Totally proper posets have the Laver property.** -/
theorem hasLaverProperty_of_totallyProper (h : TotallyProper V Q) : HasLaverProperty Q := by
  refine .of_hit fun c ρ _ _ h1 X p D F _ _ hD _ hp ↦ ?_
  obtain ⟨q, hq, hd⟩ := exists_decides h hD hp
  have hDm := hD.mem
  have hqV : q ∈ V := trans Q.P_mem hq.mem_left
  let S := ZFSet.pairSep (fun n x ↦ ZFSet.pair q (ZFSet.pair n x) ∈ D) ZFSet.omega X
  have hi {n x} : ZFSet.pair n x ∈ S ↔ ZFSet.pair q (ZFSet.pair n x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      exact ZFSet.mem_pairSep.mpr ⟨_, (hD.sub _ _ _ h).2.1, _, (hD.sub _ _ _ h).2.2, rfl, h⟩
  refine ⟨q, hq, S, ⟨pairSep_mem (by zfdef) omega_mem hD.set, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · have : (slice S n).Subsingleton := fun x hx y hy ↦ hD.uniq _ _ _ _ (hi.mp hx) (hi.mp hy)
    exact (Set.encard_le_one_iff_subsingleton.mpr this).trans (by exact_mod_cast h1 n)
  · obtain ⟨x, hx⟩ := hd n hn
    exact ⟨s, .refl hs.mem_left, x, hD.down _ _ _ _ hx hs, hi.mpr hx⟩

/-- A totally proper poset has the slalom property. -/
theorem slalom_of_totallyProper {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : TotallyProper N.carrier Q) {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    Slalom N.carrier (N.extend Q hH).carrier := by
  refine slalom_of_hit hH fun c γ _ _ h1 X p D hD hp ↦ ?_
  obtain ⟨q, hq, hd⟩ := exists_decides h hD hp
  let S := ZFSet.pairSep (fun n x ↦ ZFSet.pair q (ZFSet.pair n x) ∈ D) ZFSet.omega X
  have hDm := hD.mem
  have hqV : q ∈ N.carrier := trans Q.P_mem hq.mem_left
  have hi {n x} : ZFSet.pair n x ∈ S ↔ ZFSet.pair q (ZFSet.pair n x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      exact ZFSet.mem_pairSep.mpr ⟨_, (hD.sub _ _ _ h).2.1, _, (hD.sub _ _ _ h).2.2, rfl, h⟩
  refine ⟨q, hq, S, ⟨pairSep_mem (by zfdef) omega_mem hD.set, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · have hs : (slice S n).Subsingleton := fun x hx y hy ↦
      hD.uniq _ _ _ _ (hi.mp hx) (hi.mp hy)
    exact (Set.encard_le_one_iff_subsingleton.mpr hs).trans (by exact_mod_cast h1 n)
  · obtain ⟨x, hx⟩ := hd n hn
    exact ⟨s, .refl hs.mem_left, x, hD.down _ _ _ _ hx hs, hi.mpr hx⟩

end TopologyByExample.Forcing.ProperPreservation
