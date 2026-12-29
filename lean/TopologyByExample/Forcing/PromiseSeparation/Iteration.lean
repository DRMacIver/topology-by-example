/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PromiseSeparation.Family
public import TopologyByExample.Forcing.PromiseSeparation.Lists
public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.Iteration.CS.ExtendGeneric
import TopologyByExample.Forcing.PromiseSeparation.Membership

/-!
# Stability through the promise iteration

Change one coordinate for each countable ordinal, using distinct coordinates. At every stage each
member of the original generic filter belongs to all sufficiently late changed filters. At a
coordinate in the support the earlier part of the condition is stable by induction. Its name at
the coordinate still evaluates to a condition. The point-countability argument keeps this condition
in the coordinate filter, which changes at most once. Countable support gives a common bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation.Family

open TransitiveModel PPointLimit Unpredictable ProperIteration PartitionPromise
open LaverHitting.Successor

variable {M : CTM.{u}} {W v t : ZFSet.{u}} {G : Set ZFSet.{u}}
  {K : ZFSet.{u} → Set ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

section Coordinate

variable {κ d r : ZFSet.{u}} {S : CSIterSpec M κ}

private theorem promise_generic (hp : Supplies S fun N Q ↦ Q = promisePoset N.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert κ κ)) G) (hd : d ∈ κ) :
    IsGeneric (promisePoset (M.extend _ (upTo_generic (ZFSet.mem_insert_of_mem κ hd)
      (S.κ_ord.isTransitive d hd) hG)).carrier) (coord G d) := by
  have hdi := ZFSet.mem_insert_of_mem κ hd
  have hs := csIter_succ_mem_insert S hd
  have hsk := csIter_subset_kappa S hs
  have hg := upTo_generic hs hsk hG
  have h := coord_generic hd hg
  rw [hp.stage _ _ _ (upTo_generic hdi subset_succ hg),
    coord_upTo hsk hG (ZFSet.mem_insert d d)] at h
  have key : ∀ B (hB : IsGeneric (P S hdi) B), B = upTo S hdi (upTo S hs G) →
      IsGeneric (promisePoset (M.extend _ hB).carrier) (coord G d) := by
    rintro B hB rfl
    exact h
  exact key _ _ (upTo_upTo subset_succ).symm

private theorem coordinate (h : Family S G W v t K R)
    (hp : Supplies S fun N Q ↦ Q = promisePoset N.carrier)
    (hi : ∀ e ∈ W, ∀ f ∈ W, apply v e = apply v f → e = f)
    (hd : d ∈ κ) (hr : r ∈ G) (hdr : d ∈ dom r)
    (hs : Stable (stage S hd) (upTo S (ZFSet.mem_insert_of_mem κ hd) G) W
      (fun e ↦ upTo S (ZFSet.mem_insert_of_mem κ hd) (K e))) :
    OnTail W fun e ↦ restrict r (insert d d) ∈ K e := by
  have hdi := ZFSet.mem_insert_of_mem κ hd
  have ht := ZFSet.mem_insert κ κ
  let σ := apply r d
  obtain ⟨hσ, hn⟩ := coord_name ht hd (h.generic.subset hr) hdr hdi
  have hres := hs.tail _ (restrict_mem_generic hdi (S.κ_ord.isTransitive d hd) h.generic hr)
  have hv : OnTail W fun e ↦ val (upTo S hdi (K e)) σ ∈
      (promisePoset (M.extend _ hs.generic).carrier).P := by
    refine hres.mono fun e he hr' ↦ ?_
    have hg := hs.filters e he
    have hq := hp.stage d hd _ hs.generic
    have hI := (isDetermined_of_eq promisePoset hp).invariant ∅ d hd (ZFSet.notMem_empty _)
      _ _ hg hs.generic (h.same _ he _ hdi).symm
    rw [← hq, ← hI.1, (csIterStageQ M S hd).eval_P hg]
    have hf := ((mem_csIterP S ht).mp (h.generic.subset hr)).2.2.2.2 d hd hdr
    exact (forcesMem_iff_forall_generic M _ (hg.subset hr') hσ (csIterStageQ M S hd).Q_P_mem
      hn (csIterStageQ M S hd).Q_P_name).mp hf.2 _ hg hr'
  have hmem : val (upTo S hdi G) σ ∈ coord G d :=
    ⟨r, hr, hdr, (val_upTo G hn).symm⟩
  have hs' := hs.promise hσ hn (promise_generic hp h.generic hd) hmem hv
  have hne := OnTail.except_one (P := fun e ↦ d = apply v e) hs.height fun e he f hf h1 h2 ↦
    hi e he f hf (h1.symm.trans h2)
  have ho : W.IsOrdinal := hs.height ▸ isOrdinal_aleph1In
  refine (hres.and (hs'.and hne ho) ho).mono fun e he h' ↦
    (mem_restrict_succ (h.filters _ he) (h.generic.subset hr) hd hdr).mpr ⟨h'.1.2, ?_⟩
  rw [(h.changes e he d hd).2 h'.2.2, ← val_upTo (hc := hdi) _ hn]
  exact h'.2.1

end Coordinate

variable {S : CSIterSpec M (aleph2In M.carrier)}

/-- Every member of the original filter belongs to all sufficiently late single-coordinate
changes of the filter. -/
theorem stable (h : Family S G (aleph1In M.carrier) v t K R)
    (hp : Supplies S fun N Q ↦ Q = promisePoset N.carrier)
    (hs : CSIterAllProper M S) (hv : v ∈ M.carrier) (hi : ∀ e ∈ aleph1In M.carrier,
      ∀ f ∈ aleph1In M.carrier, apply v e = apply v f → e = f) :
    Stable (P S (ZFSet.mem_insert _ _)) G (aleph1In M.carrier) K := by
  let W := aleph1In M.carrier
  let κ := aleph2In M.carrier
  have ht := ZFSet.mem_insert κ κ
  have hrec : ∀ b (hb : b ∈ insert κ κ), Stable (P S hb) (upTo S hb G) W
      (fun e ↦ upTo S hb (K e)) := by
    intro b
    induction hrk : b.rank using WellFoundedLT.induction generalizing b with
    | ind α ih =>
      intro hb
      have hbk := csIter_subset_kappa S hb
      have hg := upTo_generic hb hbk h.generic
      have hk (e) (he : e ∈ W) := upTo_generic hb hbk (h.filters e he)
      have hW : W = aleph1In (M.extend _ hg).carrier := (iter_aleph1 hs hb hg).symm
      have ht' := h.table aleph1In_mem hv hb
      refine ⟨hg, hW, ht', hk, fun r hr ↦ ?_⟩
      have hMV := subset_genericExtension (P S hb) hg.one_mem
      obtain ⟨Z, hZ, hz⟩ := ht'
      change Z ∈ (M.extend _ hg).carrier at hZ
      have hcond := (mem_csIterP S hb).mp (hg.subset hr)
      have hrM := hcond.1
      have hrV : r ∈ (M.extend _ hg).carrier := hMV hrM
      have hall : OnTail W fun e ↦ ∀ d ∈ dom r, restrict r (insert d d) ∈ apply Z e := by
        refine OnTail.all hW (dom_mem hrV) (hcond.2.2.2.1.mono hMV)
          (R := fun d e ↦ restrict r (insert d d) ∈ apply Z e) (by zfdef) fun d hd ↦ ?_
        have hdb := hcond.2.2.1 hd
        have hdκ := hbk hdb
        have hdi := ZFSet.mem_insert_of_mem κ hdκ
        have hds := ih d.rank (hrk ▸ ZFSet.rank_lt_of_mem hdb) d rfl hdi
        refine (h.coordinate hp hi hdκ hr.2 hd hds).mono fun e he h' ↦ (hz e he _).mpr ⟨?_, h'⟩
        have hsb : insert d d ⊆ b := fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim
          (fun h ↦ h ▸ hdb) fun h ↦ (csIter_isOrdinal S hb).isTransitive _ hdb h
        exact mem_mono hb hsb (res_mem (csIter_succ_mem_insert S hdκ) hr.1)
      exact hall.mono fun e he h' ↦ mem_of_support (hk _ he) hr.1
        fun d hd ↦ (hz _ he _).mp (h' d hd)
  have htop := hrec κ ht
  rw [upTo_self h.generic] at htop
  refine ⟨h.generic, htop.height, ?_, h.filters, fun r hr ↦ ?_⟩
  · obtain ⟨Z, hZ, hz⟩ := htop.table
    exact ⟨Z, hZ, fun e he ↦ by simpa only [upTo_self (h.filters _ he)] using hz e he⟩
  · exact (htop.tail _ hr).mono fun _ _ hp ↦ hp.2

end TopologyByExample.Forcing.PromiseSeparation.Family
