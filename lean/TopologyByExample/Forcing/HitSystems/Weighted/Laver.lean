/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.LaverTasks
public import TopologyByExample.Forcing.HitSystems.Weighted.Pure
import TopologyByExample.Forcing.LaverHitting.Elementary

/-!
# Weighted hits in a Laver extension

For each compact test we find a mass outside it witnessing the stem.
At arbitrarily late successors, such masses give a witness at the
parent by clustering. The tolerance at the parent is strictly smaller
than at the successors, so there is room for the approximation.
The pruning and fusion steps are shared with hits by single points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T D U s t c : ZFSet.{u}} {k : ℕ}

/-- A mass for which each eligible neighbourhood can be hit by pure extension. -/
private def Witness (V : Set ZFSet.{u}) [TransitiveModel V] (k : ℕ)
    (T D U t F : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, Strong V k T (dom t) x n F →
    LaverHit V (masses V) D (WNear V k T) U t x n

private theorem definable_witness (hT : T ∈ V) (hD : D ∈ V) (hU : IsLaverTree V U) :
    Definable2 V (Witness V k T D U) := by
  have hν := definable_near hT
  have hs := definable_scaled (V := V) k
  have hd : DefTerm V fun ρ ↦ dom (ρ 3) := .dom (.var 3)
  have hl := definable_laverHit masses_mem hD (definable_wNear hT k) hU
  have hW := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have he := finSets_mem (N := V)
  unfold Witness Strong
  zfdef [hν, hs, hd, hl]

private theorem witness_of_succ
    (h : IsDenseSystemIn V T) (hf : IsWeightedIn V T) (hT : T ∈ V) (hc : c ∈ codes V)
    (hD : IsFamily (laverPoset V) (masses V) D) (hU : IsLaverTree V U) (ht : t ∈ U)
    (hi : ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧ snoc t j ∈ U ∧
      ∃ F ∈ masses V, Miss V T c (support F) ∧ Witness V k T D U (snoc t j) F) :
    ∃ G ∈ masses V, Miss V T c (support G) ∧ Witness V k T D U t G := by
  let R (j F : ZFSet.{u}) := ∃ v ∈ U, v = snoc t j ∧ Witness V k T D U v F
  have hsn : Definable2 V fun j v ↦ v = snoc t j :=
    (AgreementNode.delta0_snoc (trans hU.1 ht) 0 1).toDefinable
  have hw := definable_witness (k := k) hT hD.mem hU
  have hUV := hU.1
  have hR : Definable2 V R := by unfold R; zfdef [hsn, hw]
  obtain ⟨G, hG, hcG, Y, hY, -, hYp⟩ := exists_cluster h hf hT hc k
    (finSeqs_dom_mem_omega (hU.2.1 ht)) hR
    fun i hi' ↦ by
      obtain ⟨j, hj, hij, hv, F, hF, hFc, hw⟩ := hi i hi'
      exact ⟨j, hj, hij, F, hF, hFc, _, hv, rfl, hw⟩
  refine ⟨G, hG, hcG, fun x hx n hn hs ↦ ?_⟩
  obtain ⟨i, hi, hall⟩ := hYp x hx n hn hs
  refine LaverHit.of_succ masses_mem hD (definable_wNear hT k)
    (trans aleph1In_mem hx) (trans omega_mem hn) hU ht fun l hl ↦ ?_
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  have hy := (Mathias.mem_nat_parts.mp hY).2
  obtain ⟨j, hj, hij⟩ := hy.2 _ (zfNat_mem_omega (max i l))
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hy.1 hj)
  have hmax := zfNat_mem_iff.mp hij
  obtain ⟨F, -, ⟨_, hv, rfl, hw⟩, hs⟩ := hall _ hj (zfNat_mem_iff.mpr
    ((le_max_left i l).trans_lt hmax))
  refine ⟨_, hy.1 hj, zfNat_mem_iff.mpr ((le_max_right i l).trans_lt hmax), hv,
    hw x hx n hn ?_⟩
  rwa [dom_snoc (hU.2.1 ht) (hy.1 hj)]

private theorem exists_witness
    (h : IsDenseSystemIn V T) (hf : IsWeightedIn V T) (hT : T ∈ V) (hc : c ∈ codes V)
    (hD : IsFamily (laverPoset V) (masses V) D)
    (hl : ∀ q ∈ laverP V, WLateFam T (laverPoset V) D q)
    (hU : IsLaverTree V U) (hs : IsLaverStem U s) :
    ∃ F ∈ masses V, Miss V T c (support F) ∧ Witness V k T D U s F := by
  let Good (t : ZFSet.{u}) := ∃ F ∈ masses V, Miss V T c (support F) ∧ Witness V k T D U t F
  have hA := masses_mem (V := V)
  have hcV := trans codes_mem hc
  have hm := definable_miss_support hT
  have hw := definable_witness (k := k) hT hD.mem hU
  refine laver_good_stem hU hs (Good := Good) (by unfold Good; zfdef [hm, hw])
    (fun _ ht ↦ witness_of_succ h hf hT hc hD hU ht) fun R hR ↦ ?_
  obtain ⟨S, hS, hSR, F, hF, hFc, hSF⟩ := hl R hR.mem_left R hR.mem_left (.refl hR.mem_left) c hc
  refine ⟨S, hSR, fun t ht ↦ ⟨F, hF, hFc, fun x _ n _ h ↦
    ⟨S, hS, ⟨hSR.trans hR, ht⟩, .of_mem hD hF hSF (h.wNear hF ?_)⟩⟩⟩
  exact finSeqs_dom_mem_omega ((mem_laverP.mp hS).2.1 ht.1)

/-- The approximation at successive stem lengths gives preservation by Laver forcing. -/
theorem isWeightedIn_laver {M : CTM.{u}} (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hf : IsWeightedIn M.carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M.carrier) G) :
    IsWeightedIn (M.extend _ hG).carrier T := by
  refine isWeightedIn_extend_of_late hG (proper_preserves_aleph1 M _ laverPoset_isProper hG) hT
    fun k _ hD hl _ hp ↦ settle_laver h hT masses_mem hD (definable_wNear hT k)
      (fun _ hw ↦ hw.wide) ?_ hp
  intro U hU s hs
  have hsV := trans hU.1 hs.1
  have hd := definable_laverHit masses_mem hD.mem (definable_wNear hT k) hU
  exact hf.late_of_witness hT k (finSeqs_dom_mem_omega (hU.2.1 hs.1))
    (hd.app (.const hsV) (.var 0) (.var 1)) fun _ hc ↦ exists_witness h hf hT hc hD hl hU hs

end TopologyByExample.Forcing.SubOstaszewski.Weighted
