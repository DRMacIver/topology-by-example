/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.LiftMaster

/-!
# Stationary sets from intermediate models survive the tail

Only properness of the iteration and the ℵ₂ chain condition on
the prefix are needed. No hypothesis about properness of a quotient
in a larger model enters the proof.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open ENS PartitionTight PPointLimit TreePromises

variable {θ K D R z δ S W₀ : ZFSet.{u}} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Prefix


open ClubNames

variable {β : ZFSet.{u}} {I : CSIterSpec M κ} {hβ : β ∈ insert κ κ}
  (hp : CSIterAllProper M I) (hc : HasAleph2CC M.carrier (csIterPoset M I hβ))
  (hg : IsGeneric (full I) G)

include hp hc hg

/-- A prefix mark in S and a final club hit at the same height. -/
theorem simultaneous (hs : IsStationaryIn (M.extend _ (generic hg hβ)).carrier S)
    (he : ∀ i, i ∈ S ↔ i ∈ aleph1In M.carrier ∧
      ∃ d ∈ before I hβ G, ZFSet.pair d i ∈ B)
    (hr : R ∈ M.carrier) (hpg : p ∈ G) (hh : Hits (full I) R (aleph1In M.carrier) p)
    (hqg : q ∈ G) (hqp : (full I).Le q p) :
    ∃ t, (full I).Le t q ∧ ∃ δ ∈ aleph1In M.carrier, ZFSet.omega ∈ δ ∧ Hits (full I) R δ t ∧
      ∃ d ∈ (csIterPoset M I hβ).P, (full I).Le t d ∧ ZFSet.pair d δ ∈ B := by
  let A := csIterPoset M I hβ
  let Q := full I
  have hb := csIter_mem_M I hβ
  have hj := generic hg hβ
  have hpr := csIter_isProper_of_shelahIH I hβ (csIter_shelah_extension I hp hβ)
  have h₁ := proper_preserves_aleph1 M A hpr hj
  have hcm := check_mem A.one_mem (trans Q.P_mem (hg.subset hqg))
  obtain ⟨θ, K, H, hδ, h, a, hag, ha⟩ := at_stationary hj hc h₁ hs
    [powersetIn M.carrier Q.P, Q.P, Q.le, β, check A.one q, R, p] (by
      simp [powersetIn_mem Q.P_mem, Q.P_mem, Q.le_mem, hb, hcm, hr,
        trans Q.P_mem (hg.subset hpg)])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at h
  obtain ⟨hpow, hP, hl, hbk, hck, hrk, hpk⟩ := h
  obtain ⟨hδ₁, d, hdg, hd⟩ := (he _).mp hδ
  obtain ⟨b, hbg, hba, hbd⟩ := hj.directed hag hdg
  obtain ⟨r, _, hrb, hrq⟩ := hj.directed hbg (restrict_mem hg hqg)
  obtain ⟨t, htq, htr, ht⟩ := lift_master hp H hpow hP hl hbk (hg.subset hqg)
    hck hrq (master_mono ha (hrb.trans hba))
  have hrd := hrb.trans hbd
  exact ⟨t, htq, _, hδ₁, ZFSet.mem_inter.mpr ⟨H.omega_mem hP, omega_mem_aleph1In⟩,
    master_hits Q H hP hl hrk hpk hh (htq.trans hqp) ht, d, hdg.1, htr.trans
      ((csIter_le_iff_of_mem I hβ (ZFSet.mem_insert _ _) (csIter_subset_kappa I hβ)
        hrd.mem_left hrd.mem_right).mpr hrd), hd⟩

/-- Stationarity transfers from any ℵ₂-cc prefix to the full proper iteration. -/
theorem stationary (hS : S ∈ (M.extend _ (generic hg hβ)).carrier)
    (hs : IsStationaryIn (M.extend _ (generic hg hβ)).carrier S) :
    IsStationaryIn (M.extend _ hg).carrier S := by
  let A := csIterPoset M I hβ
  let Q := full I
  have hj := generic hg hβ
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have ha := A.P_mem
  have hpr := csIter_isProper_of_shelahIH I hβ (csIter_shelah_extension I hp hβ)
  have h₀ := proper_preserves_aleph1 M A hpr hj
  have h₁ := csIter_preserves_aleph1 I hp hg
  have hsub : S ⊆ aleph1In M.carrier := h₀ ▸ hs.1
  obtain ⟨B, hb, he⟩ := HighDiamond.ground_relation hj ho hS hsub
  refine ⟨h₁.symm ▸ hsub, fun C hC hcl ↦ ?_⟩
  unfold IsClubIn IsClubInAt at hcl
  rw [h₁] at hcl
  obtain ⟨R, hr, he'⟩ := HighDiamond.ground_relation hg ho hC hcl.1
  obtain ⟨p, hpg, hh⟩ := hits_in_filter Q hg hr (by
    intro i hi
    obtain ⟨j, hj, hij⟩ := hcl.2.1 _ hi
    exact ⟨_, hcl.1 hj, hij, ((he' j).mp hj).2⟩)
  let Good (t : ZFSet.{u}) := ∃ δ ∈ aleph1In M.carrier, ZFSet.omega ∈ δ ∧ Hits Q R δ t ∧
    ∃ d ∈ A.P, Q.Le t d ∧ ZFSet.pair d δ ∈ B
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hl := Q.le_mem
  have hd : Definable1 M.carrier Good := by
    unfold Good ForcingPoset.Le
    zfdef [hits_def Q hr]
  by_cases hy : ∃ t ∈ G, Good t
  · obtain ⟨t, ht, δ, hδ, hwδ, hhit, d, hda, htd, hd⟩ := hy
    exact ⟨δ, (he _).mpr ⟨hδ, d, ⟨hda, hg.upward ht htd.mem_right htd⟩, hd⟩,
      hcl.2.2 _ hδ (fun h ↦ ZFSet.notMem_empty _ (h ▸ hwδ))
        (closed_hit Q hg hr hδ ht hhit he')⟩
  push Not at hy
  obtain ⟨a, hag, hno⟩ := avoids hg hd hy
  obtain ⟨q, hqg, hqa, hqp⟩ := hg.directed hag hpg
  obtain ⟨t, ht, h⟩ := simultaneous hp hc hg hs he hr hpg hh hqg hqp
  exact (hno _ (ht.trans hqa) h).elim

end Prefix

end TopologyByExample.Forcing.TightIteration
