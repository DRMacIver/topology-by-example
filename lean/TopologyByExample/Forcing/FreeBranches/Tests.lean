/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Bounds
public import TopologyByExample.Forcing.ProperPreservation.Tests
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countably many tests for free sets

Index the tests by a finite stem below the cut and a natural number giving the
number of promises. Require a refinement to a possible answer for every list of
that length. Every condition can use the test with its restricted stem and its
enlarged list of promises.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel RowHitting ProperPreservation FreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S e rows r : ZFSet.{u}} {Q : ForcingPoset V}

/-- It suffices to find a test point in each row which works for all promise lists
of a fixed length. -/
theorem tests_of_choices (hQ : Q.P = aleph1In V)
    (h : IsCopy (freeParts V S) (promises V S) Q.le Q.P e)
    (ht : Thin V S) (he : e ∈ V) (hr : rows ∈ V) (hr' : r ∈ V)
    (hgood : ∀ D ∈ V, ∀ δ ∈ aleph1In V, ∀ s ∈ freeParts V S,
      (∀ F ∈ promises V S, ∀ m ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
        ZFSet.pair m j ∈ rows ∧ Offers V S Q.P e D δ s F j) →
      ∀ w ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ rows ∧
        ∀ t ∈ finSeqs (boundedSets V S), dom t = w → ∃ j ∈ ZFSet.omega,
          ZFSet.pair i j ∈ r ∧ Offers V S Q.P e D δ s (ran t) j) :
    HasTests V Q rows r := by
  classical
  intro D hd hD
  obtain ⟨δ, hδ, hres⟩ := offers_all hQ h ht he hr hd hD
  have hδV := trans aleph1In_mem hδ
  have hw := omega_mem (M := V)
  have hB := boundedSets_mem ht.mem
  have hT := finSeqs_mem_of_mem hB
  have hF := freeParts_mem ht.mem
  have hPr := promises_mem ht.mem
  have hP := Q.P_mem
  let I := ZFSet.prod (finSubsetsIn V δ) ZFSet.omega
  have hI : I ∈ V := prod_mem (finSubsetsIn_mem hδV) hw
  let U := ZFSet.pairSep (fun q i ↦ ∃ s ∈ freeParts V S, ∃ w ∈ ZFSet.omega, q = ZFSet.pair s w ∧
    ∀ t ∈ finSeqs (boundedSets V S), dom t = w → ∃ j ∈ ZFSet.omega,
      ZFSet.pair i j ∈ r ∧ Offers V S Q.P e D δ s (ran t) j) I ZFSet.omega
  have hU : U ∈ V := pairSep_mem (by unfold Offers; zfdef) hI hw
  refine ⟨I, hI, isCountableIn_prod (finSubsetsIn_mem hδV) hw
    (isCountableIn_finSubsetsIn hδV (isCountableIn_of_mem_aleph1In hδ)) isCountableIn_omega,
    U, hU, fun H _ hH hit x hx ↦ ?_⟩
  obtain ⟨s, hs, F, hFx, hxs⟩ := h.total x hx
  obtain ⟨G, hG, hFG, hp⟩ := exists_promises ht hs hFx δ
  obtain ⟨-, hGb, hGf⟩ := (mem_promises hB).mp hG
  obtain ⟨t, ht', hGt⟩ := exists_finSeq_ran (A := boundedSets V S) hGf.toFinset fun z hz ↦
    hGb (hGf.mem_toFinset.mp hz)
  have heq : ran t = G := ZFSet.ext fun z ↦ (hGt z).trans hGf.mem_toFinset
  obtain ⟨w, hw', htw⟩ := mem_finSeqs.mp ht'
  obtain ⟨hsV, hsw, hsf, hfree⟩ := mem_freeParts.mp hs
  have hsf' : {x | x ∈ s ∩ δ}.Finite := hsf.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hcut : s ∩ δ ∈ freeParts V S := mem_freeParts.mpr
    ⟨inter_mem hsV hδV, fun _ h ↦ hsw (ZFSet.mem_inter.mp h).1, hsf',
      fun α hα β hβ ↦ hfree α (ZFSet.mem_inter.mp hα).1 β (ZFSet.mem_inter.mp hβ).1⟩
  have hq : ZFSet.pair (s ∩ δ) w ∈ I := ZFSet.pair_mem_prod.mpr
    ⟨mem_finSubsetsIn_of_finite hδV hsf' (fun _ h ↦ (ZFSet.mem_inter.mp h).2), hw'⟩
  obtain ⟨i, hi, hiH⟩ := hit _ hq ⟨ZFSet.sep_subset, fun m hm ↦ by
    obtain ⟨i, hi, hmi, h⟩ := hgood D hd δ hδ _ hcut (hres _ hcut) w hw' m hm
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, pair_mem_pairSep.mpr
      ⟨hq, hi, _, hcut, w, hw', rfl, h⟩⟩, hmi⟩⟩
  obtain ⟨hiw, hi⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨-, -, s', -, w', -, hq', hall⟩ := pair_mem_pairSep.mp hi
  obtain ⟨he', he''⟩ := ZFSet.pair_inj.mp hq'
  subst s' w'
  obtain ⟨j, hj, hij, ho⟩ := hall t ht' (dom_eq_of_isFunc htw)
  rw [heq] at ho
  obtain ⟨a, ha, haj, hxa⟩ := ho.lift h ht hδ hx hs hFx hxs hFG hp
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, j, hH i hiw j hj hij hiH, haj⟩, hxa⟩

end TopologyByExample.Forcing.FreeBranches
