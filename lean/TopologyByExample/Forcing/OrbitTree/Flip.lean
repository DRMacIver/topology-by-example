/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Flips of binary sequences

Toggle the bits at the coordinates in a given set. This commutes with restriction
and takes symmetric difference to composition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTree

open TransitiveModel SouslinPair

variable {V : Set ZFSet.{u}} [TransitiveModel V] {g h t s α β ξ b : ZFSet.{u}}

/-- Flip precisely the coordinates of a binary sequence that belong to `g`. -/
def flip (g t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i c ↦ c = zfNat 1 ↔ (i ∈ g ↔ ZFSet.pair i (zfNat 1) ∉ t))
    (dom t) (zfNat 2)

theorem flip_mem (hg : g ∈ V) (ht : t ∈ V) : flip g t ∈ V := by
  have h1 : zfNat.{u} 1 ∈ V := zfNat_mem 1
  exact pairSep_mem (by zfdef) (dom_mem ht) (zfNat_mem 2)

theorem mem_flip : ZFSet.pair ξ b ∈ flip g t ↔ ξ ∈ dom t ∧ b ∈ zfNat 2 ∧
    (b = zfNat 1 ↔ (ξ ∈ g ↔ ZFSet.pair ξ (zfNat 1) ∉ t)) :=
  pair_mem_pairSep

theorem one_flip (hξ : ξ ∈ dom t) :
    ZFSet.pair ξ (zfNat 1) ∈ flip g t ↔ (ξ ∈ g ↔ ZFSet.pair ξ (zfNat 1) ∉ t) := by
  rw [mem_flip, and_iff_right hξ, and_iff_right (mem_zfNat_two_iff.mpr (.inr rfl)),
    eq_self, true_iff]

theorem bin_flip (g t : ZFSet.{u}) : Bin (dom t) (flip g t) := by
  classical
  refine Bin.mk ?_ (fun ξ hξ ↦ ?_) ?_
  · intro z hz
    obtain ⟨i, hi, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨i, hi, c, hc, rfl⟩
  · by_cases h : ξ ∈ g ↔ ZFSet.pair ξ (zfNat 1) ∉ t
    · exact ⟨_, (one_flip hξ).mpr h⟩
    exact ⟨∅, mem_flip.mpr ⟨hξ, mem_zfNat_two_iff.mpr (.inl rfl),
      iff_of_false zfNat_one_ne_empty.symm h⟩⟩
  intro ξ b c hb hc
  obtain ⟨-, hb, hb'⟩ := mem_flip.mp hb
  obtain ⟨-, hc, hc'⟩ := mem_flip.mp hc
  have h := hb'.trans hc'.symm
  rcases mem_zfNat_two_iff.mp hb with rfl | rfl
  · exact ((mem_zfNat_two_iff.mp hc).resolve_right
      (fun he ↦ zfNat_one_ne_empty (h.mpr he).symm)).symm
  exact (h.mp rfl).symm

theorem dom_flip : dom (flip g t) = dom t := (bin_flip g t).dom_eq

/-- Extension of nodes is respected by the simultaneous flip. -/
theorem flip_mono (hs : Bin α s) (ht : Bin β t) (hst : s ⊆ t) (g : ZFSet.{u}) :
    flip g s ⊆ flip g t := by
  intro z hz
  obtain ⟨ξ, hξ, b, hb, rfl⟩ := (bin_flip g s).cases hz
  have hξ' : ξ ∈ α := hs.dom_eq ▸ hξ
  have he : ZFSet.pair ξ (zfNat 1) ∈ t ↔ ZFSet.pair ξ (zfNat 1) ∈ s :=
    ⟨hs.mem_of_subset ht hst hξ', fun h ↦ hst h⟩
  exact mem_flip.mpr ⟨ht.dom_eq.symm ▸ hs.dom_subset ht hst hξ', hb, by
    rw [he]
    exact (mem_flip.mp hz).2.2⟩

private theorem same_bit (ht : Bin α t) (hξ : ξ ∈ dom t) (hb : b ∈ zfNat 2) :
    ZFSet.pair ξ b ∈ t ↔ (b = zfNat 1 ↔ ZFSet.pair ξ (zfNat 1) ∈ t) := by
  refine ⟨fun h ↦ ⟨fun he ↦ he ▸ h, ht.uniq h⟩, fun h ↦ ?_⟩
  obtain ⟨c, hc⟩ := ht.total (ht.dom_eq ▸ hξ)
  rcases mem_zfNat_two_iff.mp hb with rfl | rfl
  · rcases mem_zfNat_two_iff.mp (ht.digit hc) with rfl | rfl
    exacts [hc, (zfNat_one_ne_empty (h.mpr hc).symm).elim]
  exact h.mp rfl

theorem fixed_bit (ht : Bin α t) (h : ξ ∉ g) (hb : b ∈ zfNat 2) :
    ZFSet.pair ξ b ∈ flip g t ↔ ZFSet.pair ξ b ∈ t := by
  by_cases hξ : ξ ∈ dom t
  · simp only [mem_flip, hξ, hb, h, false_iff, not_not, true_and]
    exact (same_bit ht hξ hb).symm
  exact iff_of_false (fun he ↦ hξ (mem_flip.mp he).1) fun he ↦ hξ (mem_dom.mpr ⟨_, he⟩)

theorem flip_fixed (ht : Bin α t) (h : ∀ ξ ∈ α, ξ ∉ g) : flip g t = t := by
  ext z
  constructor
  · intro hz
    obtain ⟨i, hi, c, hc, rfl⟩ := (bin_flip g t).cases hz
    exact (fixed_bit ht (h i (ht.dom_eq ▸ hi)) hc).mp hz
  intro hz
  obtain ⟨i, hi, c, hc, rfl⟩ := ht.cases hz
  exact (fixed_bit ht (h i hi) hc).mpr hz

theorem flip_flip (g h t : ZFSet.{u}) : flip g (flip h t) = flip ((g \ h) ∪ (h \ g)) t := by
  have he (i c : ZFSet.{u}) : ZFSet.pair i c ∈ flip g (flip h t) ↔
      ZFSet.pair i c ∈ flip ((g \ h) ∪ (h \ g)) t := by
    rw [mem_flip, mem_flip (g := (g \ h) ∪ (h \ g)), dom_flip]
    by_cases hi : i ∈ dom t
    · rw [one_flip hi, ZFSet.mem_union, ZFSet.mem_sdiff, ZFSet.mem_sdiff]
      tauto
    simp [hi]
  ext z
  constructor
  · intro hz
    obtain ⟨i, -, c, -, rfl⟩ := (bin_flip g (flip h t)).cases hz
    exact (he i c).mp hz
  intro hz
  obtain ⟨i, -, c, -, rfl⟩ := (bin_flip _ t).cases hz
  exact (he i c).mpr hz

end TopologyByExample.Forcing.OrbitTree
