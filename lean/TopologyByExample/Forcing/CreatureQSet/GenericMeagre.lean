/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.RandomTreeIteration.Runs

/-!
# Nowhere dense trees from a bounded function

Divide the natural numbers into finite blocks, where the block with the number `n` has `b n`
elements, and let `g` be a function with `g n < b n`. The reals which for almost all `n` in an
infinite set `T` do not show the characteristic function of the point with the number `g n` in the
block with the number `n` are covered by countably many nowhere dense trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing

variable {K : Set ZFSet.{u}} [TransitiveModel K] {J T ν g i i' n s t z : ZFSet.{u}} {b : ℕ → ℕ}

/-- The restriction of `z` to the block with the number `n` is the characteristic function of the
point with the number `i`. The function `ν` gives the sizes of the blocks. -/
def Shows (J ν z n i : ZFSet.{u}) : Prop := ∀ e ∈ ZFSet.omega.{u}, ZFSet.pair n e ∈ ν → ∀ j ∈ e,
  ∀ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n j) c ∈ J → (ZFSet.pair c (zfNat 1) ∈ z ↔ j = i)

/-- The finite binary sequence `s` contains the characteristic function of the point with the
number `i` of the block with the number `n`. -/
def Contains (J ν s n i : ZFSet.{u}) : Prop := ∀ e ∈ ZFSet.omega.{u}, ZFSet.pair n e ∈ ν →
  ∀ j ∈ e, ∀ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n j) c ∈ J →
    c ∈ dom s ∧ (ZFSet.pair c (zfNat 1) ∈ s ↔ j = i)

omit [TransitiveModel K] in
/-- At most one point is shown in a block. -/
theorem shows_unique (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J)
    (hν : Width K b ν) {n i i' : ℕ} (hi : i < b n) (h : Shows J ν z (zfNat n) (zfNat i))
    (h' : Shows J ν z (zfNat n) (zfNat i')) : i = i' := by
  obtain ⟨c, hc, -⟩ := hJ.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega i⟩)
  have hcw := (ZFSet.pair_mem_prod.mp (hJ.1.1 hc)).2
  have hi := zfNat_mem_iff.{u}.mpr hi
  exact zfNat_injective ((h' _ (zfNat_mem_omega _) (hν.val n) _ hi c hcw hc).mp
    ((h _ (zfNat_mem_omega _) (hν.val n) _ hi c hcw hc).mpr rfl))

/-- Reals which prolong a sequence show the points which it contains. -/
theorem Contains.shows (h : Contains J ν s n i) (hsz : s ⊆ z) (hz : IsFunction z) :
    Shows J ν z n i := fun e he hne j hj c hc hjc ↦ by
  obtain ⟨hd, h⟩ := h e he hne j hj c hc hjc
  refine Iff.trans ⟨fun h1 ↦ ?_, fun h1 ↦ hsz h1⟩ h
  obtain ⟨b, hb⟩ := mem_dom.mp hd
  exact hz.2 _ _ _ (hsz hb) h1 ▸ hb

omit [TransitiveModel K] in
/-- Every finite binary sequence has an extension which contains a given point of a given late
block with number in `T`. -/
theorem exists_contains (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J)
    (hν : Width K b ν) (hT : IsInfiniteSubOmega T) (hs : s ∈ rndBinSeqs.{u}) (k : ℕ) :
    ∃ n : ℕ, k ≤ n ∧ zfNat n ∈ T ∧ ∀ i < b n, ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧
      Contains J ν t (zfNat n) (zfNat i) := by
  obtain ⟨l, hl, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  have hsF := isFunction_of_isFunc hsf
  have hJF := isFunction_of_isFunc hJ.1
  have hval (n j : ℕ) : ∃ c : ℕ, ZFSet.pair (ZFSet.pair (zfNat n) (zfNat.{u} j)) (zfNat c) ∈ J := by
    obtain ⟨c, hc, -⟩ := hJ.1.2 _ (ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩)
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hJ.1.1 hc)).2
    exact ⟨c, hc⟩
  choose e he using hval
  have hinj {n j n' j' : ℕ} (h : e n j = e n' j') : n = n' ∧ j = j' := by
    have := hJ.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n', zfNat_mem_omega j'⟩) _
      (zfNat_mem_omega (e n j)) (he n j) (h ▸ he n' j')
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp this
    exact ⟨zfNat_injective h₁, zfNat_injective h₂⟩
  -- Only finitely many blocks have a point below `l`.
  have hfin : {n | ∃ j, e n j < l}.Finite := by
    classical
    refine Set.Finite.of_injOn (f := fun n ↦ if h : ∃ j, e n j < l then e n h.choose else 0)
      (t := {c | c < l}) (fun n hn ↦ ?_) (fun n hn n' hn' h ↦ ?_) (Set.finite_lt_nat l)
    · have hn : ∃ j, e n j < l := hn
      simpa only [Set.mem_ofPred_eq, dite_eq_left hn] using hn.choose_spec
    · have hn : ∃ j, e n j < l := hn
      have hn' : ∃ j, e n' j < l := hn'
      simp only [dite_eq_left hn, dite_eq_left hn'] at h
      exact (hinj h).1
  obtain ⟨B, hB⟩ := hfin.bddAbove
  obtain ⟨n, hnT, hn⟩ := hT.2 _ (zfNat_mem_omega (max B k))
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hT.1 hnT)
  have hn := zfNat_mem_iff.mp hn
  have hln (j : ℕ) : l ≤ e n j := by
    by_contra h
    have := hB ⟨j, not_le.mp h⟩
    omega
  refine ⟨n, by omega, hnT, fun i hi ↦ ?_⟩
  let L := l + (Finset.range (b n)).sup (e n) + 1
  let v (c : ℕ) : ZFSet.{u} := open Classical in if c < l then apply s (zfNat c) else
    if c = e n i then zfNat 1 else ∅
  let t := ZFSet.sep (fun p ↦ ∃ c < L, p = ZFSet.pair (zfNat c) (v c))
    (ZFSet.prod (zfNat L) (zfNat.{u} 2))
  have hv (c : ℕ) : v c ∈ zfNat.{u} 2 := by
    unfold v
    split
    · exact apply_mem_codomain hsf (zfNat_mem_iff.mpr ‹_›)
    · split
      exacts [zfNat_one_mem_two, empty_mem_zfNat_two]
  have ht {c : ℕ} {a} : ZFSet.pair (zfNat c) a ∈ t ↔ c < L ∧ a = v c := by
    constructor
    · intro h
      obtain ⟨-, c', hc', h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp h
      obtain rfl := zfNat_injective h₁
      exact ⟨hc', rfl⟩
    · rintro ⟨hc, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hc, hv c⟩, c, hc, rfl⟩
  refine ⟨t, mem_finSeqs.mpr ⟨_, zfNat_mem_omega L, ZFSet.sep_subset, fun c hc ↦ ?_⟩,
    fun p hp ↦ ?_, fun a ha hna j hj c hc hjc ↦ ?_⟩
  · obtain ⟨c, hcL, rfl⟩ := mem_zfNat_nat_iff.mp hc
    exact ⟨_, ht.mpr ⟨hcL, rfl⟩, fun b hb ↦ (ht.mp hb).2⟩
  · obtain ⟨c, hc, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hp)
    obtain ⟨c, hcl, rfl⟩ := mem_zfNat_nat_iff.mp hc
    refine ht.mpr ⟨by omega, ?_⟩
    rw [show v c = _ from ite_eq_left hcl, apply_eq_of_mem hsF hp]
  · obtain rfl := hν.eq hna
    obtain ⟨j, hjn, rfl⟩ := mem_zfNat_nat_iff.mp hj
    obtain rfl := hJF.2 _ _ _ (he n j) hjc
    have hle : e n j ≤ (Finset.range (b n)).sup (e n) :=
      Finset.le_sup (f := e n) (Finset.mem_range.mpr hjn)
    have hlt : e n j < L := by omega
    refine ⟨mem_dom.mpr ⟨_, ht.mpr ⟨hlt, rfl⟩⟩, ?_⟩
    rw [ht, and_iff_right hlt, show v (e n j) = _ from ite_eq_right (not_lt.mpr (hln j))]
    split
    · rename_i h
      exact ⟨fun _ ↦ by rw [(hinj h).2], fun _ ↦ rfl⟩
    · rename_i h
      exact ⟨fun h' ↦ (empty_ne_zfNat_one h'.symm).elim, fun h' ↦
        (h (by rw [zfNat_injective h'])).elim⟩

/-- **A meagre set from a bounded function.** The reals which for almost all `n ∈ T` do not show the
point with the number `g n` are covered by countably many nowhere dense trees. -/
theorem exists_meagre_of_bounded
    (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J) (hJK : J ∈ K)
    (hν : Width K b ν) (hT : IsInfiniteSubOmega T) (hTK : T ∈ K) (hg : g ∈ K)
    (hgb : ∀ n : ℕ, ∃ i < b n, ZFSet.pair (zfNat n) (zfNat i) ∈ g) :
    ∃ ℱ ∈ K, IsCountableIn K ℱ ∧ (∀ T ∈ ℱ, IsNowhereDenseTree T) ∧ ∀ z, IsFunction z →
      (∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ T, m ⊆ n → ∀ i ∈ ZFSet.omega.{u}, ZFSet.pair n i ∈ g →
        ¬ Shows J ν z n i) → ∃ T' ∈ ℱ, InTreeBody z T' := by
  have hwK : ZFSet.omega.{u} ∈ K := omega_mem
  have hBK : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  have h1K : zfNat.{u} 1 ∈ K := trans omega_mem (zfNat_mem_omega 1)
  have hνK := hν.mem
  let P (m v : ZFSet.{u}) : Prop := ∀ n ∈ T, m ⊆ n → ∀ i ∈ ZFSet.omega.{u},
    ZFSet.pair n i ∈ g → ¬ Contains J ν v n i
  let R (T m : ZFSet.{u}) : Prop := ∀ v ∈ rndBinSeqs.{u}, v ∈ T ↔ P m v
  have hR : Definable2 K R := by unfold R P Contains; zfdef
  let ℱ := ZFSet.sep (fun T ↦ ∃ m ∈ ZFSet.omega.{u}, R T m) (powersetIn K rndBinSeqs)
  have hℱ : ℱ ∈ K := sep_mem_of_definable (by zfdef [hR]) (powersetIn_mem hBK)
  have hsub {T : ZFSet.{u}} (hT : T ∈ ℱ) : T ⊆ rndBinSeqs :=
    ((mem_powersetIn hBK).mp (ZFSet.mem_sep.mp hT).1).2
  refine ⟨ℱ, hℱ, hasInjectionIn_of_rel hℱ hwK hR
    (fun T hT ↦ (ZFSet.mem_sep.mp hT).2) fun T hT T' hT' k h1 h2 ↦ ZFSet.ext fun v ↦
      ⟨fun hv ↦ (h2 v (hsub hT hv)).mpr ((h1 v (hsub hT hv)).mp hv), fun hv ↦
        (h1 v (hsub hT' hv)).mpr ((h2 v (hsub hT' hv)).mp hv)⟩, fun T' hT' ↦
      ⟨hsub hT', fun s hs ↦ ?_⟩, fun z hz ⟨m, hm, hd⟩ ↦ ?_⟩
  · obtain ⟨-, m, hm, hTm⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, hmn, hnT, h⟩ := exists_contains hJ hν hT hs m
    obtain ⟨i, hi, hni⟩ := hgb n
    obtain ⟨t, ht, hst, hc⟩ := h i hi
    exact ⟨t, ht, hst, fun htT ↦ (hTm t ht).mp htT _ hnT (zfNat_subset_iff.mpr hmn) _
      (zfNat_mem_omega i) hni hc⟩
  · have hmK : m ∈ K := trans hwK hm
    let T' := ZFSet.sep (P m) rndBinSeqs
    have hT' : T' ∈ K := sep_mem_of_definable (by unfold P Contains; zfdef) hBK
    exact ⟨T', ZFSet.mem_sep.mpr ⟨(mem_powersetIn hBK).mpr ⟨hT', ZFSet.sep_subset⟩, m, hm,
      fun v hv ↦ ZFSet.mem_sep.trans (and_iff_right hv)⟩, fun v hv hvz ↦ ZFSet.mem_sep.mpr ⟨hv,
        fun n hn hmn i hi hni hc ↦ hd n hn hmn i hi hni (hc.shows hvz hz)⟩⟩

end TopologyByExample.Forcing.CreatureQSet
