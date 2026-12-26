/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Poset
public import TopologyByExample.Forcing.OstaszewskiModels.Runs
public import TopologyByExample.Forcing.DiamondModels.Image
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Permuting finite sequences level by level

An involution of the alphabet at each level gives an involution of the set of finite sequences. If
at each level all but finitely many numbers are fixed, then the image of a Miller tree is a Miller
tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel Runs

variable {A r s t u n i j : ZFSet.{u}}

/-- The set `r` gives an involution of `A` for each number. -/
structure IsLevelwise (A r : ZFSet.{u}) : Prop where
  sub : ∀ {n i j}, Tr r n i j → n ∈ ZFSet.omega ∧ i ∈ A ∧ j ∈ A
  total : ∀ n ∈ ZFSet.omega, ∀ i ∈ A, ∃ j, Tr r n i j
  unique : ∀ {n i j j'}, Tr r n i j → Tr r n i j' → j = j'
  symm : ∀ {n i j}, Tr r n i j → Tr r n j i

/-- The image of a sequence. -/
noncomputable def turn (A r s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun n j ↦ ∃ i ∈ A, ZFSet.pair n i ∈ s ∧ Tr r n i j) ZFSet.omega A

/-- The graph of the map `turn` on the finite sequences. -/
noncomputable def turns (A r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun s t ↦ (∀ n ∈ ZFSet.omega, ∀ j ∈ A, ZFSet.pair n j ∈ t →
    ∃ i ∈ A, ZFSet.pair n i ∈ s ∧ ZFSet.pair n (ZFSet.pair i j) ∈ r) ∧
    ∀ n ∈ ZFSet.omega, ∀ j ∈ A, ∀ i ∈ A, ZFSet.pair n i ∈ s →
      ZFSet.pair n (ZFSet.pair i j) ∈ r → ZFSet.pair n j ∈ t) (finSeqs A) (finSeqs A)

theorem turns_mem {V : Set ZFSet.{u}} [TransitiveModel V] (hA : A ∈ V) (hr : r ∈ V) :
    turns A r ∈ V := by
  have hF := finSeqs_mem_of_mem hA
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  exact pairSep_mem (by zfdef) hF hF

section

variable (h : IsLevelwise A r)

include h

theorem mem_turn (_ : s ∈ finSeqs A) :
    ZFSet.pair n j ∈ turn A r s ↔ ∃ i, ZFSet.pair n i ∈ s ∧ Tr r n i j := by
  rw [turn, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨n', -, j', -, he, i, -, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨i, h⟩
  · rintro ⟨i, hi, hij⟩
    obtain ⟨h1, h2, h3⟩ := h.sub hij
    exact ⟨n, h1, j, h3, rfl, i, h2, hi, hij⟩

theorem turn_isFunc {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hs : ZFSet.IsFunc m A s) :
    ZFSet.IsFunc m A (turn A r s) := by
  have hsF : s ∈ finSeqs A := mem_finSeqs.mpr ⟨m, hm, hs⟩
  refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨n, hn, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨i, hi, -⟩ := (mem_turn h hsF).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hs.1 hi)).1, hj⟩
  · obtain ⟨i, hi, hu⟩ := hs.2 n hn
    obtain ⟨j, hj⟩ := h.total n (isOrdinal_omega.isTransitive.mem_trans hn hm) i
      (ZFSet.pair_mem_prod.mp (hs.1 hi)).2
    refine ⟨j, (mem_turn h hsF).mpr ⟨i, hi, hj⟩, fun j' hj' ↦ ?_⟩
    obtain ⟨i', hi', h'⟩ := (mem_turn h hsF).mp hj'
    obtain rfl := hu i' hi'
    exact h.unique h' hj

theorem turn_mem (hs : s ∈ finSeqs A) : turn A r s ∈ finSeqs A := by
  obtain ⟨m, hm, hs⟩ := mem_finSeqs.mp hs
  exact mem_finSeqs.mpr ⟨m, hm, turn_isFunc h hm hs⟩

theorem dom_turn (hs : s ∈ finSeqs A) : dom (turn A r s) = dom s := by
  obtain ⟨m, hm, hs⟩ := mem_finSeqs.mp hs
  rw [dom_eq_of_isFunc hs, dom_eq_of_isFunc (turn_isFunc h hm hs)]

omit h in
theorem ext_seq (hs : s ∈ finSeqs A) (ht : t ∈ finSeqs A)
    (h : ∀ n j, ZFSet.pair n j ∈ s ↔ ZFSet.pair n j ∈ t) : s = t := by
  obtain ⟨m, -, hs⟩ := mem_finSeqs.mp hs
  obtain ⟨m', -, ht⟩ := mem_finSeqs.mp ht
  ext z
  constructor
  · intro hz
    obtain ⟨n, -, j, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
    exact (h n j).mp hz
  · intro hz
    obtain ⟨n, -, j, -, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
    exact (h n j).mpr hz

theorem turn_turn (hs : s ∈ finSeqs A) : turn A r (turn A r s) = s := by
  refine ext_seq (turn_mem h (turn_mem h hs)) hs fun n j ↦ ?_
  rw [mem_turn h (turn_mem h hs)]
  constructor
  · rintro ⟨i, hi, hij⟩
    obtain ⟨k, hk, hki⟩ := (mem_turn h hs).mp hi
    exact h.unique (h.symm hki) hij ▸ hk
  · intro hj
    obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp hs
    have h1 := ZFSet.pair_mem_prod.mp (hsf.1 hj)
    obtain ⟨i, hi⟩ := h.total n (isOrdinal_omega.isTransitive.mem_trans h1.1 hm) j h1.2
    exact ⟨i, (mem_turn h hs).mpr ⟨j, hj, hi⟩, h.symm hi⟩

theorem turn_mono (hs : s ∈ finSeqs A) (ht : t ∈ finSeqs A) (hst : s ⊆ t) :
    turn A r s ⊆ turn A r t := fun z hz ↦ by
  obtain ⟨n, -, j, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  obtain ⟨i, hi, hij⟩ := (mem_turn h hs).mp hz
  exact (mem_turn h ht).mpr ⟨i, hst hi, hij⟩

theorem pair_mem_turns : ZFSet.pair s t ∈ turns A r ↔ s ∈ finSeqs A ∧ t = turn A r s := by
  rw [turns, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨s', hs, t', ht, he, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨hs, ext_seq ht (turn_mem h hs) fun n j ↦ ?_⟩
    rw [mem_turn h hs]
    constructor
    · intro hj
      obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
      have h3 := ZFSet.pair_mem_prod.mp (htf.1 hj)
      obtain ⟨i, -, h4⟩ := h1 n (isOrdinal_omega.isTransitive.mem_trans h3.1 hm) j h3.2 hj
      exact ⟨i, h4⟩
    · rintro ⟨i, hi, hij⟩
      obtain ⟨h3, h4, h5⟩ := h.sub hij
      exact h2 n h3 j h5 i h4 hi hij
  · rintro ⟨hs, rfl⟩
    refine ⟨s, hs, _, turn_mem h hs, rfl, fun n _ j _ hj ↦ ?_, fun n _ j _ i _ hi hij ↦
      (mem_turn h hs).mpr ⟨i, hi, hij⟩⟩
    obtain ⟨i, hi, hij⟩ := (mem_turn h hs).mp hj
    exact ⟨i, (h.sub hij).2.1, hi, hij⟩

/-- The map `turn` is an involution. -/
theorem turns_isInvolution : IsInvolution (finSeqs A) (turns A r) where
  sub z hz := by
    obtain ⟨s, hs, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩
  total s hs := ⟨_, (pair_mem_turns h).mpr ⟨hs, rfl⟩⟩
  unique h1 h2 := ((pair_mem_turns h).mp h1).2.trans ((pair_mem_turns h).mp h2).2.symm
  symm h1 := by
    obtain ⟨hs, rfl⟩ := (pair_mem_turns h).mp h1
    exact (pair_mem_turns h).mpr ⟨turn_mem h hs, (turn_turn h hs).symm⟩

theorem mem_img_turns {T : ZFSet.{u}} :
    t ∈ img (finSeqs A) (turns A r) T ↔ t ∈ finSeqs A ∧ turn A r t ∈ T := by
  rw [(turns_isInvolution h).mem_img]
  constructor
  · rintro ⟨s, hsT, hst⟩
    obtain ⟨hs, rfl⟩ := (pair_mem_turns h).mp hst
    exact ⟨turn_mem h hs, (turn_turn h hs).symm ▸ hsT⟩
  · rintro ⟨ht, h'⟩
    exact ⟨_, h', (pair_mem_turns h).mpr ⟨turn_mem h ht, (turn_turn h ht).symm⟩⟩

end

/-! ### Miller trees -/

section Miller

variable (h : IsLevelwise ZFSet.omega r)

include h

theorem turn_snoc (hs : s ∈ finSeqs ZFSet.omega) (hij : Tr r (dom s) i j) :
    turn ZFSet.omega r (snoc s i) = snoc (turn ZFSet.omega r s) j := by
  obtain ⟨-, hi, hj⟩ := h.sub hij
  refine ext_seq (turn_mem h (snoc_mem_finSeqs hs hi)) (snoc_mem_finSeqs (turn_mem h hs) hj)
    fun n k ↦ ?_
  rw [mem_turn h (snoc_mem_finSeqs hs hi), mem_snoc, mem_turn h hs, dom_turn h hs]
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

/-- **The poset of Miller trees is symmetric.** -/
theorem miller_symmetric {V : Set ZFSet.{u}} [TransitiveModel V] (hr : r ∈ V)
    (hfix : ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i → Tr r n i i) :
    Symmetric (millerPoset V) (finSeqs ZFSet.omega) (turns ZFSet.omega r) where
  sub T hT := (mem_millerP.mp hT).2.1
  le S T := millerPoset_le_iff.trans
    (and_congr mem_millerP.symm (and_congr_left' mem_millerP.symm))
  img T hT := by
    obtain ⟨hTV, hTF, h0, h1, h2, h3⟩ := mem_millerP.mp hT
    have hw : ZFSet.omega.{u} ∈ V := omega_mem
    have hF := finSeqs_mem_of_mem hw
    have hR := turns_mem hw hr
    have hsplit {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) (hs : MillerSplit T t) :
        MillerSplit (img (finSeqs ZFSet.omega) (turns ZFSet.omega r) T)
          (turn ZFSet.omega r t) := fun N hN ↦ by
      obtain ⟨k, hk, hkf⟩ := hfix (dom t) (finSeqs_dom_mem_omega ht)
      obtain ⟨N', hN', h4⟩ : ∃ N' ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, N' ∈ i → N ∈ i ∧ k ∈ i := by
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hN
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
        refine ⟨zfNat (max a b), zfNat_mem_omega _, fun i hiw hi ↦ ?_⟩
        obtain ⟨c, rfl⟩ := mem_omega_iff.mp hiw
        have := zfNat_mem_iff.mp hi
        exact ⟨zfNat_mem_iff.mpr (by omega), zfNat_mem_iff.mpr (by omega)⟩
      obtain ⟨i, hi, hNi, hT⟩ := hs N' hN'
      obtain ⟨h5, h6⟩ := h4 i hi hNi
      have h7 := turn_snoc h ht (hkf i hi h6)
      refine ⟨i, hi, h5, (mem_img_turns h).mpr ⟨snoc_mem_finSeqs (turn_mem h ht) hi, ?_⟩⟩
      rwa [← h7, turn_turn h (snoc_mem_finSeqs ht hi)]
    refine mem_millerP.mpr ⟨sep_mem_of_definable (by zfdef) hF, ZFSet.sep_subset, ?_,
      fun t ht v hv hvt ↦ ?_, fun t ht ↦ ?_, fun t ht i hi j hj hij h4 h5 ↦ ?_⟩
    · have h4 := empty_mem_finSeqs_omega.{u}
      refine (mem_img_turns h).mpr ⟨h4, h1 _ h0 _ (turn_mem h h4) fun z hz ↦ ?_⟩
      obtain ⟨n, -, j, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨i, hi, -⟩ := (mem_turn h h4).mp hz
      exact (ZFSet.notMem_empty _ hi).elim
    · obtain ⟨h4, h5⟩ := (mem_img_turns h).mp ht
      exact (mem_img_turns h).mpr ⟨hv, h1 _ h5 _ (turn_mem h hv) (turn_mono h hv h4 hvt)⟩
    · obtain ⟨h4, h5⟩ := (mem_img_turns h).mp ht
      obtain ⟨v, hv, htv, hvs⟩ := h2 _ h5
      have hvF := hTF hv
      refine ⟨_, (mem_img_turns h).mpr ⟨turn_mem h hvF, (turn_turn h hvF).symm ▸ hv⟩, ?_,
        hsplit hvF hvs⟩
      have h6 := turn_mono h (turn_mem h h4) hvF htv
      rwa [turn_turn h h4] at h6
    · obtain ⟨htF, h6⟩ := (mem_img_turns h).mp ht
      have hd := finSeqs_dom_mem_omega htF
      obtain ⟨i', hi'⟩ := h.total _ hd i hi
      obtain ⟨j', hj'⟩ := h.total _ hd j hj
      have h7 := ((mem_img_turns h).mp h4).2
      have h8 := ((mem_img_turns h).mp h5).2
      rw [turn_snoc h htF hi'] at h7
      rw [turn_snoc h htF hj'] at h8
      have h9 := hsplit (turn_mem h htF) (h3 _ h6 i' (h.sub hi').2.2 j' (h.sub hj').2.2
        (fun he ↦ hij (h.unique (h.symm hi') (h.symm (he ▸ hj')))) h7 h8)
      rwa [turn_turn h htF] at h9

end Miller

end TopologyByExample.Forcing.DiamondModels
