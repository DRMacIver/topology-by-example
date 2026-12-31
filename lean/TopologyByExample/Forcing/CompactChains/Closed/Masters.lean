/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Closed.Run
public import TopologyByExample.Forcing.PointChains.Chains
public import TopologyByExample.Forcing.NoNewReals.Successor

/-!
# Simultaneous masters from countable closure

At any point a condition must belong to a model or already be totally
generic for it. When treating a dense set in one model, use induction
on its predecessors to maintain this invariant. A countable descending
chain then gives a simultaneous total master.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals.Closed

open TransitiveModel TreePoset PPointLimit
open PointProduct.Single (Total masters masters_model union_countable)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {θ T p D K : ZFSet.{u}}

/-- The condition belongs to each model for which it is not yet totally generic. -/
def Ready (Q : ForcingPoset V) (T p : ZFSet.{u}) : Prop :=
  ∀ K ∈ T, p ∈ K ∨ Total Q.P Q.le K p

/-- One dense set, possibly belonging to several members of the chain. -/
def Meets (Q : ForcingPoset V) (T D p : ZFSet.{u}) : Prop :=
  (∀ d ∈ D, d ∈ Q.P) → Q.IsDense D →
    ∀ K ∈ T, D ∈ K → ∃ d ∈ D, d ∈ K ∧ Q.Le p d

private theorem ready_step (hT : IsChain V θ T) (hK : K ∈ T) (hD : D ∈ K)
    (hL : Q.le ∈ K) (hp : p ∈ Q.P) (hr : Ready Q T p)
    (hi : p ∈ K → ∃ r ∈ K, Q.Le r p ∧ ∀ L ∈ T, L ∈ K → p ∈ L → Total Q.P Q.le L r) :
    ∃ q ∈ Q.P, Ready Q T q ∧ Q.Le q p ∧ Meets Q T D q := by
  by_cases hd : (∀ d ∈ D, d ∈ Q.P) ∧ Q.IsDense D
  swap
  · exact ⟨p, hp, hr, .refl hp, fun hs h ↦ (hd ⟨hs, h⟩).elim⟩
  have h : ∃ q ∈ Q.P, Ready Q T q ∧ Q.Le q p ∧
      (∀ L ∈ T, L ∈ K → Total Q.P Q.le L q) ∧ ∃ d ∈ D, d ∈ K ∧ Q.Le q d := by
    by_cases h : p ∈ K
    · obtain ⟨r, hrK, hl, ht⟩ := hi h
      obtain ⟨q, hqK, hq, hqr⟩ := dense_model (hT.model K hK) hL hD hd.2 hl.mem_left hrK
      have hg (L) (hLT : L ∈ T) (hLK : L ∈ K) : Total Q.P Q.le L q :=
        ((hr L hLT).elim (ht L hLT hLK) (fun h ↦ h.mono hl)).mono hqr
      refine ⟨q, hqr.mem_left, fun L hLT ↦ ?_, hqr.trans hl, hg,
        q, hq, hqK, .refl hqr.mem_left⟩
      rcases hT.total L hLT K hK with h | rfl | h
      exacts [.inr (hg L hLT h), .inl hqK, .inl (hT.subset hK hLT h hqK)]
    · exact ⟨p, hp, hr, .refl hp, fun L hLT hLK ↦
        (hr L hLT).resolve_left (fun hpL ↦ h (hT.subset hLT hK hLK hpL)),
        (hr K hK).resolve_left h D hD hd.1 hd.2⟩
  obtain ⟨q, hq, hqT, hl, hg, d, hdD, hdK, hqd⟩ := h
  refine ⟨q, hq, hqT, hl, fun hs hd L hLT hDL ↦ ?_⟩
  rcases hT.total L hLT K hK with h | rfl | h
  exacts [hg L hLT h D hDL hs hd, ⟨d, hdD, hdK, hqd⟩, ⟨d, hdD, hT.subset hK hLT h hdK, hqd⟩]

theorem exists_total (hc : IsCountablyClosedIn V Q) (hT : IsChain V θ T)
    (hP : ∀ K ∈ T, Q.P ∈ K) (hL : ∀ K ∈ T, Q.le ∈ K)
    (hp : p ∈ Q.P) (hpT : ∀ K ∈ T, p ∈ K) :
    ∃ q ∈ masters Q.P Q.le T, Q.Le q p := by
  induction hρ : ZFSet.rank T using WellFoundedLT.induction generalizing T p with
  | ind ρ ih =>
  subst hρ
  by_cases hne : ∃ K, K ∈ T
  swap
  · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, fun K hK ↦ (hne ⟨K, hK⟩).elim⟩, .refl hp⟩
  obtain ⟨J, hJ⟩ := hne
  let A := ZFSet.sep (Ready Q T) Q.P
  have hTV := hT.mem
  have hPV := Q.P_mem
  have hLV := Q.le_mem
  have hA : A ∈ V := sep_mem_of_definable (by unfold Ready Total; zfdef) Q.P_mem
  have hpA : p ∈ A := ZFSet.mem_sep.mpr ⟨hp, fun K hK ↦ .inl (hpT K hK)⟩
  have hd : Definable2 V (Meets Q T) := by
    unfold Meets ForcingPoset.IsDense ForcingPoset.Le
    zfdef
  have hs (D) (hD : D ∈ ZFSet.sUnion T) (r) (hr : r ∈ A) : ∃ s ∈ A, Q.Le s r ∧ Meets Q T D s := by
    obtain ⟨K, hK, hD⟩ := ZFSet.mem_sUnion.mp hD
    obtain ⟨hr, hrT⟩ := ZFSet.mem_sep.mp hr
    suffices ∃ s ∈ Q.P, Ready Q T s ∧ Q.Le s r ∧ Meets Q T D s by
      obtain ⟨s, hs, hsr, h⟩ := this
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, hsr⟩, h⟩
    refine ready_step hT hK hD (hL K hK) hr hrT fun hrK ↦ ?_
    let U := ZFSet.sep (fun L ↦ r ∈ L) (T ∩ K)
    have hm {L} : L ∈ U ↔ (L ∈ T ∧ L ∈ K) ∧ r ∈ L := by
      rw [ZFSet.mem_sep, ZFSet.mem_inter]
    have hM := hT.model K hK
    have hu : U ∈ K := hM.sep (hT.coherent K hK) (PureDelta0.mem 1 0) [r]
      (by simpa using hrK) fun _ _ ↦ Iff.rfl
    have hu' : IsChain V θ U := (hT.below hK).containing (trans Q.P_mem hr)
    have hj := ih _ (lt_of_le_of_lt (ZFSet.rank_mono fun _ h ↦ (hm.mp h).1.2)
      (ZFSet.rank_lt_of_mem hK)) hu' (fun L h ↦ hP L (hm.mp h).1.1)
      (fun L h ↦ hL L (hm.mp h).1.1) hr (fun _ h ↦ (hm.mp h).2) rfl
    obtain ⟨s, hsK, hs, hl⟩ := step_model hM (hL K hK)
      (masters_model Q hM (hP K hK) (hL K hK) hu) hrK hj
    exact ⟨s, hsK, hl, fun L hLT hLK hrL ↦
      (ZFSet.mem_sep.mp hs).2 L (hm.mpr ⟨⟨hLT, hLK⟩, hrL⟩)⟩
  obtain ⟨W, hW, hw, -, -, hl, ht, hh⟩ := run hA hpA (sUnion_mem hTV) (union_countable hT)
    (ZFSet.mem_sUnion.mpr ⟨J, hJ, hpT J hJ⟩) (definable_le Q) hd
    (fun _ h ↦ .refl (ZFSet.sep_subset h)) (fun h h' ↦ h.trans h') hs
  obtain ⟨q, hq, hqp, hqw⟩ := ((isCountablyClosedIn_iff_isSigmaClosed _).mp hc).chain_bound
    hp hW hw hl ht
  refine ⟨q, ZFSet.mem_sep.mpr ⟨hq, fun K hK D hD hs hd ↦ ?_⟩, hqp⟩
  obtain ⟨r, hr, hm⟩ := hh D (ZFSet.mem_sUnion.mpr ⟨K, hK, hD⟩)
  obtain ⟨d, hdD, hdK, hrd⟩ := hm hs hd K hK hD
  exact ⟨d, hdD, hdK, (hqw r hr).trans hrd⟩

theorem chainMasters (hc : IsCountablyClosedIn V Q) : ChainMasters Q := by
  intro θ T p hT _ hP hL hp hpT
  obtain ⟨q, hq, hqp⟩ := exists_total hc hT hP hL hp hpT
  exact ⟨q, hqp, fun K hK ↦ ((ZFSet.mem_sep.mp hq).2 K hK).generic hqp.mem_left⟩

end TopologyByExample.Forcing.NoNewReals.Closed
