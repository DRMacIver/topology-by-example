/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.MillerSplit
public import TopologyByExample.Forcing.Sacks.Tree
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Numbers read from a generic filter of perfect trees

Suppose that each sufficiently long finite binary sequence shows exactly one value at each number,
and that longer sequences show the same value. Then a generic filter of perfect trees gives exactly
one value to each number. We use this in two cases: the value at `n` is the `n`-th bit, or it is the
first `i < n` such that the bit at the code of `(n, i)` is `1`, and `n` if there is no such `i`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel Runs

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Sh T t n π : ZFSet.{u}}

/-- Each sufficiently long finite binary sequence shows exactly one value at each number. -/
structure IsReading (Sh : ZFSet.{u}) : Prop where
  mono : ∀ {s t n k}, s ∈ rndBinSeqs → t ∈ rndBinSeqs → n ∈ ZFSet.omega → k ∈ ZFSet.omega → s ⊆ t →
    Tr Sh s n k → Tr Sh t n k
  unique : ∀ {t n k k'}, t ∈ rndBinSeqs → n ∈ ZFSet.omega → k ∈ ZFSet.omega → k' ∈ ZFSet.omega →
    Tr Sh t n k → Tr Sh t n k' → k = k'
  total : ∀ n ∈ ZFSet.omega, ∃ N : ℕ, ∀ t ∈ rndBinSeqs, zfNat N ∈ dom t →
    ∃ k ∈ ZFSet.omega, Tr Sh t n k

omit [TransitiveModel V] in
/-- Each node of a perfect tree has long extensions in the tree. -/
theorem exists_long_sacks (hT : IsSacksTree V T) (ht : t ∈ T) (n : ℕ) :
    ∃ u ∈ T, t ⊆ u ∧ zfNat n ∈ dom u := by
  have hsn {u : ZFSet.{u}} (hu : u ∈ T) : dom (snoc u ∅) = insert (dom u) (dom u) :=
    dom_snoc (hT.subset_finSeqs hu) ZFSet.omega_zero
  induction n with
  | zero =>
    obtain ⟨u, hu, htu, hs⟩ := hT.exists_split ht
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hT.subset_finSeqs hu))
    refine ⟨_, hs.1, htu.trans (subset_snoc u ∅), ?_⟩
    rw [hsn hu, hm]
    exact zfNat_mem_iff.mpr (Nat.succ_pos m)
  | succ n ih =>
    obtain ⟨v, hv, htv, hn⟩ := ih
    obtain ⟨u, hu, hvu, hs⟩ := hT.exists_split hv
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hT.subset_finSeqs hu))
    have h := finSeqs_subset_dom_of_subset hvu hn
    refine ⟨_, hs.1, (htv.trans hvu).trans (subset_snoc u ∅), ?_⟩
    rw [hm] at h
    rw [hsn hu, hm]
    exact zfNat_mem_iff.mpr (Nat.succ_lt_succ (zfNat_mem_iff.mp h))

/-- **A generic filter of perfect trees reads exactly one value at each number.** -/
theorem reads_sacks (h : IsReading Sh) (hSh : Sh ∈ V) {H : Set ZFSet.{u}}
    (hH : IsGeneric (sacksPoset V) H) (hn : n ∈ ZFSet.omega) :
    ∃ l ∈ ZFSet.omega, Reads Sh H n l ∧ ∀ l' ∈ ZFSet.omega, Reads Sh H n l' → l' = l := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := (sacksPoset V).P_mem
  have hnV : n ∈ V := trans hw hn
  obtain ⟨N, hN⟩ := h.total n hn
  let D := ZFSet.sep (fun T ↦ ∃ l ∈ ZFSet.omega, ∀ t ∈ T, ∀ k ∈ ZFSet.omega,
    ZFSet.pair t (ZFSet.pair n k) ∈ Sh → k = l) (sacksPoset V).P
  have hD : D ∈ V := sep_mem_of_definable (by zfdef) hP
  obtain ⟨T, hT, hTD⟩ := hH.meets_dense D hD fun T hT ↦ by
    have hT := mem_sacksP.mp hT
    obtain ⟨t, ht, -, hnt⟩ := exists_long_sacks hT hT.2.2.1 N
    obtain ⟨k, hk, hkt⟩ := hN t (hT.2.1 ht) hnt
    refine ⟨_, ZFSet.mem_sep.mpr ⟨(sacksSubtree_le hT ht).mem_left, k, hk,
      fun s hs k' hk' hsk ↦ ?_⟩, sacksSubtree_le hT ht⟩
    obtain ⟨hsT, hst | hts⟩ := ZFSet.mem_sep.mp hs
    · exact h.unique (hT.2.1 ht) hn hk' hk
        (h.mono (hT.2.1 hsT) (hT.2.1 ht) hn hk' hst hsk) hkt
    · exact h.unique (hT.2.1 hsT) hn hk' hk hsk
        (h.mono (hT.2.1 ht) (hT.2.1 hsT) hn hk hts hkt)
  obtain ⟨hTP, l, hl, hTl⟩ := ZFSet.mem_sep.mp hTD
  refine ⟨l, hl, ⟨T, hT, hTl⟩, fun l' hl' ⟨T', hT', h'⟩ ↦ ?_⟩
  obtain ⟨R, hR, h1, h2⟩ := hH.directed hT hT'
  have hRt := mem_sacksP.mp (hH.subset hR)
  obtain ⟨t, ht, -, hnt⟩ := exists_long_sacks hRt hRt.2.2.1 N
  obtain ⟨k, hk, hkt⟩ := hN t (hRt.2.1 ht) hnt
  exact (h' t ((sacksPoset_le_iff.mp h2).2.2 ht) k hk hkt).symm.trans
    (hTl t ((sacksPoset_le_iff.mp h1).2.2 ht) k hk hkt)

/-- A finite binary sequence shows its bits. -/
theorem isReading_showsValue : IsReading (showsValue : ZFSet.{u}) where
  mono hs ht hn hk hst h := (tr_showsValue (rndBinSeqs_subset_finSeqs ht) hn hk).mpr
    (hst ((tr_showsValue (rndBinSeqs_subset_finSeqs hs) hn hk).mp h))
  unique ht hn hk hk' h h' := (finSeqs_isFunction (rndBinSeqs_subset_finSeqs ht)).2 _ _ _
    ((tr_showsValue (rndBinSeqs_subset_finSeqs ht) hn hk).mp h)
    ((tr_showsValue (rndBinSeqs_subset_finSeqs ht) hn hk').mp h')
  total n hn := by
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨N, fun t ht hN ↦ ?_⟩
    have htF := rndBinSeqs_subset_finSeqs ht
    have hk := finSeqs_apply_mem_omega htF hN
    exact ⟨_, hk, (tr_showsValue htF hn hk).mpr (pair_apply_mem (finSeqs_isFunction htF) hN)⟩

/-- The relation which says that the first bit `1` of `t` in the block of `n` is at the place `k`,
where `k = n` means that the first `n` bits of the block are `0`. The set `π` is the graph of a
pairing function. -/
noncomputable def showsBlock (π : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ rndBinSeqs, ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
    z = ZFSet.pair t (ZFSet.pair n k) ∧
    (∀ i ∈ k, ∃ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair n i) j ∈ π ∧ ZFSet.pair j ∅ ∈ t) ∧
      (k = n ∨ k ∈ n ∧ ∃ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair n k) j ∈ π ∧
        ZFSet.pair j (zfNat 1) ∈ t))
    (ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega ZFSet.omega))

theorem showsBlock_mem (hπ : π ∈ V) : showsBlock π ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : zfNat.{u} 1 ∈ V := trans hw (zfNat_mem_omega 1)
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  unfold showsBlock
  generalize zfNat.{u} 1 = o at *
  exact sep_mem_of_definable (by zfdef) (prod_mem hB (prod_mem hw hw))

variable (hπ : ∀ a b c : ℕ, ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} c) ∈ π ↔
  c = Nat.pair a b)

include hπ

theorem tr_showsBlock (ht : t ∈ rndBinSeqs) (n k : ℕ) :
    Tr (showsBlock π) t (zfNat n) (zfNat k) ↔
      (∀ i < k, ZFSet.pair (zfNat (Nat.pair n i)) ∅ ∈ t) ∧
        (k = n ∨ k < n ∧ ZFSet.pair (zfNat (Nat.pair n k)) (zfNat 1) ∈ t) := by
  have key (i : ℕ) (b : ZFSet.{u}) : (∃ j ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair (zfNat n) (zfNat i)) j ∈ π ∧ ZFSet.pair j b ∈ t) ↔
        ZFSet.pair (zfNat (Nat.pair n i)) b ∈ t := by
    constructor
    · rintro ⟨j, hj, h, h'⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      rwa [← (hπ _ _ _).mp h]
    · exact fun h ↦ ⟨_, zfNat_mem_omega _, (hπ _ _ _).mpr rfl, h⟩
  have h2 : (∀ i ∈ zfNat.{u} k, ∃ j ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair (zfNat n) i) j ∈ π ∧ ZFSet.pair j ∅ ∈ t) ↔
        ∀ i < k, ZFSet.pair (zfNat (Nat.pair n i)) ∅ ∈ t := by
    constructor
    · exact fun h i hi ↦ (key i ∅).mp (h _ (zfNat_mem_iff.mpr hi))
    · intro h i hi
      obtain ⟨i, hik, rfl⟩ := mem_zfNat_nat_iff.mp hi
      exact (key i ∅).mpr (h i hik)
  rw [Tr, showsBlock, ZFSet.mem_sep, ← h2, ← key k, ← zfNat_mem_iff.{u} (m := k),
    ← zfNat_injective.{u}.eq_iff (a := k)]
  constructor
  · rintro ⟨-, t', -, n', -, k', -, he, h⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact h
  · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n,
      zfNat_mem_omega k⟩⟩, t, ht, _, zfNat_mem_omega n, _, zfNat_mem_omega k, rfl, h⟩

/-- The first place of the bit `1` in a block is a reading. -/
theorem isReading_showsBlock : IsReading (showsBlock π) where
  mono hs ht hn hk hst h := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨h1, h2⟩ := (tr_showsBlock hπ hs n k).mp h
    exact (tr_showsBlock hπ ht n k).mpr
      ⟨fun i hi ↦ hst (h1 i hi), h2.imp_right (.imp_right fun h ↦ hst h)⟩
  unique {t n k k'} ht hn hk hk' h h' := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk'
    have key : ∀ a b : ℕ, Tr (showsBlock π) t (zfNat n) (zfNat a) →
        Tr (showsBlock π) t (zfNat n) (zfNat b) → ¬ a < b := by
      intro a b h h' hab
      obtain ⟨-, h2⟩ := (tr_showsBlock hπ ht n a).mp h
      obtain ⟨h1, h3⟩ := (tr_showsBlock hπ ht n b).mp h'
      have hb : b ≤ n := h3.elim (fun h ↦ h.le) fun h ↦ h.1.le
      rcases h2 with h2 | ⟨-, h2⟩
      · omega
      · exact empty_ne_zfNat_one ((finSeqs_isFunction (rndBinSeqs_subset_finSeqs ht)).2 _ _ _
          (h1 a hab) h2)
    exact congrArg _ (le_antisymm (not_lt.mp (key _ _ h' h)) (not_lt.mp (key _ _ h h')))
  total n hn := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨N, hN⟩ := ((Set.finite_Iio n).image (Nat.pair n)).bddAbove
    refine ⟨N, fun t ht hNt ↦ ?_⟩
    have htF := rndBinSeqs_subset_finSeqs ht
    have hbit {i : ℕ} (hi : i < n) : ZFSet.pair (zfNat (Nat.pair n i)) ∅ ∈ t ∨
        ZFSet.pair (zfNat (Nat.pair n i)) (zfNat 1) ∈ t := by
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega htF)
      have hd : zfNat (Nat.pair n i) ∈ dom t := by
        rw [hm] at hNt ⊢
        exact zfNat_mem_iff.mpr ((hN ⟨i, hi, rfl⟩).trans_lt (zfNat_mem_iff.mp hNt))
      obtain ⟨b, hb⟩ := mem_dom.mp hd
      obtain ⟨_, -, hF⟩ := mem_finSeqs.mp ht
      rcases mem_zfNat_two_iff.mp (ZFSet.pair_mem_prod.mp (hF.1 hb)).2 with rfl | rfl
      exacts [.inl hb, .inr hb]
    classical
    by_cases h : ∃ i, i < n ∧ ZFSet.pair (zfNat (Nat.pair n i)) (zfNat 1) ∈ t
    · refine ⟨_, zfNat_mem_omega (Nat.find h), (tr_showsBlock hπ ht n _).mpr ⟨fun i hi ↦ ?_,
        .inr (Nat.find_spec h)⟩⟩
      have hin := hi.trans (Nat.find_spec h).1
      exact (hbit hin).resolve_right fun h' ↦ Nat.find_min h hi ⟨hin, h'⟩
    · push Not at h
      exact ⟨_, zfNat_mem_omega n, (tr_showsBlock hπ ht n n).mpr
        ⟨fun i hi ↦ (hbit hi).resolve_right (h i hi), .inl rfl⟩⟩

end TopologyByExample.Forcing.DiamondModels
