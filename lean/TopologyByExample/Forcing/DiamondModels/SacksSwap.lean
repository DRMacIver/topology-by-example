/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.Swap
public import TopologyByExample.Forcing.Examples.BucketDGCH
public import TopologyByExample.Forcing.Sacks.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Permuting finite binary sequences level by level

An involution of the two bits at each level gives an involution of the set of finite binary
sequences. The image of a perfect tree is a perfect tree. In particular this holds for the
involution which adds a fixed binary sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel Runs

variable {r s i j c n : ZFSet.{u}}

theorem turn_snoc_bit (h : IsLevelwise (zfNat 2) r) (hs : s ∈ rndBinSeqs)
    (hij : Tr r (dom s) i j) :
    turn (zfNat 2) r (snoc s i) = snoc (turn (zfNat 2) r s) j := by
  obtain ⟨-, hi, hj⟩ := h.sub hij
  refine ext_seq (turn_mem h (snoc_mem_rndBinSeqs hs hi)) (snoc_mem_rndBinSeqs (turn_mem h hs) hj)
    fun n k ↦ ?_
  rw [mem_turn h (snoc_mem_rndBinSeqs hs hi), mem_snoc, mem_turn h hs, dom_turn h hs]
  constructor
  · rintro ⟨l, hl, hlk⟩
    rcases mem_snoc.mp hl with he | hl
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact .inl (h.unique hlk hij ▸ rfl)
    · exact .inr ⟨l, hl, hlk⟩
  · rintro (he | ⟨l, hl, hlk⟩)
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨i, mem_snoc.mpr (.inl rfl), hij⟩
    · exact ⟨l, mem_snoc.mpr (.inr hl), hlk⟩

/-- **The poset of perfect trees is symmetric.** -/
theorem sacks_symmetric {V : Set ZFSet.{u}} [TransitiveModel V] (h : IsLevelwise (zfNat 2) r)
    (hr : r ∈ V) : Symmetric (sacksPoset V) rndBinSeqs (turns (zfNat 2) r) where
  sub T hT := (mem_sacksP.mp hT).2.1
  le S T := sacksPoset_le_iff.trans
    (and_congr mem_sacksP.symm (and_congr_left' mem_sacksP.symm))
  img T hT := by
    have hT := mem_sacksP.mp hT
    have hTV := hT.1
    have hF : rndBinSeqs ∈ V := rndBinSeqs_mem
    have hR := turns_mem (V := V) (trans omega_mem (zfNat_mem_omega 2)) hr
    refine mem_sacksP.mpr ⟨sep_mem_of_definable (by zfdef) hF, ZFSet.sep_subset, ?_,
      fun t ht v hv hvt ↦ ?_, fun t ht ↦ ?_⟩
    · have h4 := empty_mem_rndBinSeqs.{u}
      refine (mem_img_turns h).mpr ⟨h4, hT.prefix_mem hT.2.2.1
        (rndBinSeqs_subset_finSeqs (turn_mem h h4)) fun z hz ↦ ?_⟩
      obtain ⟨n, -, j, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨i, hi, -⟩ := (mem_turn h h4).mp hz
      exact (ZFSet.notMem_empty _ hi).elim
    · obtain ⟨h4, h5⟩ := (mem_img_turns h).mp ht
      have hv := prefix_mem_rndBinSeqs h4 hv hvt
      exact (mem_img_turns h).mpr ⟨hv, hT.prefix_mem h5
        (rndBinSeqs_subset_finSeqs (turn_mem h hv)) (turn_mono h hv h4 hvt)⟩
    · obtain ⟨h4, h5⟩ := (mem_img_turns h).mp ht
      obtain ⟨v, hv, htv, hvs⟩ := hT.exists_split h5
      have hvF := hT.2.1 hv
      have hs {b : ZFSet.{u}} (hb : b ∈ zfNat 2) :
          snoc (turn (zfNat 2) r v) b ∈ img rndBinSeqs (turns (zfNat 2) r) T := by
        have hsF := snoc_mem_rndBinSeqs (turn_mem h hvF) hb
        refine (mem_img_turns h).mpr ⟨hsF, ?_⟩
        obtain ⟨b', hb'⟩ := h.total _
          (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs (turn_mem h hvF))) b hb
        rw [turn_snoc_bit h (turn_mem h hvF) hb', turn_turn h hvF]
        rcases mem_zfNat_two_iff.mp (h.sub hb').2.2 with rfl | rfl
        exacts [hvs.1, hvs.2]
      refine ⟨_, (mem_img_turns h).mpr ⟨turn_mem h hvF, (turn_turn h hvF).symm ▸ hv⟩, ?_,
        hs empty_mem_zfNat_two, hs zfNat_one_mem_two⟩
      have h6 := turn_mono h (turn_mem h h4) hvF htv
      rwa [turn_turn h h4] at h6

/-- At the levels `n` with `c(n) = 1` the two bits are exchanged. -/
noncomputable def exchange (c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ i ∈ zfNat 2, ∃ j ∈ zfNat 2,
    z = ZFSet.pair n (ZFSet.pair i j) ∧ (ZFSet.pair n (zfNat 1) ∈ c ∧ i ≠ j ∨
      ¬ ZFSet.pair n (zfNat 1) ∈ c ∧ i = j))
    (ZFSet.prod ZFSet.omega (ZFSet.prod (zfNat 2) (zfNat 2)))

theorem exchange_mem {V : Set ZFSet.{u}} [TransitiveModel V] (hc : c ∈ V) : exchange c ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : zfNat.{u} 1 ∈ V := trans hw (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans hw (zfNat_mem_omega 2)
  unfold exchange
  generalize zfNat.{u} 1 = o at *
  generalize zfNat.{u} 2 = t at *
  exact sep_mem_of_definable (by zfdef) (prod_mem hw (prod_mem h2 h2))

theorem tr_exchange : Tr (exchange c) n i j ↔ n ∈ ZFSet.omega ∧ i ∈ zfNat 2 ∧ j ∈ zfNat 2 ∧
    (ZFSet.pair n (zfNat 1) ∈ c ∧ i ≠ j ∨ ¬ ZFSet.pair n (zfNat 1) ∈ c ∧ i = j) := by
  rw [Tr, exchange, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, n', hn, i', hi, j', hj, he, h⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hn, hi, hj, h⟩
  · exact fun ⟨hn, hi, hj, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩⟩,
      n, hn, i, hi, j, hj, rfl, h⟩

theorem exchange_levelwise : IsLevelwise (zfNat 2) (exchange c) where
  sub h := let h := tr_exchange.mp h; ⟨h.1, h.2.1, h.2.2.1⟩
  total n hn i hi := by
    by_cases hc : ZFSet.pair n (zfNat 1) ∈ c
    · rcases mem_zfNat_two_iff.mp hi with rfl | rfl
      · exact ⟨_, tr_exchange.mpr ⟨hn, hi, zfNat_one_mem_two, .inl ⟨hc, empty_ne_zfNat_one⟩⟩⟩
      · exact ⟨_, tr_exchange.mpr
          ⟨hn, hi, empty_mem_zfNat_two, .inl ⟨hc, empty_ne_zfNat_one.symm⟩⟩⟩
    · exact ⟨i, tr_exchange.mpr ⟨hn, hi, hi, .inr ⟨hc, rfl⟩⟩⟩
  unique {n i j j'} h h' := by
    obtain ⟨-, hi, hj, h⟩ := tr_exchange.mp h
    obtain ⟨-, -, hj', h'⟩ := tr_exchange.mp h'
    rcases h with ⟨hc, h⟩ | ⟨hc, h⟩ <;> rcases h' with ⟨hc', h'⟩ | ⟨hc', h'⟩
    · rcases mem_zfNat_two_iff.mp hi with rfl | rfl
      · exact ((mem_zfNat_two_iff.mp hj).resolve_left h.symm).trans
          ((mem_zfNat_two_iff.mp hj').resolve_left h'.symm).symm
      · exact ((mem_zfNat_two_iff.mp hj).resolve_right h.symm).trans
          ((mem_zfNat_two_iff.mp hj').resolve_right h'.symm).symm
    · exact (hc' hc).elim
    · exact (hc hc').elim
    · exact h.symm.trans h'
  symm h := by
    obtain ⟨hn, hi, hj, h⟩ := tr_exchange.mp h
    exact tr_exchange.mpr ⟨hn, hj, hi, h.imp (.imp_right Ne.symm) (.imp_right Eq.symm)⟩

end TopologyByExample.Forcing.DiamondModels
