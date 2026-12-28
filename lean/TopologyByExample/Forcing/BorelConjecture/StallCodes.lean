/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelConjecture.CodedFunctions
public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Satisfaction.Basic
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Naturals

/-!
# Slowly growing codes for functions on the natural numbers

Any function `a : ω → ω` has a slowly growing code. Number the finite sequences of natural
numbers, and let `x i` be the number of the longest initial segment of `a` such that it and all
shorter ones have numbers at most `i`.

* `Numbers.injective`, `Numbers.nested`: different functions have different codes, and if two codes
  have the same value at `j` then they agree below `j`.
* `Numbers.compact`: let `v` take every value infinitely often. If the code of `a` never agrees with
  `v` along `f` beyond `N`, then `a` lies in a compact set which depends only on `f`, `v` and `N`.
* `exists_coding`: for a numbering in the model, the codes of the members of a family of functions
  form a function of the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BorelIn

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Slowly growing codes for initial segments

Number the finite sequences of natural numbers. The code of `a` at `i` is the number of the
longest initial segment of `a` such that this segment and all shorter ones have numbers at
most `i`. -/

section Stall

variable {E : (ℕ → ℕ) → ℕ → ℕ}

/-- The initial segments of `a` of length at most `k` have numbers at most `i`. -/
@[expose] def Adm (E : (ℕ → ℕ) → ℕ → ℕ) (a : ℕ → ℕ) (i k : ℕ) : Prop := ∀ l ≤ k, E a l ≤ i

/-- The slowly growing code of `a` is `x`. -/
@[expose] def IsStall (E : (ℕ → ℕ) → ℕ → ℕ) (a x : ℕ → ℕ) : Prop :=
  ∀ i, (∃ k, Adm E a i k ∧ (∀ l, Adm E a i l → l ≤ k) ∧ x i = E a k) ∨
    ((∀ k, ¬ Adm E a i k) ∧ x i = 0)

/-- The numbers of initial segments determine the segments. -/
@[expose] def Numbers (E : (ℕ → ℕ) → ℕ → ℕ) : Prop :=
  ∀ a b k l, E a k = E b l ↔ k = l ∧ ∀ j < k, a j = b j

theorem Numbers.adm_le (hE : Numbers E) {a : ℕ → ℕ} {i k : ℕ} (h : Adm E a i k) :
    k ≤ i := by
  have := Finset.card_le_card_of_injOn (s := Finset.range (k + 1)) (t := Finset.range (i + 1))
    (E a) (fun l hl ↦ by
      have := h l (by simpa [Nat.lt_succ_iff] using hl)
      simpa [Nat.lt_succ_iff] using this)
    fun l _ m _ hlm ↦ ((hE _ _ _ _).mp hlm).1
  simpa using this

private theorem Numbers.exists_value (hE : Numbers E) (a : ℕ → ℕ) (i : ℕ) :
    ∃ n, (∃ k, Adm E a i k ∧ (∀ l, Adm E a i l → l ≤ k) ∧ n = E a k) ∨
      ((∀ k, ¬ Adm E a i k) ∧ n = 0) := by
  classical
  by_cases h : ∃ k, Adm E a i k
  · obtain ⟨k, hk⟩ := h
    exact ⟨_, Or.inl ⟨Nat.findGreatest (Adm E a i) i, Nat.findGreatest_spec (hE.adm_le hk) hk,
      fun l hl ↦ Nat.le_findGreatest (hE.adm_le hl) hl, rfl⟩⟩
  · push Not at h
    exact ⟨0, Or.inr ⟨h, rfl⟩⟩

theorem IsStall.le {a x : ℕ → ℕ} (hx : IsStall E a x) (i : ℕ) : x i ≤ i := by
  rcases hx i with ⟨k, hk, -, he⟩ | ⟨-, he⟩
  · exact he ▸ hk k le_rfl
  · exact he ▸ i.zero_le

theorem Numbers.eq_of_le (hE : Numbers E) {a b : ℕ → ℕ} {k l : ℕ}
    (h : ∀ j < k, a j = b j) (hl : l ≤ k) :
    E a l = E b l :=
  (hE _ _ _ _).mpr ⟨rfl, fun j hj ↦ h j (hj.trans_le hl)⟩

theorem Numbers.nested (hE : Numbers E) {a b x y : ℕ → ℕ} (hx : IsStall E a x)
    (hy : IsStall E b y) {i j : ℕ} (hij : i ≤ j) (h : x j = y j) : x i = y i := by
  have mono {c k} (hc : Adm E c i k) : Adm E c j k := fun l hl ↦ (hc l hl).trans hij
  have key {a b k} (hab : ∀ m < k, a m = b m) (hm : ∀ l, Adm E a j l → l ≤ k) (l : ℕ)
      (hl : Adm E a i l) : Adm E b i l := fun m hml ↦
    hE.eq_of_le hab (hml.trans (hm l (mono hl))) ▸ hl m hml
  have first {a b k} (ha : Adm E a j k) (hb : ∀ k, ¬ Adm E b j k) : False := by
    refine hb 0 fun l hl ↦ ?_
    obtain rfl := Nat.le_zero.mp hl
    exact hE.eq_of_le (a := a) (k := 0) (fun _ h ↦ (Nat.not_lt_zero _ h).elim) le_rfl ▸
      ha 0 k.zero_le
  rcases hx j with ⟨k, hk, hkm, hxe⟩ | ⟨hn, -⟩ <;> rcases hy j with ⟨l, hl, hlm, hye⟩ | ⟨hn', -⟩
  · obtain ⟨rfl, hab⟩ := (hE _ _ _ _).mp (hxe.symm.trans (h.trans hye))
    rcases hx i with ⟨m, hm, hmm, hxi⟩ | ⟨hm, hxi⟩ <;>
      rcases hy i with ⟨n, hn, hnm, hyi⟩ | ⟨hn, hyi⟩
    · have hmn : m = n := le_antisymm (hnm m (key hab hkm m hm))
        (hmm n (key (fun m hm ↦ (hab m hm).symm) hlm n hn))
      rw [hxi, hyi, ← hmn]
      exact hE.eq_of_le hab (hkm m (mono hm))
    · exact (hn m (key hab hkm m hm)).elim
    · exact (hm n (key (fun m hm ↦ (hab m hm).symm) hlm n hn)).elim
    · rw [hxi, hyi]
  · exact (first hk hn').elim
  · exact (first hl hn).elim
  · rcases hx i with ⟨m, hm, -⟩ | ⟨-, hxi⟩
    · exact (hn m (mono hm)).elim
    rcases hy i with ⟨m, hm, -⟩ | ⟨-, hyi⟩
    · exact (hn' m (mono hm)).elim
    rw [hxi, hyi]

theorem Numbers.injective (hE : Numbers E) {a b x : ℕ → ℕ} (hx : IsStall E a x)
    (hy : IsStall E b x) : a = b := by
  funext n
  let i := (Finset.range (n + 2)).sup (E a)
  have hi : Adm E a i (n + 1) := fun l hl ↦
    Finset.le_sup (f := E a) (Finset.mem_range.mpr (by omega))
  rcases hx i with ⟨k, -, hk, hxe⟩ | ⟨h, -⟩
  swap
  · exact (h _ hi).elim
  have hnk := hk _ hi
  rcases hy i with ⟨l, -, -, hye⟩ | ⟨h, hye⟩
  · exact ((hE _ _ _ _).mp (hxe.symm.trans hye)).2 n (by omega)
  · refine (h 0 fun l hl ↦ ?_).elim
    obtain rfl := Nat.le_zero.mp hl
    exact hE.eq_of_le (a := a) (k := 0) (fun _ h ↦ (Nat.not_lt_zero _ h).elim) le_rfl ▸
      hi 0 (Nat.zero_le _)

/-- Fix a predictor `v` which takes every value infinitely often, and an `f` above the
identity. The functions whose codes are not predicted along `f` beyond `N` have a common
bound: once `v` guesses the number of an initial segment, the next segment has a small number. -/
theorem Numbers.compact (hE : Numbers E) {f v : ℕ → ℕ} (hf : ∀ n, n ≤ f n)
    (hv : ∀ k N, ∃ n, N ≤ n ∧ v n = k) (N k : ℕ) :
    ∃ b, ∀ a x, IsStall E a x → (∀ n, N ≤ n → x (f n) ≠ v n) → a k ≤ b := by
  let B (a : ℕ → ℕ) := ∃ x, IsStall E a x ∧ ∀ n, N ≤ n → x (f n) ≠ v n
  have hstep (k) (a) (ha : B a) : ∃ c, ∀ b, (∀ j < k, a j = b j) → B b → E b (k + 1) ≤ c := by
    obtain ⟨n, hn, hvn⟩ := hv (E a k) (N + (Finset.range (k + 1)).sup (E a))
    refine ⟨f n, fun b hab ⟨x, hx, hb⟩ ↦ ?_⟩
    have hk : Adm E b (f n) k := fun l hl ↦ by
      rw [← hE.eq_of_le hab hl]
      have := Finset.le_sup (f := E a) (Finset.mem_range.mpr (Nat.lt_succ_of_le hl))
      exact this.trans (((Nat.le_add_left _ _).trans hn).trans (hf n))
    rcases hx (f n) with ⟨m, hm, hmm, hxe⟩ | ⟨h, -⟩
    · refine hm (k + 1) (lt_of_le_of_ne (hmm k hk) ?_)
      rintro rfl
      exact hb n ((Nat.le_add_right _ _).trans hn)
        (hxe.trans ((hE.eq_of_le hab le_rfl).symm.trans hvn.symm))
    · exact (h k hk).elim
  have hall (k) : ∃ c, ∀ a, B a → E a k ≤ c := by
    induction k with
    | zero => exact ⟨E 0 0, fun a _ ↦ ((hE _ _ _ _).mpr ⟨rfl, fun j hj ↦ by omega⟩).le⟩
    | succ k ih =>
      obtain ⟨c, hc⟩ := ih
      have (m : ℕ) : ∃ d, ∀ a, B a → E a k = m → E a (k + 1) ≤ d := by
        by_cases h : ∃ a, B a ∧ E a k = m
        · obtain ⟨a, ha, rfl⟩ := h
          obtain ⟨d, hd⟩ := hstep k a ha
          exact ⟨d, fun b hb he ↦ hd b ((hE _ _ _ _).mp he.symm).2 hb⟩
        · exact ⟨0, fun a ha hm ↦ (h ⟨a, ha, hm⟩).elim⟩
      choose d hd using this
      exact ⟨(Finset.range (c + 1)).sup d, fun a ha ↦ (hd _ a ha rfl).trans
        (Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le (hc a ha))))⟩
  obtain ⟨c, hc⟩ := hall (k + 1)
  have (m : ℕ) : ∃ d, ∀ a, E a (k + 1) = m → a k ≤ d := by
    by_cases h : ∃ a, E a (k + 1) = m
    · obtain ⟨a, rfl⟩ := h
      exact ⟨a k, fun b hb ↦ (((hE _ _ _ _).mp hb).2 k (Nat.lt_succ_self k)).le⟩
    · exact ⟨0, fun a hm ↦ (h ⟨a, hm⟩).elim⟩
  choose d hd using this
  exact ⟨(Finset.range (c + 1)).sup d, fun a x hx hn ↦ (hd _ a rfl).trans
    (Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le (hc a ⟨x, hx, hn⟩))))⟩

end Stall

/-! ### The codes belong to the model -/

/-- The initial segment of `a` of length `k`. -/
@[expose] noncomputable def seg (a : ℕ → ℕ) (k : ℕ) : ZFSet.{u} := restrict (code a) (zfNat k)

theorem pair_mem_seg {a : ℕ → ℕ} {k j n : ℕ} :
    ZFSet.pair (zfNat.{u} j) (zfNat n) ∈ seg a k ↔ a j = n ∧ j < k := by
  rw [seg, pair_mem_restrict, pair_code, zfNat_mem_iff]

private theorem seg_subset_code {a : ℕ → ℕ} {k : ℕ} : seg.{u} a k ⊆ code a :=
  fun _ h ↦ (mem_restrict.mp h).1

private theorem isFunc_seg (a : ℕ → ℕ) (k : ℕ) :
    ZFSet.IsFunc (zfNat.{u} k) ZFSet.omega (seg a k) := by
  have hf := isFunc_code.{u} a
  refine ⟨fun p hp ↦ ?_, fun j hj ↦ ?_⟩
  · obtain ⟨h, j, hj, b, rfl⟩ := mem_restrict.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.pair_mem_prod.mp (hf.1 h)).2⟩
  · obtain ⟨b, hb, hu⟩ := hf.2 j (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj)
    exact ⟨b, mem_restrict.mpr ⟨hb, j, hj, b, rfl⟩, fun c hc ↦ hu c (seg_subset_code hc)⟩

theorem seg_mem (a : ℕ → ℕ) (k : ℕ) : seg.{u} a k ∈ finSeqs ZFSet.omega :=
  mem_finSeqs.mpr ⟨_, zfNat_mem_omega k, isFunc_seg a k⟩

private theorem subset_seg {a : ℕ → ℕ} {k l : ℕ} (h : seg.{u} a k ⊆ seg a l) : k ≤ l := by
  by_contra! hlt
  exact (pair_mem_seg.mp (h (pair_mem_seg.mpr ⟨rfl, hlt⟩))).2.false

private theorem seg_mono {a : ℕ → ℕ} {k l : ℕ} (h : k ≤ l) : seg.{u} a k ⊆ seg a l := fun p hp ↦ by
  obtain ⟨hp, j, hj, b, rfl⟩ := mem_restrict.mp hp
  exact mem_restrict.mpr ⟨hp, j, zfNat_subset_iff.mpr h hj, b, rfl⟩

private theorem seg_eq {a b : ℕ → ℕ} {k l : ℕ} :
    seg.{u} a k = seg b l ↔ k = l ∧ ∀ j < k, a j = b j := by
  constructor
  · intro h
    have hd := (dom_eq_of_isFunc (isFunc_seg.{u} a k)).symm.trans
      ((congrArg dom h).trans (dom_eq_of_isFunc (isFunc_seg b l)))
    exact ⟨zfNat_injective hd, fun j hj ↦
      (pair_mem_seg.mp (h ▸ pair_mem_seg.mpr ⟨rfl, hj⟩ : _ ∈ seg.{u} b l)).1.symm⟩
  · rintro ⟨rfl, h⟩
    have key {a b : ℕ → ℕ} (h : ∀ j < k, a j = b j) : seg.{u} a k ⊆ seg b k := fun p hp ↦ by
      obtain ⟨j, hj, n, hn, rfl⟩ := ZFSet.mem_prod.mp ((isFunc_seg a k).1 hp)
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨rfl, hj⟩ := pair_mem_seg.mp hp
      exact pair_mem_seg.mpr ⟨(h j hj).symm, hj⟩
    exact subset_antisymm (key h) (key fun j hj ↦ (h j hj).symm)

private theorem eq_seg {a : ℕ → ℕ} {s : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega)
    (h : s ⊆ code a) : ∃ k, s = seg a k := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  refine ⟨k, subset_antisymm (fun p hp ↦ ?_) fun p hp ↦ ?_⟩
  · obtain ⟨j, hj, n, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact mem_restrict.mpr ⟨h hp, j, hj, n, rfl⟩
  · obtain ⟨hp, j, hj, n, rfl⟩ := mem_restrict.mp hp
    obtain ⟨b, hb, -⟩ := hf.2 j hj
    rwa [(isFunction_of_isFunc (isFunc_code a)).2 _ _ _ hp (h hb)]

/-- The formula for `Adm`. -/
private def SetAdm (e s i : ZFSet.{u}) : Prop :=
  ∀ t ∈ finSeqs ZFSet.omega, t ⊆ s → ∀ n ∈ ZFSet.omega, ZFSet.pair t n ∈ e → n ⊆ i

/-- The formula for the value of a code at `i`. -/
private def SetStall (e a i n : ZFSet.{u}) : Prop :=
  (∃ s ∈ finSeqs ZFSet.omega, s ⊆ a ∧ SetAdm e s i ∧
    (∀ t ∈ finSeqs ZFSet.omega, t ⊆ a → SetAdm e t i → t ⊆ s) ∧ ZFSet.pair s n ∈ e) ∨
  ((∀ s ∈ finSeqs ZFSet.omega, s ⊆ a → ¬ SetAdm e s i) ∧ n = ∅)

private theorem pureDelta0_setAdm (s i S w e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ t ∈ ρ S, t ⊆ ρ s → ∀ n ∈ ρ w, ZFSet.pair t n ∈ ρ e → n ⊆ ρ i) :=
  PureDelta0.ball S ((PureDelta0.subset 0 (s + 1)).imp (PureDelta0.ball (w + 1)
    ((PureDelta0.pair_mem 1 0 (e + 2)).imp (PureDelta0.subset 0 (i + 2)))))

private theorem pureDelta0_setStall (a i n S w e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    (∃ s ∈ ρ S, s ⊆ ρ a ∧ (∀ t ∈ ρ S, t ⊆ s → ∀ n ∈ ρ w, ZFSet.pair t n ∈ ρ e → n ⊆ ρ i) ∧
      (∀ t ∈ ρ S, t ⊆ ρ a → (∀ t' ∈ ρ S, t' ⊆ t → ∀ n ∈ ρ w, ZFSet.pair t' n ∈ ρ e → n ⊆ ρ i) →
        t ⊆ s) ∧ ZFSet.pair s (ρ n) ∈ ρ e) ∨
    ((∀ s ∈ ρ S, s ⊆ ρ a → ¬ ∀ t ∈ ρ S, t ⊆ s → ∀ n ∈ ρ w, ZFSet.pair t n ∈ ρ e → n ⊆ ρ i) ∧
      ρ n = ∅)) :=
  (PureDelta0.bex S ((PureDelta0.subset 0 (a + 1)).and
    ((pureDelta0_setAdm 0 (i + 1) (S + 1) (w + 1) (e + 1)).and
      ((PureDelta0.ball (S + 1) ((PureDelta0.subset 0 (a + 2)).imp
        ((pureDelta0_setAdm 0 (i + 2) (S + 2) (w + 2) (e + 2)).imp (PureDelta0.subset 0 1)))).and
          (PureDelta0.pair_mem 0 (n + 1) (e + 1)))))).or
    ((PureDelta0.ball S ((PureDelta0.subset 0 (a + 1)).imp
      (pureDelta0_setAdm 0 (i + 1) (S + 1) (w + 1) (e + 1)).not)).and (PureDelta0.isEmpty n))

/-- An internally definable assignment of nested codes to a family of functions. -/
theorem exists_coding {F : ZFSet.{u}} (hF : F ∈ M) (hs : F ⊆ omegaFunsIn M) :
    ∃ E : (ℕ → ℕ) → ℕ → ℕ, Numbers E ∧ ∃ C ∈ M, ZFSet.IsFunc F (omegaFunsIn M) C ∧
      ∀ a x : ℕ → ℕ, ZFSet.pair (code a) (code x) ∈ C → IsStall E a x := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  obtain ⟨e, he, hei⟩ := isCountableIn_finSeqs_omega (M := M)
  obtain ⟨r, hr, hri⟩ := exists_index hei
  let E (a : ℕ → ℕ) (k : ℕ) := r (seg a k)
  have hEr (a k n) : ZFSet.pair (seg.{u} a k) (zfNat n) ∈ e ↔ E a k = n := hr _ (seg_mem a k) n
  have hE : Numbers E := fun a b k l ↦
    ⟨fun h ↦ seg_eq.mp (hri _ (seg_mem a k) _ (seg_mem b l) h), fun h ↦ congrArg r (seg_eq.mpr h)⟩
  have hadm (a : ℕ → ℕ) (k i : ℕ) : SetAdm e (seg a k) (zfNat i) ↔ Adm E a i k := by
    constructor
    · exact fun h l hl ↦ zfNat_subset_iff.mp
        (h _ (seg_mem a l) (seg_mono hl) _ (zfNat_mem_omega _) ((hEr a l _).mpr rfl))
    · intro h t ht hts
      obtain ⟨l, rfl⟩ := eq_seg ht (fun _ h ↦ seg_subset_code (hts h))
      refine forall_mem_omega.mpr fun n hn ↦ zfNat_subset_iff.mpr ?_
      exact (hEr a l n).mp hn ▸ h l (subset_seg hts)
  have hst (a : ℕ → ℕ) (i n : ℕ) : SetStall e (code a) (zfNat i) (zfNat n) ↔
      (∃ k, Adm E a i k ∧ (∀ l, Adm E a i l → l ≤ k) ∧ n = E a k) ∨
        ((∀ k, ¬ Adm E a i k) ∧ n = 0) := by
    refine or_congr ⟨?_, ?_⟩ (and_congr ⟨?_, ?_⟩ ?_)
    · rintro ⟨s, hs, hsa, h1, h2, h3⟩
      obtain ⟨k, rfl⟩ := eq_seg hs hsa
      exact ⟨k, (hadm a k i).mp h1, fun l hl ↦ subset_seg (h2 _ (seg_mem a l) seg_subset_code
        ((hadm a l i).mpr hl)), ((hEr a k n).mp h3).symm⟩
    · rintro ⟨k, h1, h2, h3⟩
      refine ⟨_, seg_mem a k, seg_subset_code, (hadm a k i).mpr h1, fun t ht hta h ↦ ?_,
        (hEr a k n).mpr h3.symm⟩
      obtain ⟨l, rfl⟩ := eq_seg ht hta
      exact seg_mono (h2 l ((hadm a l i).mp h))
    · exact fun h k hk ↦ h _ (seg_mem a k) seg_subset_code ((hadm a k i).mpr hk)
    · intro h s hs hsa hsi
      obtain ⟨k, rfl⟩ := eq_seg hs hsa
      exact h k ((hadm a k i).mp hsi)
    · exact zfNat_injective.{u}.eq_iff (b := 0)
  let R (a x : ZFSet.{u}) := ∀ i ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
    ZFSet.pair i n ∈ x → SetStall e a i n
  have hR : Definable2 M R := by
    have h := PureDelta0.ball 2 (PureDelta0.ball 3 ((PureDelta0.pair_mem.{u} 1 0 3).imp
      (pureDelta0_setStall 2 1 0 5 4 6)))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, finSeqs ZFSet.omega, e]
      (by simp [hW, hS, he])).of_iff fun _ _ ↦ Iff.rfl
  have hRn (a x : ℕ → ℕ) : R (code a) (code x) ↔ IsStall E a x := by
    simp only [R, forall_mem_omega, pair_code, hst, IsStall, forall_eq']
  obtain ⟨C, hC, hf, hCs⟩ := exists_selector_of_definable hF (omegaFunsIn_mem (M := M)) hR
    fun a ha ↦ by
      obtain ⟨a, rfl, haM⟩ := exists_code_in (hs ha)
      have hd : Definable2 M (SetStall e (code a)) :=
        ((pureDelta0_setStall 2 0 1 4 3 5).toDefinable2 (M := M)
          [code a, ZFSet.omega, finSeqs ZFSet.omega, e]
          (by simp [hW, hS, he, haM])).of_iff fun _ _ ↦ Iff.rfl
      obtain ⟨x, hx, hxs⟩ := choose_fun hd fun i ↦ by
        simp only [hst]
        exact hE.exists_value a i
      refine ⟨_, code_mem_iff.mpr hx, (hRn a x).mpr fun i ↦ (hst a i _).mp (hxs i)⟩
  refine ⟨E, hE, C, hC, hf, fun a x h ↦ (hRn a x).mp ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf) h]
  exact hCs _ (ZFSet.pair_mem_prod.mp (hf.1 h)).1

end TopologyByExample.Forcing.BorelIn
