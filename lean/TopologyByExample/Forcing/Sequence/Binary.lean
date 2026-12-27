/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Random.Bounding
public import TopologyByExample.Forcing.Random.BoundingTree
public import TopologyByExample.Forcing.Random.ChainCondition
public import TopologyByExample.Forcing.Random.Counting
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Exhaustion
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Merge
public import TopologyByExample.Forcing.Random.Model
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.Reals
public import TopologyByExample.Forcing.Random.Supports
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.Finite
import Mathlib.Data.Set.Finite.Powerset
import Mathlib.Data.Set.Finite.Range

/-!
# Finite binary sequences

Finite sequences with values in `2`: extension by one value, common initial segments and the first
place where two sequences differ, the sequence coded by a function `Fin n → Bool`, and initial
segments of functions with values in `2`. There are finitely many sequences of bounded length.

This file was written by Claude (Anthropic's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-! ### Values and initial segments -/

/-- Every element of `zfNat 2` is either `∅` or `zfNat 1`. -/
theorem mem_zfNat_two_iff {b : ZFSet.{u}} : b ∈ zfNat.{u} 2 ↔ b = ∅ ∨ b = zfNat.{u} 1 := by
  change b ∈ insert (zfNat.{u} 1) (insert (∅ : ZFSet.{u}) ∅) ↔ _
  simp only [ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false]
  exact or_comm

theorem empty_ne_zfNat_one : (∅ : ZFSet.{u}) ≠ zfNat.{u} 1 := fun h => by
  have hmem : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert _ _
  rw [← h] at hmem
  exact ZFSet.notMem_empty _ hmem

theorem empty_mem_zfNat_two : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 :=
  mem_zfNat_two_iff.mpr (Or.inl rfl)

/-- Every finite binary sequence is a finite sequence of natural numbers. -/
theorem rndBinSeqs_subset_finSeqs : rndBinSeqs.{u} ⊆ finSeqs ZFSet.omega.{u} := by
  intro s hs
  obtain ⟨n, hnW, hF⟩ := mem_finSeqs.mp hs
  refine mem_finSeqs.mpr ⟨n, hnW, fun pr hpr => ?_, hF.2⟩
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hpr)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩

/-- Appending a bit `b ∈ 2` to a finite binary sequence stays in `rndBinSeqs`. -/
theorem snoc_mem_rndBinSeqs {t b : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) (hb : b ∈ zfNat.{u} 2) :
    snoc t b ∈ rndBinSeqs.{u} := by
  obtain ⟨n, hnW, htF⟩ := mem_finSeqs.mp ht
  have hdom : dom t = n := dom_eq_of_isFunc htF
  refine mem_finSeqs.mpr ⟨insert n n, ZFSet.omega_succ hnW, fun pr hpr => ?_, fun x hx => ?_⟩
  · rcases mem_snoc.mp hpr with rfl | hprt
    · exact ZFSet.pair_mem_prod.mpr ⟨hdom ▸ ZFSet.mem_insert _ _, hb⟩
    · obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hprt)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hv⟩
  · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxn
    · refine ⟨b, mem_snoc.mpr (Or.inl (by rw [hdom])), fun y hy => ?_⟩
      rcases mem_snoc.mp hy with hp | hyt
      · exact (ZFSet.pair_inj.mp hp).2
      · exact (ZFSet.mem_irrefl x (ZFSet.pair_mem_prod.mp (htF.1 hyt)).1).elim
    · obtain ⟨y, hxy, hu⟩ := htF.2 x hxn
      refine ⟨y, mem_snoc.mpr (Or.inr hxy), fun y' hy' => ?_⟩
      rcases mem_snoc.mp hy' with hp | hyt
      · have hxd : x = n := (ZFSet.pair_inj.mp hp).1.trans hdom
        exact (ZFSet.mem_irrefl n (hxd ▸ hxn)).elim
      · exact hu y' hyt

/-- The empty sequence belongs to `rndBinSeqs`. -/
theorem empty_mem_rndBinSeqs : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} :=
  mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
    fun _ h => (ZFSet.notMem_empty _ h).elim⟩

/-- Any prefix in `finSeqs ω` of a binary sequence is also a binary sequence. -/
theorem prefix_mem_rndBinSeqs {u t : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u})
    (hu : u ∈ finSeqs ZFSet.omega.{u}) (hut : u ⊆ t) : u ∈ rndBinSeqs.{u} := by
  obtain ⟨n, hnW, huF⟩ := mem_finSeqs.mp hu
  obtain ⟨_, _, htF⟩ := mem_finSeqs.mp ht
  refine mem_finSeqs.mpr ⟨n, hnW, fun pr hpr => ?_, huF.2⟩
  obtain ⟨i, hi, b, _, rfl⟩ := ZFSet.mem_prod.mp (huF.1 hpr)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (htF.1 (hut hpr))).2⟩

/-- Two finite sequences of the same domain that are subsets of one another are equal. -/
theorem finSeqs_eq_of_subset_dom {s t : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega.{u})
    (ht : t ∈ finSeqs ZFSet.omega.{u}) (hst : s ⊆ t) (hd : dom t ⊆ dom s) : s = t := by
  have h1 := finSeqs_restrict_subset hs ht hst
  have hds : dom s = dom t := ZFSet.ext fun x =>
    ⟨fun hx => let ⟨y, hy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, hst hy⟩, fun hx => hd hx⟩
  rw [← h1, hds, finSeqs_restrict_self ht]

/-- Two incomparable binary sequences diverge at a common prefix `w` whose two immediate binary
extensions are prefixes of the two sequences. -/
theorem exists_branch_of_incomparable {u v : ZFSet.{u}}
    (hu : u ∈ rndBinSeqs.{u}) (hv : v ∈ rndBinSeqs.{u})
    (h1 : ¬ u ⊆ v) (h2 : ¬ v ⊆ u) :
    ∃ w ∈ rndBinSeqs.{u}, w ⊆ u ∧ w ⊆ v ∧
      ((snoc w ∅ ⊆ u ∧ snoc w (zfNat.{u} 1) ⊆ v) ∨
       (snoc w (zfNat.{u} 1) ⊆ u ∧ snoc w ∅ ⊆ v)) := by
  have huF := rndBinSeqs_subset_finSeqs hu
  have hvF := rndBinSeqs_subset_finSeqs hv
  have hduW := finSeqs_dom_mem_omega huF
  have hdvW := finSeqs_dom_mem_omega hvF
  let Diff : Set ZFSet.{u} := { k | k ∈ dom u ∧ k ∈ dom v ∧ apply u k ≠ apply v k }
  have hDiffNe : Diff.Nonempty := by
    by_contra hEmp; rw [Set.not_nonempty_iff_eq_empty] at hEmp
    have hEqAt : ∀ k, k ∈ dom u → k ∈ dom v → apply u k = apply v k := fun k hku hkv => by
      by_contra hne
      have : k ∈ (∅ : Set ZFSet.{u}) := hEmp ▸ ⟨hku, hkv, hne⟩
      exact this
    rcases (isOrdinal_omega.mem hduW).mem_trichotomous (isOrdinal_omega.mem hdvW) with h | h | h
    · apply h1; intro pr hpr
      obtain ⟨k, b, rfl⟩ := (finSeqs_isFunction huF).1 pr hpr
      have hku : k ∈ dom u := mem_dom.mpr ⟨b, hpr⟩
      have hkv : k ∈ dom v := (isOrdinal_omega.mem hdvW).isTransitive _ h hku
      have hb : b = apply u k := (apply_eq_of_mem (finSeqs_isFunction huF) hpr).symm
      rw [hb, hEqAt k hku hkv]; exact pair_apply_mem (finSeqs_isFunction hvF) hkv
    · apply h1; intro pr hpr
      obtain ⟨k, b, rfl⟩ := (finSeqs_isFunction huF).1 pr hpr
      have hku : k ∈ dom u := mem_dom.mpr ⟨b, hpr⟩
      have hkv : k ∈ dom v := h ▸ hku
      have hb : b = apply u k := (apply_eq_of_mem (finSeqs_isFunction huF) hpr).symm
      rw [hb, hEqAt k hku hkv]; exact pair_apply_mem (finSeqs_isFunction hvF) hkv
    · apply h2; intro pr hpr
      obtain ⟨k, b, rfl⟩ := (finSeqs_isFunction hvF).1 pr hpr
      have hkv : k ∈ dom v := mem_dom.mpr ⟨b, hpr⟩
      have hku : k ∈ dom u := (isOrdinal_omega.mem hduW).isTransitive _ h hkv
      have hb : b = apply v k := (apply_eq_of_mem (finSeqs_isFunction hvF) hpr).symm
      rw [hb, ← hEqAt k hku hkv]; exact pair_apply_mem (finSeqs_isFunction huF) hku
  let k := ZFSet.mem_wf.min Diff hDiffNe
  obtain ⟨hku, hkv, hne⟩ := ZFSet.mem_wf.min_mem Diff hDiffNe
  have hkW : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hduW hku
  have hkSubU : k ⊆ dom u := (isOrdinal_omega.mem hduW).isTransitive _ hku
  have hkSubV : k ⊆ dom v := (isOrdinal_omega.mem hdvW).isTransitive _ hkv
  let w := restrict u k
  have hwF : w ∈ finSeqs ZFSet.omega.{u} := restrict_mem_finSeqs huF hkSubU hkW
  have hwU : w ⊆ u := fun _ hx => (mem_restrict.mp hx).1
  have hwB : w ∈ rndBinSeqs.{u} := prefix_mem_rndBinSeqs hu hwF hwU
  have hdw : dom w = k := dom_restrict_of_subset hkSubU
  have hwV : w ⊆ v := fun pr hpr => by
    obtain ⟨hpru, j, hjk, b, rfl⟩ := mem_restrict.mp hpr
    have hju : j ∈ dom u := hkSubU hjk
    have hjv : j ∈ dom v := hkSubV hjk
    have hEqJ : apply u j = apply v j := by
      by_contra hneJ; exact ZFSet.mem_wf.not_lt_min Diff ⟨hju, hjv, hneJ⟩ hjk
    have hb : b = apply u j := (apply_eq_of_mem (finSeqs_isFunction huF) hpru).symm
    rw [hb, hEqJ]; exact pair_apply_mem (finSeqs_isFunction hvF) hjv
  have hbu2 : apply u k ∈ zfNat.{u} 2 := by
    obtain ⟨n, _, hF⟩ := mem_finSeqs.mp hu
    exact apply_mem_codomain hF (dom_eq_of_isFunc hF ▸ hku)
  have hbv2 : apply v k ∈ zfNat.{u} 2 := by
    obtain ⟨n, _, hF⟩ := mem_finSeqs.mp hv
    exact apply_mem_codomain hF (dom_eq_of_isFunc hF ▸ hkv)
  have hSnocU : snoc w (apply u k) ⊆ u := fun pr hpr => by
    rcases mem_snoc.mp hpr with rfl | hpw
    · rw [hdw]; exact pair_apply_mem (finSeqs_isFunction huF) hku
    · exact hwU hpw
  have hSnocV : snoc w (apply v k) ⊆ v := fun pr hpr => by
    rcases mem_snoc.mp hpr with rfl | hpw
    · rw [hdw]; exact pair_apply_mem (finSeqs_isFunction hvF) hkv
    · exact hwV hpw
  refine ⟨w, hwB, hwU, hwV, ?_⟩
  rcases mem_zfNat_two_iff.mp hbu2 with hbu | hbu <;>
    rcases mem_zfNat_two_iff.mp hbv2 with hbv | hbv
  · exact (hne (hbu.trans hbv.symm)).elim
  · exact Or.inl ⟨hbu ▸ hSnocU, hbv ▸ hSnocV⟩
  · exact Or.inr ⟨hbu ▸ hSnocU, hbv ▸ hSnocV⟩
  · exact (hne (hbu.trans hbv.symm)).elim

/-- Convert a Boolean bit to its ZFSet value in `zfNat 2`. -/
def bitToZF : Bool → ZFSet.{u}
  | false => ∅
  | true => zfNat.{u} 1

theorem bitToZF_mem (b : Bool) : bitToZF.{u} b ∈ zfNat.{u} 2 := by
  cases b
  · exact empty_mem_zfNat_two
  · exact zfNat_one_mem_two

theorem bitToZF_injective : Function.Injective (bitToZF.{u}) := by
  intro b₁ b₂ h
  cases b₁ <;> cases b₂ <;> simp only [bitToZF] at h ⊢
  · exact (empty_ne_zfNat_one h).elim
  · exact (empty_ne_zfNat_one h.symm).elim

theorem exists_bitToZF_of_mem {b : ZFSet.{u}} (hb : b ∈ zfNat.{u} 2) :
    ∃ c : Bool, b = bitToZF.{u} c := by
  rcases mem_zfNat_two_iff.mp hb with rfl | rfl
  · exact ⟨false, rfl⟩
  · exact ⟨true, rfl⟩

/-! ### Sequences coded by functions on `Fin n` -/

/-- Encode a finite binary function `f : Fin n → Bool` as an element of `rndLevel (zfNat n)`. -/
def binSeqOfFin (n : ℕ) (f : Fin n → Bool) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ i : Fin n,
    pr = ZFSet.pair (zfNat.{u} i.val) (if f i then zfNat.{u} 1 else ∅))
    (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2))

theorem binSeqOfFin_mem_rndLevel (n : ℕ) (f : Fin n → Bool) :
    binSeqOfFin.{u} n f ∈ rndLevel (zfNat.{u} n) := by
  rw [mem_rndLevel (zfNat_mem_omega n)]
  refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
  obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp hx
  let b : ZFSet.{u} := if f ⟨k, hk⟩ then zfNat.{u} 1 else ∅
  have hb : b ∈ zfNat.{u} 2 := by
    dsimp only [b]; split
    · exact zfNat_one_mem_two
    · exact empty_mem_zfNat_two
  refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hb⟩, ⟨k, hk⟩, rfl⟩, fun y hy => ?_⟩
  obtain ⟨_, i, hEq⟩ := ZFSet.mem_sep.mp hy
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
  have hi : i = ⟨k, hk⟩ := Fin.ext (zfNat_injective h1).symm
  subst hi; exact h2

theorem binSeqOfFin_mem_rndBinSeqs (n : ℕ) (f : Fin n → Bool) :
    binSeqOfFin.{u} n f ∈ rndBinSeqs.{u} :=
  ZFSet.sep_subset (binSeqOfFin_mem_rndLevel n f)

theorem dom_binSeqOfFin (n : ℕ) (f : Fin n → Bool) :
    dom (binSeqOfFin.{u} n f) = zfNat.{u} n :=
  dom_eq_of_isFunc ((mem_rndLevel (zfNat_mem_omega n)).mp (binSeqOfFin_mem_rndLevel n f))

theorem pair_mem_binSeqOfFin_iff (n : ℕ) (f : Fin n → Bool) (i : Fin n) (c : ZFSet.{u}) :
    ZFSet.pair (zfNat.{u} i.val) c ∈ binSeqOfFin.{u} n f ↔
      c = (if f i then zfNat.{u} 1 else ∅) := by
  constructor
  · intro h
    obtain ⟨_, j, hEq⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    have hj : j = i := Fin.ext (zfNat_injective h1).symm
    subst hj; exact h2
  · rintro rfl
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ?_⟩, i, rfl⟩
    split
    · exact zfNat_one_mem_two
    · exact empty_mem_zfNat_two

theorem exists_binSeqOfFin_of_mem_rndLevel {n : ℕ} {s : ZFSet.{u}}
    (hs : s ∈ rndLevel (zfNat.{u} n)) : ∃ f : Fin n → Bool, s = binSeqOfFin.{u} n f := by
  classical
  have hsF := (mem_rndLevel (zfNat_mem_omega n)).mp hs
  let f : Fin n → Bool := fun i => decide (ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} 1) ∈ s)
  refine ⟨f, ZFSet.ext fun pr => ?_⟩
  constructor
  · intro hpr
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
    obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp ha
    rw [pair_mem_binSeqOfFin_iff n f ⟨k, hk⟩ b]
    dsimp only [f]
    rcases mem_zfNat_two_iff.mp hb with rfl | rfl
    · have hNot : ZFSet.pair (zfNat.{u} k) (zfNat.{u} 1) ∉ s := fun h1 =>
        empty_ne_zfNat_one ((isFunction_of_isFunc hsF).2 _ _ _ hpr h1)
      simp [hNot]
    · simp [hpr]
  · intro hpr
    obtain ⟨_, i, rfl⟩ := ZFSet.mem_sep.mp hpr
    obtain ⟨b, hbi, _⟩ := hsF.2 (zfNat.{u} i.val) (zfNat_mem_iff.mpr i.isLt)
    have hb2 := (ZFSet.pair_mem_prod.mp (hsF.1 hbi)).2
    dsimp only [f]
    rcases mem_zfNat_two_iff.mp hb2 with rfl | rfl
    · have hNot : ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} 1) ∉ s := fun h1 =>
        empty_ne_zfNat_one ((isFunction_of_isFunc hsF).2 _ _ _ hbi h1)
      simpa [hNot] using hbi
    · simp [hbi]

theorem binSeqOfFin_subset_iff {m n : ℕ} (hmn : m ≤ n) (g : Fin m → Bool) (f : Fin n → Bool) :
    binSeqOfFin.{u} m g ⊆ binSeqOfFin.{u} n f ↔
      ∀ i : Fin m, g i = f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmn⟩ := by
  constructor
  · intro hsub i
    have h := (pair_mem_binSeqOfFin_iff n f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmn⟩ _).mp
      (hsub ((pair_mem_binSeqOfFin_iff m g i _).mpr rfl))
    cases hg : g i <;> cases hf : f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmn⟩ <;>
      simp only [hg, hf, Bool.false_eq_true, ↓reduceIte] at h ⊢
    · exact (empty_ne_zfNat_one h).elim
    · exact (empty_ne_zfNat_one h.symm).elim
  · intro h pr hpr
    obtain ⟨_, i, rfl⟩ := ZFSet.mem_sep.mp hpr
    rw [h i]
    exact (pair_mem_binSeqOfFin_iff n f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmn⟩ _).mpr rfl

namespace BinarySequence

/-! ### Sequences as functions on natural numbers -/

variable {s : ZFSet.{u}} {k v v' : ZFSet.{u}}

theorem seq_dom (hs : s ∈ rndBinSeqs.{u}) : ∃ n : ℕ, dom s = zfNat n := by
  obtain ⟨_, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨n, dom_eq_of_isFunc hf⟩

theorem seq_isFunc (hs : s ∈ rndBinSeqs.{u}) : ZFSet.IsFunc (dom s) (zfNat 2) s := by
  obtain ⟨_, _, hf⟩ := mem_finSeqs.mp hs
  rwa [dom_eq_of_isFunc hf]

theorem seq_unique (hs : s ∈ rndBinSeqs.{u}) (h : ZFSet.pair k v ∈ s)
    (h' : ZFSet.pair k v' ∈ s) : v = v' :=
  (isFunction_of_isFunc (seq_isFunc hs)).2 _ _ _ h h'

theorem seq_pair (hs : s ∈ rndBinSeqs.{u}) {p : ZFSet.{u}} (hp : p ∈ s) :
    ∃ k ∈ dom s, ∃ v ∈ zfNat 2, p = ZFSet.pair k v := ZFSet.mem_prod.mp ((seq_isFunc hs).1 hp)

/-- The initial segment of a function with values in 2. -/
theorem cut {f d : ZFSet.{u}} (hf : ZFSet.IsFunc d (zfNat 2) f) {n : ℕ}
    (hn : zfNat n ⊆ d) : ∃ q ∈ rndBinSeqs.{u}, q ⊆ f ∧ dom q = zfNat n := by
  have hF : ZFSet.IsFunc (zfNat n) (zfNat 2) (restrict f (zfNat n)) := by
    refine ⟨fun p hp ↦ ?_, fun k hk ↦ ?_⟩
    · obtain ⟨hp, k, hk, v, rfl⟩ := mem_restrict.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hk, (ZFSet.pair_mem_prod.mp (hf.1 hp)).2⟩
    obtain ⟨v, hv, hu⟩ := hf.2 k (hn hk)
    exact ⟨v, mem_restrict.mpr ⟨hv, k, hk, v, rfl⟩, fun y hy ↦ hu y (mem_restrict.mp hy).1⟩
  exact ⟨_, mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, hF⟩, fun _ h ↦ (mem_restrict.mp h).1,
    dom_eq_of_isFunc hF⟩

/-- A finite set has finitely many subsets. -/
theorem finite_subsets {a : ZFSet.{u}} (h : {x | x ∈ a}.Finite) : {x | x ⊆ a}.Finite := by
  refine Set.Finite.of_injOn (f := fun x : ZFSet.{u} ↦ {y | y ∈ x}) (t := 𝒫 {x | x ∈ a})
    (fun x hx y hy ↦ hx hy) (fun x _ y _ he ↦ ?_) h.powerset
  exact ZFSet.ext fun z ↦ Set.ext_iff.mp he z

/-- A natural number has finitely many members. -/
theorem finite_nat (n : ℕ) : {x | x ∈ zfNat.{u} n}.Finite := by
  refine (Set.finite_range fun i : Fin n ↦ zfNat.{u} i.val).subset fun x hx ↦ ?_
  obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hx
  exact ⟨⟨i, hi⟩, rfl⟩

/-- The product of two finite sets is finite. -/
theorem finite_prod {a b : ZFSet.{u}} (ha : {x | x ∈ a}.Finite)
    (hb : {x | x ∈ b}.Finite) : {x | x ∈ ZFSet.prod a b}.Finite := by
  refine (ha.image2 ZFSet.pair hb).subset fun x hx ↦ ?_
  obtain ⟨y, hy, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
  exact ⟨y, hy, z, hz, rfl⟩

/-- There are finitely many binary sequences of bounded length. -/
theorem finite_level (n : ℕ) :
    {s | s ∈ rndBinSeqs.{u} ∧ dom s ⊆ zfNat n}.Finite :=
  (finite_subsets (finite_prod (finite_nat n) (finite_nat 2))).subset fun s hs p hp ↦ by
    obtain ⟨k, hk, v, hv, rfl⟩ := seq_pair hs.1 hp
    exact ZFSet.pair_mem_prod.mpr ⟨hs.2 hk, hv⟩

end BinarySequence

end TopologyByExample.Forcing
