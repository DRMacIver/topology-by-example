/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Generic
public import TopologyByExample.Forcing.NoNewReals.Successor

/-!
# Chain masters for a poset of codes

Pull back a dense set of codes to the raw conditions which extend some
member of that set. Density follows from the two properties of a thin
version. A master for a chain has a thin version whose code is a master
for the same chain, given the coding parameters in each model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees.IsThinning

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {Q R : ForcingPoset M.carrier}
  {e E x D N θ q : ZFSet.{u}} (h : IsThinning Q R e)

/-- Raw conditions which extend a condition coded in `D`. -/
@[expose] def below (Q : ForcingPoset M.carrier) (e D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∃ d ∈ D, ∃ x ∈ Q.P, ZFSet.pair d x ∈ e ∧ Q.Le q x) Q.P

theorem below_mem (hN : Model M.carrier θ N) (hP : Q.P ∈ N) (hL : Q.le ∈ N)
    (he : e ∈ N) (hD : D ∈ N) : below Q e D ∈ N :=
  hN.sep hP (.bex 1 (.bex 3 ((PureDelta0.pair_mem 1 0 5).and (.pair_mem 2 0 6))))
    [D, Q.P, e, Q.le] (by simp [hD, hP, he, hL]) fun _ _ ↦ Iff.rfl

theorem below_witness (hN : Model M.carrier θ N) (hP : Q.P ∈ N) (hL : Q.le ∈ N)
    (he : e ∈ N) (hD : D ∈ N) (hq : q ∈ below Q e D) (hqn : q ∈ N) :
    ∃ d ∈ N, d ∈ D ∧ ∃ x ∈ Q.P, ZFSet.pair d x ∈ e ∧ Q.Le q x :=
  hN.witness hD (.bex 1 ((PureDelta0.pair_mem 1 0 3).and (.pair_mem 4 0 5)))
    [Q.P, e, q, Q.le] (by simp [hP, he, hqn, hL]) (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hq).2

include h

theorem exists_raw (hN : Model M.carrier θ N) (hP : Q.P ∈ N) (he : e ∈ N)
    (hE : E ∈ R.P) (hEN : E ∈ N) : ∃ x ∈ N, x ∈ Q.P ∧ ZFSet.pair E x ∈ e := by
  obtain ⟨x, hx⟩ := h.total E hE
  exact hN.witness hP (PureDelta0.pair_mem 1 0 2) [E, e] (by simp [hEN, he])
    (fun _ _ ↦ Iff.rfl) ⟨x, (ZFSet.pair_mem_prod.mp (h.sub hx)).2, hx⟩

theorem dense_below (hd : R.IsDense D) : Q.IsDense (below Q e D) := by
  intro q hq
  obtain ⟨E, x, hx, hen, -⟩ := h.thin q hq
  obtain ⟨d, hdD, hdE⟩ := hd E (ZFSet.pair_mem_prod.mp (h.sub hx)).1
  obtain ⟨y, hy⟩ := h.total d hdE.mem_left
  have hyx := (h.le_iff _ _ _ _ hy hx).mp hdE
  obtain ⟨s, hs, hsy, hsq⟩ := hen y hyx.mem_left hyx
  exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, d, hdD, y, hyx.mem_left, hy, hsy⟩, hsq⟩

theorem generic (hN : Model M.carrier θ N) (hP : Q.P ∈ N) (hL : Q.le ∈ N)
    (he : e ∈ N) (hg : IsNGenericIn M.carrier Q N q)
    (hx : ZFSet.pair E x ∈ e) (hen : Ensures Q x q) : IsNGenericIn M.carrier R N E := by
  refine ⟨(ZFSet.pair_mem_prod.mp (h.sub hx)).1, fun D hD _ hd E' hle ↦ ?_⟩
  obtain ⟨y, hy⟩ := h.total E' hle.mem_left
  have hyx := (h.le_iff _ _ _ _ hy hx).mp hle
  obtain ⟨s, -, hsy, hsq⟩ := hen y hyx.mem_left hyx
  obtain ⟨a, ha, t, ht, hts, hta⟩ := hg.2 _ (below_mem hN hP hL he hD)
    ZFSet.sep_subset (h.dense_below hd) s hsq
  obtain ⟨ha, haN⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨d, hdN, hdD, z, -, hz, haz⟩ := below_witness hN hP hL he hD ha haN
  obtain ⟨B, b, hb, -, hth⟩ := h.thin t ht
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, B, (ZFSet.pair_mem_prod.mp (h.sub hb)).1,
    (h.le_iff _ _ _ _ hb hy).mpr (hth _ _ hy (hts.trans hsy)),
    (h.le_iff _ _ _ _ hb hz).mpr (hth _ _ hz (hta.trans haz))⟩

/-- The poset of codes inherits masters over chains containing the raw
order and the coding relation. -/
theorem masters (hq : ChainMasters Q) {B : ZFSet.{u} → Prop}
    (hb : ∀ θ N, Model M.carrier θ N → B N → Q.P ∈ N ∧ Q.le ∈ N ∧ e ∈ N) :
    ChainMastersWith R B := by
  intro θ T p ht hne _ _ hB hp hpT
  have hu (N) (hN : N ∈ T) := hb θ N (ht.model N hN) (hB N hN)
  obtain ⟨K, hK, hf⟩ := ht.exists_least hne
  obtain ⟨x, hxK, hx, hpx⟩ := h.exists_raw (ht.model K hK) (hu K hK).1 (hu K hK).2.2 hp (hpT K hK)
  obtain ⟨q, hqx, hg⟩ := hq ht hne (fun N hN ↦ (hu N hN).1)
    (fun N hN ↦ (hu N hN).2.1) hx fun N hN ↦
      (hf N hN).elim (fun he ↦ he.symm ▸ hxK) fun h ↦ ht.subset hK hN h hxK
  obtain ⟨D, d, hd, hen, hs⟩ := h.thin q hqx.mem_left
  refine ⟨D, (h.le_iff _ _ _ _ hd hpx).mpr (hs _ _ hpx hqx), fun N hN ↦ ?_⟩
  obtain ⟨hP, hL, he⟩ := hu N hN
  exact h.generic (ht.model N hN) hP hL he (hg N hN) hd hen

end TopologyByExample.Forcing.PartitionForcing.SmallTrees.IsThinning
