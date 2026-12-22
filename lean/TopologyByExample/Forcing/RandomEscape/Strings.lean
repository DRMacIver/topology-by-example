/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Real
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.FSRandom.TreeSpec

/-!
# Complementing the bits of binary strings

Complementing every bit preserves the prefix order and permutes the strings
at each level. Its graph belongs to the ground model and the induced map on
trees preserves pruning and measure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel

variable {s t i b T U : ZFSet.{u}}

/-- The involution interchanging zero and one on the set of bits. -/
def swapBit (b : ZFSet.{u}) :=
  open Classical in if b = zfNat 0 then zfNat.{u} 1 else zfNat 0

private theorem swap_zero : swapBit (zfNat.{u} 0) = zfNat 1 :=
  ite_eq_left rfl

private theorem swap_one : swapBit (zfNat.{u} 1) = zfNat 0 :=
  ite_eq_right fun h ↦ Nat.one_ne_zero (zfNat_injective h)

private theorem swap_mem (hb : b ∈ zfNat 2) : swapBit b ∈ zfNat 2 := by
  rcases mem_zfNat_two.mp hb with rfl | rfl
  · rw [swap_zero]; exact mem_zfNat_two.mpr (Or.inr rfl)
  · rw [swap_one]; exact mem_zfNat_two.mpr (Or.inl rfl)

private theorem swap_swap (hb : b ∈ zfNat 2) : swapBit (swapBit b) = b := by
  rcases mem_zfNat_two.mp hb with rfl | rfl <;> simp only [swap_zero, swap_one]

/-- The string with each bit complemented. -/
def flip (s : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ∃ i b, p = ZFSet.pair i b ∧ ZFSet.pair i (swapBit b) ∈ s)
    (ZFSet.prod ZFSet.omega (zfNat 2))

private theorem flip_sub (s : ZFSet.{u}) : flip s ⊆ ZFSet.prod ZFSet.omega (zfNat 2) :=
  ZFSet.sep_subset

private theorem pair_mem_flip (hi : i ∈ ZFSet.omega) (hb : b ∈ zfNat 2) :
    ZFSet.pair i b ∈ flip s ↔ ZFSet.pair i (swapBit b) ∈ s := by
  rw [flip, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, x, y, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact h'
  exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩, _, _, rfl, h⟩

private theorem bits_ext (hs : s ⊆ ZFSet.prod ZFSet.omega (zfNat 2))
    (ht : t ⊆ ZFSet.prod ZFSet.omega (zfNat 2))
    (h : ∀ i ∈ ZFSet.omega, ∀ b ∈ zfNat 2, ZFSet.pair i b ∈ s ↔ ZFSet.pair i b ∈ t) :
    s = t := by
  apply ZFSet.ext
  intro p
  constructor
  · intro hp
    obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
    exact (h i hi b hb).mp hp
  intro hp
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ht hp)
  exact (h i hi b hb).mpr hp

private theorem string_sub (hs : s ∈ rndBinSeqs) :
    s ⊆ ZFSet.prod ZFSet.omega (zfNat 2) := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  intro p hp
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hi, hb⟩

private theorem flip_empty : flip (∅ : ZFSet.{u}) = ∅ := by
  apply ZFSet.ext
  intro p
  simp only [flip, ZFSet.mem_sep, ZFSet.notMem_empty, and_false, exists_false]

private theorem flip_insert (hi : i ∈ ZFSet.omega) (hb : b ∈ zfNat 2) (s : ZFSet.{u}) :
    flip (insert (ZFSet.pair i b) s) = insert (ZFSet.pair i (swapBit b)) (flip s) := by
  apply bits_ext (flip_sub _)
  · intro p hp
    rcases ZFSet.mem_insert_iff.mp hp with rfl | h
    · exact ZFSet.pair_mem_prod.mpr ⟨hi, swap_mem hb⟩
    exact (ZFSet.mem_sep.mp h).1
  intro j hj c hc
  rw [pair_mem_flip hj hc, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff,
    pair_mem_flip hj hc, ZFSet.pair_inj, ZFSet.pair_inj]
  have he : swapBit c = b ↔ c = swapBit b :=
    ⟨fun h ↦ (swap_swap hc).symm.trans (congrArg swapBit h),
      fun h ↦ (congrArg swapBit h).trans (swap_swap hb)⟩
  rw [he]

private theorem flip_vec {n : ℕ} (v : Fin n → Bool) :
    flip (rndOfFinBool.{u} v) = rndOfFinBool (fun i ↦ !(v i)) := by
  induction n with
  | zero => exact flip_empty
  | succ n ih =>
    let w (i : Fin n) := v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
    rw [rndOfFinBool, rndOfFinBool]
    have hb : (if v ⟨n, Nat.lt_succ_self n⟩ then zfNat.{u} 1 else ∅) ∈ zfNat 2 := by
      split
      · exact mem_zfNat_two.mpr (Or.inr rfl)
      · exact mem_zfNat_two.mpr (Or.inl rfl)
    rw [flip_insert (zfNat_mem_omega n) hb, ih w]
    cases v ⟨n, Nat.lt_succ_self n⟩
    · exact congrArg (fun z ↦ insert (ZFSet.pair (zfNat n) z)
        (rndOfFinBool (fun i ↦ !(w i)))) swap_zero
    · exact congrArg (fun z ↦ insert (ZFSet.pair (zfNat n) z)
        (rndOfFinBool (fun i ↦ !(w i)))) swap_one

/-- Bit complementation stays in the set of binary strings. -/
theorem flip_mem (hs : s ∈ rndBinSeqs) : flip s ∈ rndBinSeqs := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨v, rfl⟩ := exists_rndOfFinBool hf
  rw [flip_vec]
  exact (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel _)).1

/-- Bit complementation is an involution on binary strings. -/
theorem flip_flip (hs : s ∈ rndBinSeqs) : flip (flip s) = s := by
  apply bits_ext (flip_sub _) (string_sub hs)
  intro i hi b hb
  rw [pair_mem_flip hi hb, pair_mem_flip hi (swap_mem hb), swap_swap hb]

/-- Complementation preserves the length of a string. -/
theorem dom_flip (hs : s ∈ rndBinSeqs) : dom (flip s) = dom s := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨v, rfl⟩ := exists_rndOfFinBool hf
  rw [flip_vec, dom_eq_of_isFunc (rndOfFinBool_isFunc _), dom_eq_of_isFunc hf]

/-- The graph of bit complementation on the set of finite binary strings. -/
def flipGraph : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ s t, p = ZFSet.pair s t ∧ ∀ i ∈ ZFSet.omega,
    (ZFSet.pair i (zfNat 0) ∈ t ↔ ZFSet.pair i (zfNat 1) ∈ s) ∧
    (ZFSet.pair i (zfNat 1) ∈ t ↔ ZFSet.pair i (zfNat 0) ∈ s))
    (ZFSet.prod rndBinSeqs rndBinSeqs)

/-- Membership in the graph exactly expresses complementation of a string. -/
theorem pair_mem_flipGraph :
    ZFSet.pair s t ∈ flipGraph ↔ s ∈ rndBinSeqs ∧ t = flip s := by
  have h0 : zfNat.{u} 0 ∈ zfNat 2 := mem_zfNat_two.mpr (Or.inl rfl)
  have h1 : zfNat.{u} 1 ∈ zfNat 2 := mem_zfNat_two.mpr (Or.inr rfl)
  rw [flipGraph, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hs, ht⟩, x, y, h, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    refine ⟨hs, bits_ext (string_sub ht) (flip_sub _) ?_⟩
    intro i hi b hb
    rw [pair_mem_flip hi hb]
    rcases mem_zfNat_two.mp hb with rfl | rfl
    · rw [swap_zero]; exact (he i hi).1
    · rw [swap_one]; exact (he i hi).2
  rintro ⟨hs, rfl⟩
  refine ⟨⟨hs, flip_mem hs⟩, _, _, rfl, fun i hi ↦ ?_⟩
  rw [pair_mem_flip hi h0, pair_mem_flip hi h1, swap_zero, swap_one]
  exact ⟨Iff.rfl, Iff.rfl⟩

/-- The graph of complementation belongs to every transitive model. -/
theorem flipGraph_mem {M : Set ZFSet.{u}} [TransitiveModel M] : flipGraph ∈ M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hz := trans hw (zfNat_mem_omega 0)
  have ho := trans hw (zfNat_mem_omega 1)
  have h := (PureDelta0.bex_pair 0 (PureDelta0.ball 3
    (((PureDelta0.pair_mem 0 5 1).iff (PureDelta0.pair_mem 0 6 2)).and
      ((PureDelta0.pair_mem 0 6 1).iff (PureDelta0.pair_mem 0 5 2))))).toDefinable1
    (M := M) [ZFSet.omega, zfNat 0, zfNat 1] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro z (rfl | rfl | rfl) <;> assumption)
  refine sep_mem_of_definable (h.of_iff fun _ _ ↦ ?_) (prod_mem rndBinSeqs_mem rndBinSeqs_mem)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]

private theorem flip_restrict (s m : ZFSet.{u}) : flip (restrict s m) = restrict (flip s) m := by
  apply bits_ext (flip_sub _)
  · exact fun _ hp ↦ flip_sub s (mem_restrict.mp hp).1
  intro j hj c hc
  rw [pair_mem_flip hj hc, pair_mem_restrict, pair_mem_restrict, pair_mem_flip hj hc]

/-- The tree obtained by complementing every string in a tree. -/
def flipTree (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∃ t ∈ T, ZFSet.pair t s ∈ flipGraph) rndBinSeqs

/-- A transitive model containing the tree also contains its image. -/
theorem flipTree_mem {M : Set ZFSet.{u}} [TransitiveModel M] (hT : T ∈ M) : flipTree T ∈ M := by
  have h := (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1 (M := M)
    [T, flipGraph] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro x (rfl | rfl)
      · exact hT
      exact flipGraph_mem)
  refine sep_mem_of_definable (h.of_iff fun _ _ ↦ ?_) rndBinSeqs_mem
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]

/-- The complemented tree contains precisely the complements of the original strings. -/
theorem mem_iff_flip_mem_flipTree (hs : s ∈ rndBinSeqs) :
    s ∈ T ↔ flip s ∈ flipTree T := by
  constructor
  · intro h
    exact ZFSet.mem_sep.mpr ⟨flip_mem hs, s, h, pair_mem_flipGraph.mpr ⟨hs, rfl⟩⟩
  intro h
  obtain ⟨t, ht, hg⟩ := (ZFSet.mem_sep.mp h).2
  obtain ⟨hb, he⟩ := pair_mem_flipGraph.mp hg
  have he' : s = t := (flip_flip hs).symm.trans ((congrArg flip he).trans (flip_flip hb))
  exact he'.symm ▸ ht

/-- The relation saying the two trees correspond under complementation is symmetric. -/
theorem flip_symm (h : ∀ s ∈ rndBinSeqs, s ∈ T ↔ flip s ∈ U) :
    ∀ s ∈ rndBinSeqs, s ∈ U ↔ flip s ∈ T := by
  intro s hs
  have he := h _ (flip_mem hs)
  rw [flip_flip hs] at he
  exact he.symm

private theorem flip_pruned (hU : U ⊆ rndBinSeqs)
    (h : ∀ s ∈ rndBinSeqs, s ∈ T ↔ flip s ∈ U) (ht : rndIsPrunedTree T) :
    rndIsPrunedTree U := by
  refine ⟨⟨hU, ?_⟩, ?_, ?_⟩
  · intro s hs m hm hms
    have hb := hU hs
    have hr := rndBinSeqs_isPrunedTree.1.2 s hb m hm hms
    rw [flip_symm h _ hr, flip_restrict]
    exact ht.1.2 _ ((flip_symm h s hb).mp hs) _ hm ((dom_flip hb).symm ▸ hms)
  · have h0 := (h _ (ht.1.1 ht.2.1)).mp ht.2.1
    rwa [flip_empty] at h0
  intro s hs
  have hb := hU hs
  obtain ⟨b, hb2, hsb⟩ := ht.2.2 _ ((flip_symm h s hb).mp hs)
  have hdom : dom (flip s) ∈ ZFSet.omega := by
    obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp (flip_mem hb)
    rwa [dom_eq_of_isFunc hf]
  have hv := (h _ (ht.1.1 hsb)).mp hsb
  rw [flip_insert hdom hb2, flip_flip hb, dom_flip hb] at hv
  exact ⟨_, swap_mem hb2, hv⟩

/-- Complementation preserves the property of being a pruned tree. -/
theorem flip_pruned_iff (hT : T ⊆ rndBinSeqs) (hU : U ⊆ rndBinSeqs)
    (h : ∀ s ∈ rndBinSeqs, s ∈ T ↔ flip s ∈ U) :
    rndIsPrunedTree T ↔ rndIsPrunedTree U :=
  ⟨flip_pruned hU h, flip_pruned hT (flip_symm h)⟩

/-- Complementation preserves the measure of a tree, by permuting each level. -/
theorem flip_meas (h : ∀ s ∈ rndBinSeqs, s ∈ T ↔ flip s ∈ U) :
    fsRndMeas T = fsRndMeas U := by
  rw [fsRndMeas_eq_rndMeas, fsRndMeas_eq_rndMeas]
  unfold rndMeas rndDensity
  congr 1
  funext n
  let e (v : Fin n → Bool) := fun i ↦ !(v i)
  have he : Function.Involutive e := by
    intro v
    funext i
    exact Bool.not_not _
  have hc : (rndLevelSet T n).card = (rndLevelSet U n).card := by
    refine Finset.card_bijective e he.bijective ?_
    intro v
    rw [mem_rndLevelSet, mem_rndLevelSet, h _ (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).1,
      flip_vec]
  rw [hc]

/-- Complementation interchanges the two trees determined by a fixed bit. -/
theorem flip_bit (hs : s ∈ rndBinSeqs) (n : ZFSet.{u}) :
    s ∈ fsRndBitTree n (zfNat 0) ↔ flip s ∈ fsRndBitTree n (zfNat 1) := by
  simp only [fsRndBitTree, ZFSet.mem_sep, hs, flip_mem hs, true_and, dom_flip hs]
  apply forall_congr'
  intro hn
  obtain ⟨b, hb⟩ := mem_dom.mp hn
  have hw := (ZFSet.pair_mem_prod.mp (string_sub hs hb)).1
  have h1 : zfNat.{u} 1 ∈ zfNat 2 := mem_zfNat_two.mpr (Or.inr rfl)
  rw [pair_mem_flip hw h1, swap_one]

end TopologyByExample.Forcing.RandomEscape
