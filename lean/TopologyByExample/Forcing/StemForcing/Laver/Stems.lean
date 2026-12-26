/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Laver.Reading
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Proper.LaverDecision
import TopologyByExample.Forcing.StemForcing.Laver.Front
import TopologyByExample.Forcing.StemForcing.Laver.Runs

/-!
# Laver forcing is a forcing with stems

We prove that Laver forcing with the usual stems of Laver trees has the properties collected in
`Stemmed`. The immediate successors of the stem in a tree give a rich sequence: all sections of the
sequence are the set of these successors, and a set of natural numbers which meets it in an infinite
set contains the successors of the stem in a subtree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X t : ZFSet.{u}}

/-- Conditions with stems are trees. -/
theorem LaverStem.tree (h : LaverStem M X t) : IsLaverTree M X := mem_laverP.mp h.1

/-- Stems are finite sequences. -/
theorem LaverStem.seq (h : LaverStem M X t) : t ∈ finSeqs ZFSet.omega := h.tree.2.1 h.2.1

/-- Stems are definable. -/
theorem definable_laverStem : Definable2 M (LaverStem M) := by
  have h := definable2_laver_le_stem (finSeqs_omega_isLaverTree (M := M))
  have h' : Definable2 M fun X t ↦ (laverPoset M).Le X (finSeqs ZFSet.omega) ∧ IsLaverStem X t := by
    zfdef [h]
  refine h'.of_iff fun ρ _ ↦ and_congr_left fun _ ↦ ?_
  rw [mem_laverP, laverPoset_le_iff]
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, finSeqs_omega_isLaverTree, h.2.1⟩⟩

private theorem LaverStem.exists_succ (h : LaverStem M X t) (b : ℕ) :
    ∃ k > b, ∃ Y, (laverPoset M).Le Y X ∧ LaverStem M Y (snoc t (zfNat k)) := by
  obtain ⟨k, hk, hbk, h1⟩ := h.2.2.2 t h.2.1 (fun _ h ↦ h) (zfNat b) (zfNat_mem_omega b)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have := h.isCut h1 (subset_snoc _ _)
  exact ⟨k, zfNat_mem_iff.mp hbk, _, this.1, this.2.1⟩

/-- The immediate successors of the stem give a rich sequence. -/
private theorem LaverStem.exists_isRich (h : LaverStem M X t) :
    ∃ E ∈ M, IsRich (laverPoset M) (LaverStem M) X t E := by
  have hω := omega_mem (M := M)
  have hX := h.tree.1
  have ht : t ∈ M := trans (finSeqs_mem_of_mem hω) h.seq
  have hsn {i : ℕ} : DefTerm M (fun ρ ↦ snoc t (ρ i)) := .snoc (.const ht) (.var i)
  let E := ZFSet.pairSep (fun _ k ↦ snoc t k ∈ X) ZFSet.omega ZFSet.omega
  have hE {j k : ZFSet.{u}} : ZFSet.pair j k ∈ E ↔
      j ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧ snoc t k ∈ X := pair_mem_pairSep
  refine ⟨E, pairSep_mem (by zfdef [hsn]) hω hω, fun z hz ↦ ?_, fun j hj n hn ↦ ?_,
    fun j hj k hk h1 ↦ ?_, fun B hB h1 ↦ ?_⟩
  · obtain ⟨j, hj, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩
  · obtain ⟨k, hk, h2, h3⟩ := h.2.2.2 t h.2.1 (fun _ h ↦ h) n hn
    exact ⟨k, hk, h2, hE.mpr ⟨hj, hk, h3⟩⟩
  · have h2 := h.isCut (hE.mp h1).2.2 (subset_snoc _ _)
    exact ⟨_, h2.2.1.1, h2.1, h2.2.1⟩
  · obtain ⟨hBM, hBω⟩ := (mem_powersetIn hω).mp hB
    let Q (u : ZFSet.{u}) : Prop := u = t ∨ ∃ k ∈ B, snoc t k ⊆ u
    have hQ : Definable1 M Q := by unfold Q; zfdef [hsn]
    obtain ⟨W, hW, hWt, hWQ⟩ := laver_prune h.tree h.2 hQ (.inl rfl) fun u hu htu hQu n hn ↦ by
      rcases hQu with rfl | ⟨k, hk, hku⟩
      · obtain ⟨k, hk, h2, h3⟩ := h1 n hn n hn
        exact ⟨k, hBω hk, h2, (hE.mp h3).2.2, .inr ⟨k, hk, fun _ h ↦ h⟩⟩
      · obtain ⟨j, hj, h2, h3⟩ := h.2.2.2 u hu htu n hn
        exact ⟨j, hj, h2, h3, .inr ⟨k, hk, fun _ h ↦ subset_snoc _ _ (hku h)⟩⟩
    refine ⟨W, hW.mem_left, hW, ⟨hW.mem_left, hWt⟩, fun k hk Y hY hYW hYs ↦ ?_⟩
    have h4 := (laverPoset_le_iff.mp hYW).2.2 hYs.2.1
    have hs := snoc_mem_finSeqs h.seq hk
    rcases hWQ _ h4 (subset_snoc _ _) with h5 | ⟨k', hk', h5⟩
    · have := congrArg dom h5
      rw [dom_snoc h.seq hk] at this
      have h6 : dom t ∈ insert (dom t) (dom t) := ZFSet.mem_insert _ _
      rw [this] at h6
      exact (ZFSet.mem_irrefl _ h6).elim
    · have hk'' := hBω hk'
      have h6 := finSeqs_eq_of_subset_dom_eq (snoc_mem_finSeqs h.seq hk'') hs h5
        (by rw [dom_snoc h.seq hk, dom_snoc h.seq hk''])
      exact snoc_inj h.seq hk'' hk h6 ▸ hk'

/-- **Laver forcing is a forcing with stems.** -/
theorem stemmed_laver : Stemmed (laverPoset M) (LaverStem M) where
  definable := definable_laverStem
  mem h := h.1
  seq h := h.seq
  exists_stem X hX := by
    obtain ⟨t, ht⟩ := (mem_laverP.mp hX).2.2.2
    exact ⟨t, hX, ht⟩
  unique h h' := h.2.unique h.tree.2.1 h'.2
  exists_succ h b := h.exists_succ b
  reads h hU ht := h.laver_reads hU ht
  front h hD hd := h.exists_fronted hD hd
  rich h := h.exists_isRich
  run hL _ hR hstep _ _ _ h₀ := exists_laver_run hL hR (fun k hk v C z h n hn ↦ by
    obtain ⟨W, hW, hWv, h4⟩ := hstep k hk v C z h
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, hj, Y, hY, hYs⟩ := hWv.exists_succ n
    obtain ⟨C', z', h5, h6, h7⟩ := h4 _ (zfNat_mem_omega j) ⟨Y, hY, hYs⟩
    exact ⟨_, zfNat_mem_omega j, zfNat_mem_iff.mpr hj, C', z', h5,
      (laverPoset_le_iff.mp h6).2.2, h7⟩) h₀

end TopologyByExample.Forcing.RandomKept.Stem
