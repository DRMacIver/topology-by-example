/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenColouring.SigmaCentred
import Mathlib.Data.Set.Card.Arithmetic
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# NSV towers under the continuum hypothesis

Under the continuum hypothesis there is an NSV tower, that is, an increasing `ω₁`-tower `A` such
that the poset `P(A, C)` of Nyikos, Soukup and Veličković is ccc for every club `C`; but there is
no such tower for which all these posets are `σ`-centred.

*Existence.* List the sequences of pairs of sets of integers as `e v`, `v < ω₁`. Choose `A δ` by
recursion so that for every `v < δ` whose sets are almost contained in finite unions of earlier
members, and for arbitrarily large `n`, every pair of traces on `n` occurring in `e v` also occurs
for some pair of `e v` both members of which are contained in `A δ` beyond `n`. Let `W` be an
uncountable set of conditions. For each condition `r` choose countably many `h` such that `r ∪ h`
is in `W` and all traces of such `h` occur among them. Let `δ ∈ C` be closed under these choices,
and let `p ∈ W` not be supported below `δ`. No triple of `p` straddles `δ`. So `p = r ∪ h` with `r`
supported below `δ` and the sets of `h` almost disjoint from `A δ`, and `p` is compatible with
`r ∪ h'` for some chosen `h'`.

*Failure for `σ`-centred posets.* If `P(A, C)` is `σ`-centred, then there is a countable family of
sets of integers separating the two sets of every condition. For a countable family `Z` and an
index `x` there is `b > x` such that no member of `Z` contains `A b \ A x` and is disjoint from
`A (b + 1) \ A b`. A club whose gaps exceed these indices for `ℵ₁` families defeats all of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample

namespace NSVTowers

open OrdinalCombinatorics

private theorem cof_omegaOne_ne : Order.cof OmegaOne ≠ ℵ₀ := by
  have h : Order.cof OmegaOne = ℵ₁ :=
    (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_omega_eq
  rw [h]
  exact aleph0_lt_aleph_one.ne'

private instance : IsRegularCardinalOrder OmegaOne :=
  ⟨by
    have h : Order.cof OmegaOne = ℵ₁ :=
      (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_omega_eq
    rw [h, ord_aleph]
    exact (Ordinal.type_toType _).le⟩

/-- The countable ordinals closed under a function form a club. -/
private theorem isClub_closed_under (f : OmegaOne → OmegaOne) :
    IsClub {d | ∀ b < d, f b < d} :=
  IsClub.diag cof_omegaOne_ne fun b ↦ isClub_Ioi (f b)

/-- Countably many countable ordinals have a strict upper bound. -/
private theorem exists_strict_bound {S : Set OmegaOne} (hS : S.Countable) :
    ∃ b, ∀ x ∈ S, x < b := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hS
  exact ⟨Order.succ b, fun x hx ↦ Order.lt_succ_of_le (hb hx)⟩

/-! ### No `σ`-centred tower -/

/-- A countable family of sets fails to separate two consecutive layers of a tower at some later
index. -/
private theorem exists_not_separating {A : OmegaOne → Set ℕ} (hA : IsIncreasingOmega1Tower A)
    (Z : ℕ → Set ℕ) (x : OmegaOne) : ∃ b, x < b ∧
      ∀ n, A b \ A x ⊆ Z n → ¬Disjoint (A (Order.succ b) \ A b) (Z n) := by
  by_contra! h
  choose! n hn hd using h
  obtain ⟨m, hm⟩ : ∃ m, ¬{b | x < b ∧ n b = m}.Countable := by
    by_contra! hc
    refine not_countable_univ (((countable_iUnion hc).union (OmegaOne.countable_Iic x)).mono
      fun b _ ↦ ?_)
    rcases lt_or_ge x b with hb | hb
    · exact Or.inl (mem_iUnion.mpr ⟨n b, hb, rfl⟩)
    · exact Or.inr hb
  obtain ⟨b, hb, c, hc, hne⟩ : {b | x < b ∧ n b = m}.Nontrivial := by
    by_contra hs
    exact hm (not_nontrivial_iff.mp hs).countable
  wlog hbc : b < c generalizing b c
  · exact this c hc b hb hne.symm (hne.lt_or_gt.resolve_left hbc)
  have hle : (A (Order.succ b) \ A c).Finite := by
    rcases (Order.succ_le_of_lt hbc).eq_or_lt with he | hl
    · rw [he, sdiff_self]
      exact finite_empty
    · exact (hA.2 _ _ hl).1
  obtain ⟨k, hk, hk'⟩ := ((hA.2 b _ (Order.lt_succ b)).2.sdiff
    (hle.union (hA.2 x b hb.1).1)).nonempty
  have h₁ : k ∈ A c \ A x := by
    refine ⟨by_contra fun hc ↦ hk' (Or.inl ⟨hk.1, hc⟩), fun hx ↦ hk' (Or.inr ⟨hx, hk.2⟩)⟩
  have h₂ := hn c hc.1 h₁
  rw [hc.2, ← hb.2] at h₂
  exact disjoint_left.mp (hd b hb.1) hk h₂

/-- Under the continuum hypothesis no NSV tower is `σ`-centred. -/
theorem not_existsSigmaCentredNSVTower_of_ch (hCH : continuum.{0} = ℵ₁) :
    ¬ExistsSigmaCentredNSVTower := by
  classical
  rintro ⟨A, hA, hSC⟩
  obtain ⟨Z, hZ⟩ : ∃ Z : OmegaOne → ℕ → Set ℕ, Function.Surjective Z := by
    have : #(ℕ → Set ℕ) = #OmegaOne := by
      rw [OrdinalCardinalities.omegaOne, ← hCH]
      simp
    obtain ⟨e⟩ := Cardinal.eq.mp this
    exact ⟨e.symm, e.symm.surjective⟩
  choose b hxb hb using fun v ↦ exists_not_separating hA (Z v)
  choose f hf using fun x ↦ exists_strict_bound
    (((OmegaOne.countable_Iic x).image fun v ↦ Order.succ (b v x)).union (countable_singleton x))
  let C : Set OmegaOne := {d | ∀ x < d, f x < d}
  have hC : IsClub C := isClub_closed_under f
  obtain ⟨𝒞, h𝒞, h𝒞c, h𝒞u⟩ := hSC C hC
  have h𝒞ne : 𝒞.Nonempty := by
    obtain ⟨c, hc, -⟩ := mem_sUnion.mp (h𝒞u ▸ mem_univ (Classical.arbitrary (nsvPoset A C)))
    exact ⟨c, hc⟩
  obtain ⟨Q, rfl⟩ := h𝒞.exists_eq_range h𝒞ne
  obtain ⟨v, hv⟩ := hZ fun n ↦ ⋃ p ∈ Q n, nsvUnion A p.val.1
  obtain ⟨c, hcC, hvc⟩ := hC.isCofinal v
  -- Every point of `C` above `c` is above the bad index.
  have hgap (d : OmegaOne) (hd : d ∈ C) (hcd : c < d) : Order.succ (b v c) < d :=
    (hf c _ (Or.inl ⟨v, hvc, rfl⟩)).trans (hd c hcd)
  let t₀ : nsvTriples C := ⟨(c, b v c, 0), hxb v c, fun d hd h ↦
    ((Order.le_succ _).trans_lt (hgap d hd h.1)).not_ge h.2⟩
  let t₁ : nsvTriples C := ⟨(b v c, Order.succ (b v c), 0), Order.lt_succ _, fun d hd h ↦
    (hgap d hd ((hxb v c).trans h.1)).not_ge h.2⟩
  have h₀ : nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2 = A (b v c) \ A c := by
    simp [nsvBasicSet, t₀]
  have h₁ : nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2 = A (Order.succ (b v c)) \ A (b v c) := by
    simp [nsvBasicSet, t₁]
  let p : nsvPoset A C := ⟨({t₀}, {t₁}), fun s hs t ht ↦ by
    rw [Finset.mem_singleton.mp hs, Finset.mem_singleton.mp ht, h₀, h₁]
    exact disjoint_left.mpr fun k hk hk' ↦ hk'.2 hk.1⟩
  obtain ⟨_, ⟨n, rfl⟩, hpn⟩ := mem_sUnion.mp (h𝒞u ▸ mem_univ p)
  refine hb v c n ?_ ?_
  · rw [hv, ← h₀]
    exact (subset_biUnion_of_mem (u := fun t : nsvTriples C ↦
      nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2) (Finset.mem_singleton_self t₀)).trans
      (subset_biUnion_of_mem (u := fun p : nsvPoset A C ↦ nsvUnion A p.val.1) hpn)
  · rw [hv, ← h₁]
    simp only [disjoint_iUnion_right]
    intro q hq
    obtain ⟨r, hr⟩ := h𝒞c _ (mem_range_self n) {p, q} (by simp [insert_subset_iff, hpn, hq])
    have hd := disjoint_nsvUnion_iff.mpr r.property
    refine (hd.mono (nsvUnion_mono (hr q (by simp)).1)
      ((subset_biUnion_of_mem (u := fun t : nsvTriples C ↦
        nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2) (Finset.mem_singleton_self t₁)).trans
        (nsvUnion_mono (hr p (by simp)).2))).symm

/-! ### The recursion step -/

/-- Countably many members of an ideal of co-infinite sets, each chosen after a finite initial
segment has been fixed, are contained in one co-infinite set beyond these segments. -/
private theorem exists_coinfinite_union {I : Set (Set ℕ)} (hempty : ∅ ∈ I)
    (hunion : ∀ s ∈ I, ∀ t ∈ I, s ∪ t ∈ I) (hco : ∀ s ∈ I, sᶜ.Infinite) {X : ℕ → ℕ → Set ℕ}
    (hXm : ∀ j m, X j m \ Iio m ∈ I) :
    ∃ B : Set ℕ, Bᶜ.Infinite ∧ ∀ j, ∃ m ≥ j, X j m \ Iio m ⊆ B := by
  have hstep (j : ℕ) (s : I × ℕ) : ∃ k, s.2 ≤ k ∧ k ∉ s.1.val ∪ X j s.2 \ Iio s.2 := by
    obtain ⟨k, hk, hk'⟩ := (hco _ (hunion _ s.1.property _ (hXm j s.2))).exists_gt s.2
    exact ⟨k, hk'.le, hk⟩
  choose k hkm hk using hstep
  let S : ℕ → I × ℕ := Nat.rec (⟨∅, hempty⟩, 0) fun j s ↦
    (⟨s.1.val ∪ X j s.2 \ Iio s.2, hunion _ s.1.property _ (hXm j s.2)⟩, k j s + 1)
  have hS₁ (j : ℕ) : (S (j + 1)).1.val = (S j).1.val ∪ X j (S j).2 \ Iio (S j).2 := rfl
  have hS₂ (j : ℕ) : (S (j + 1)).2 = k j (S j) + 1 := rfl
  have hmono : StrictMono fun j ↦ (S j).2 := strictMono_nat_of_lt_succ fun j ↦ by
    rw [hS₂]
    exact Nat.lt_succ_of_le (hkm j _)
  have hstay (i j : ℕ) (hij : i ≤ j) (n : ℕ) (hn : n < (S i).2) (hnj : n ∈ (S j).1.val) :
      n ∈ (S i).1.val := by
    induction j, hij using Nat.le_induction with
    | base => exact hnj
    | succ j hij ih =>
      rw [hS₁] at hnj
      rcases hnj with hnj | hnj
      · exact ih hnj
      · exact (hnj.2 (hn.trans_le (hmono.monotone hij))).elim
  refine ⟨⋃ j, (S j).1.val, ?_, fun j ↦ ⟨(S j).2, hmono.le_apply, ?_⟩⟩
  · refine infinite_of_injective_forall_mem (f := fun j ↦ k j (S j))
      (strictMono_nat_of_lt_succ fun j ↦ ?_).injective fun j hj ↦ ?_
    · have := hkm (j + 1) (S (j + 1))
      rw [hS₂] at this
      exact this
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hj
      have hj' : k j (S j) ∉ (S (j + 1)).1.val := hk j _
      rcases le_total i (j + 1) with hij | hij
      · have hsub : Monotone fun j ↦ (S j).1.val :=
          monotone_nat_of_le_succ fun j ↦ (hS₁ j).ge.trans' subset_union_left
        exact hj' (hsub hij hi)
      · exact hj' (hstay _ _ hij _ (by rw [hS₂]; exact Nat.lt_succ_self _) hi)
  · exact (subset_union_right.trans (hS₁ j).ge).trans (subset_iUnion (fun j ↦ (S j).1.val) (j + 1))

/-- The sets almost contained in a finite union of members of a family. -/
private def almostIdeal {J : Type*} (A : J → Set ℕ) : Set (Set ℕ) :=
  {s | ∃ t : Set J, t.Finite ∧ (s \ ⋃ a ∈ t, A a).Finite}

private theorem almostIdeal_mono {J : Type*} {A : J → Set ℕ} {s t : Set ℕ}
    (ht : t ∈ almostIdeal A) (h : s ⊆ t) : s ∈ almostIdeal A := by
  obtain ⟨u, hu, hu'⟩ := ht
  exact ⟨u, hu, hu'.subset (sdiff_subset_sdiff_left h)⟩

private theorem almostIdeal_biUnion {J K : Type*} {A : J → Set ℕ} {F : Set K} (hF : F.Finite)
    {s : K → Set ℕ} (hs : ∀ i ∈ F, s i ∈ almostIdeal A) : (⋃ i ∈ F, s i) ∈ almostIdeal A := by
  choose! u hu hu' using hs
  refine ⟨⋃ i ∈ F, u i, hF.biUnion hu, (hF.biUnion hu').subset ?_⟩
  rintro n ⟨hn, hn'⟩
  obtain ⟨i, hi, hni⟩ := mem_iUnion₂.mp hn
  refine mem_iUnion₂.mpr ⟨i, hi, hni, fun h ↦ hn' ?_⟩
  obtain ⟨a, ha, hna⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨a, mem_iUnion₂.mpr ⟨i, hi, ha⟩, hna⟩

private theorem almostIdeal_union {J : Type*} {A : J → Set ℕ} {s t : Set ℕ}
    (hs : s ∈ almostIdeal A) (ht : t ∈ almostIdeal A) : s ∪ t ∈ almostIdeal A := by
  have := almostIdeal_biUnion (A := A) (finite_univ (α := Bool)) (s := fun b ↦ cond b s t)
    (by simp [hs, ht])
  exact almostIdeal_mono this (union_subset (fun n hn ↦ mem_iUnion₂.mpr ⟨true, mem_univ _, hn⟩)
    fun n hn ↦ mem_iUnion₂.mpr ⟨false, mem_univ _, hn⟩)

private theorem mem_almostIdeal {J : Type*} {A : J → Set ℕ} {s : Set ℕ} (a : J)
    (h : (s \ A a).Finite) : s ∈ almostIdeal A :=
  ⟨{a}, finite_singleton a, by simpa using h⟩

/-- The requirement on the new member `B` posed by a sequence of pairs of sets: for arbitrarily
large `n`, each pair of traces on `n` occurs for some pair contained in `B` beyond `n`. -/
private def Serves (B : Set ℕ) (e : ℕ → Set ℕ × Set ℕ) : Prop :=
  ∀ m, ∃ n ≥ m, ∀ i, ∃ j, (e j).1 ∩ Iio n = (e i).1 ∩ Iio n ∧ (e j).2 ∩ Iio n = (e i).2 ∩ Iio n ∧
    ((e j).1 ∪ (e j).2) \ Iio n ⊆ B

/-- What is required of the member of the tower after the members `A`, where `e` lists the
sequences to be served. -/
private structure IsNext {J : Type*} (A : J → Set ℕ) (e : J → ℕ → Set ℕ × Set ℕ) (B : Set ℕ) :
    Prop where
  infinite : B.Infinite
  coinfinite : Bᶜ.Infinite
  finite_sdiff : ∀ a, (A a \ B).Finite
  infinite_sdiff : ∀ a, (B \ A a).Infinite
  serves : ∀ v, (∀ i, (e v i).1 ∪ (e v i).2 ∈ almostIdeal A) → Serves B (e v)

private theorem exists_isNext {J : Type*} [Countable J] [LinearOrder J] {A : J → Set ℕ}
    (hA : ∀ a b, a < b → (A a \ A b).Finite) (hAc : ∀ a, (A a)ᶜ.Infinite)
    (e : J → ℕ → Set ℕ × Set ℕ) : ∃ B, IsNext A e B := by
  classical
  have hco : ∀ s ∈ almostIdeal A, sᶜ.Infinite := by
    rintro s ⟨t, ht, hs⟩
    rcases t.eq_empty_or_nonempty with rfl | hne
    · simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty, sdiff_empty] at hs
      exact hs.infinite_compl
    · obtain ⟨b, hb, hbt⟩ := ht.exists_maximal hne
      have hfin : (s \ A b).Finite := by
        refine (hs.union (ht.biUnion (t := fun a ↦ A a \ A b) fun a ha ↦ ?_)).subset ?_
        · rcases lt_trichotomy a b with h | rfl | h
          · exact hA a b h
          · simp
          · exact (h.not_ge (hbt ha h.le)).elim
        · intro n hn
          by_cases h : n ∈ ⋃ a ∈ t, A a
          · obtain ⟨a, ha, hna⟩ := mem_iUnion₂.mp h
            exact Or.inr (mem_iUnion₂.mpr ⟨a, ha, hna, hn.2⟩)
          · exact Or.inl ⟨hn.1, h⟩
      exact ((hAc b).sdiff hfin).mono fun n (hn : n ∈ (A b)ᶜ \ (s \ A b)) hns ↦ hn.2 ⟨hns, hn.1⟩
  -- The sequences which can be served, each listed infinitely often, and the earlier members.
  let good (v : J) : Prop := ∀ i, (e v i).1 ∪ (e v i).2 ∈ almostIdeal A
  have hreq (v : J) (n : ℕ) : ∃ X ∈ almostIdeal A, good v → ∀ i, ∃ j,
      (e v j).1 ∩ Iio n = (e v i).1 ∩ Iio n ∧ (e v j).2 ∩ Iio n = (e v i).2 ∩ Iio n ∧
        (e v j).1 ∪ (e v j).2 ⊆ X := by
    by_cases hv : good v
    · let r (i : ℕ) : Set ℕ × Set ℕ := ((e v i).1 ∩ Iio n, (e v i).2 ∩ Iio n)
      have hr : (range r).Finite :=
        ((finite_Iio n).finite_subsets.prod (finite_Iio n).finite_subsets).subset (by
          rintro _ ⟨i, rfl⟩
          exact ⟨inter_subset_right, inter_subset_right⟩)
      choose! g hg using fun x (hx : x ∈ range r) ↦ hx
      refine ⟨⋃ x ∈ range r, ((e v (g x)).1 ∪ (e v (g x)).2),
        almostIdeal_biUnion hr fun x _ ↦ hv _, fun _ i ↦ ⟨g (r i), ?_, ?_, ?_⟩⟩
      · exact congrArg Prod.fst (hg _ (mem_range_self i))
      · exact congrArg Prod.snd (hg _ (mem_range_self i))
      · exact subset_biUnion_of_mem (u := fun x ↦ (e v (g x)).1 ∪ (e v (g x)).2)
          (mem_range_self i)
    · exact ⟨∅, ⟨∅, finite_empty, by simp⟩, fun h ↦ (hv h).elim⟩
  choose X hX hXv using hreq
  obtain ⟨B, hB, hBX⟩ : ∃ B : Set ℕ, Bᶜ.Infinite ∧
      ∀ v : J, ∀ m, (∃ n ≥ m, X v n \ Iio n ⊆ B) ∧ ∃ n, A v \ Iio n ⊆ B := by
    rcases isEmpty_or_nonempty J with hJ | hJ
    · exact ⟨∅, by simpa using infinite_univ, fun v ↦ (hJ.false v).elim⟩
    obtain ⟨l, hl⟩ := exists_surjective_nat J
    obtain ⟨B, hB, hBX⟩ := exists_coinfinite_union (I := almostIdeal A)
      ⟨∅, finite_empty, by simp⟩ (fun s hs t ht ↦ almostIdeal_union hs ht) hco
      (X := fun j m ↦ X (l j.unpair.1) m ∪ A (l j.unpair.1))
      (fun j m ↦ almostIdeal_mono
        (almostIdeal_union (hX _ _) (mem_almostIdeal (l j.unpair.1)
          (by rw [sdiff_self]; exact finite_empty))) sdiff_subset)
    refine ⟨B, hB, fun v m ↦ ?_⟩
    obtain ⟨i, rfl⟩ := hl v
    obtain ⟨n, hn, hnB⟩ := hBX (Nat.pair i m)
    have hi : (Nat.pair i m).unpair.1 = i := by simp
    rw [hi] at hnB
    exact ⟨⟨n, (Nat.right_le_pair i m).trans hn,
      (sdiff_subset_sdiff_left subset_union_left).trans hnB⟩,
      n, (sdiff_subset_sdiff_left subset_union_right).trans hnB⟩
  -- Add half of the complement.
  obtain ⟨H, H', hHH, hd, hcard⟩ := hB.exists_union_disjoint_cardinal_eq_of_infinite
  have hinf : H.Infinite ∧ H'.Infinite := by
    have : H.Infinite ∨ H'.Infinite := by rwa [← infinite_union, hHH]
    simp only [← infinite_coe_iff, Cardinal.infinite_iff,
      hcard] at this ⊢
    simpa using this
  have hfin (a : J) : (A a \ B).Finite := by
    obtain ⟨n, hn⟩ := (hBX a 0).2
    refine (finite_Iio n).subset fun k hk ↦ ?_
    by_contra hkn
    exact hk.2 (hn ⟨hk.1, hkn⟩)
  refine ⟨B ∪ H, hinf.1.mono subset_union_right, hinf.2.mono fun n hn ↦ ?_, fun a ↦ ?_,
    fun a ↦ ?_, fun v hv m ↦ ?_⟩
  · rintro (h | h)
    · exact (hHH.le (Or.inr hn)) h
    · exact disjoint_left.mp hd h hn
  · exact (hfin a).subset (sdiff_subset_sdiff_right subset_union_left)
  · exact (hinf.1.sdiff (hfin a)).mono fun n (hn : n ∈ H \ (A a \ B)) ↦
      ⟨Or.inr hn.1, fun h ↦ hn.2 ⟨h, hHH.le (Or.inl hn.1)⟩⟩
  · obtain ⟨n, hn, hnB⟩ := (hBX v m).1
    refine ⟨n, hn, fun i ↦ ?_⟩
    obtain ⟨j, h₁, h₂, h₃⟩ := hXv v n hv i
    exact ⟨j, h₁, h₂, ((sdiff_subset_sdiff_left h₃).trans hnB).trans subset_union_left⟩

/-- A tower every member of which serves all earlier sequences of a list. -/
private theorem exists_serving_tower (e : OmegaOne → ℕ → Set ℕ × Set ℕ) :
    ∃ A : OmegaOne → Set ℕ, ∀ d, IsNext (fun a : Iio d ↦ A a) (fun a : Iio d ↦ e a) (A d) := by
  classical
  let step (d : OmegaOne) (old : ∀ a, a < d → Set ℕ) : Set ℕ :=
    if h : ∃ B, IsNext (fun a : Iio d ↦ old a.val a.property) (fun a : Iio d ↦ e a) B then
      h.choose else ∅
  let A : OmegaOne → Set ℕ := wellFounded_lt.fix step
  have hA (d : OmegaOne) : A d = step d fun a _ ↦ A a := WellFounded.fix_eq _ _ _
  refine ⟨A, fun d ↦ ?_⟩
  induction d using WellFoundedLT.induction with
  | ind d ih =>
    have : Countable (Iio d) := (OmegaOne.countable_Iio d).to_subtype
    have h : ∃ B, IsNext (fun a : Iio d ↦ A a) (fun a : Iio d ↦ e a) B :=
      exists_isNext (J := Iio d) (fun a b hab ↦ (ih b b.property).finite_sdiff ⟨a, hab⟩)
        (fun a ↦ (ih a a.property).coinfinite) _
    rw [hA d, show step d (fun a _ ↦ A a) = h.choose from dite_eq_left h]
    exact h.choose_spec

/-! ### The countable chain condition -/

variable {A : OmegaOne → Set ℕ} {C : Set OmegaOne}

/-- Pairs of finite sets of triples. -/
private abbrev Pairs (C : Set OmegaOne) : Type := Finset (nsvTriples C) × Finset (nsvTriples C)

/-- All triples of the pair are below `d`. -/
private def Below (d : OmegaOne) (p : Pairs C) : Prop :=
  (∀ t ∈ p.1, t.val.2.1 < d) ∧ ∀ t ∈ p.2, t.val.2.1 < d

private theorem countable_below (d : OmegaOne) : {p : Pairs C | Below d p}.Countable := by
  classical
  have ht : {t : nsvTriples C | t.val.2.1 < d}.Countable := by
    refine countable_of_injective_of_countable_image (f := Subtype.val)
      Subtype.val_injective.injOn (((OmegaOne.countable_Iio d).prod
        ((OmegaOne.countable_Iio d).prod (countable_univ (α := ℕ)))).mono ?_)
    rintro _ ⟨t, ht, rfl⟩
    exact ⟨t.property.1.trans ht, ht, mem_univ _⟩
  have hF := Set.countable_ofPred_finite_subset ht
  refine ((hF.prod hF).preimage (f := fun p : Pairs C ↦ ((p.1 : Set (nsvTriples C)),
    (p.2 : Set (nsvTriples C)))) fun p q hpq ↦ ?_).mono fun p hp ↦ ?_
  · exact Prod.ext (Finset.coe_injective (congrArg Prod.fst hpq))
      (Finset.coe_injective (congrArg Prod.snd hpq))
  · exact ⟨⟨p.1.finite_toSet, hp.1⟩, p.2.finite_toSet, hp.2⟩

private theorem exists_below (p : Pairs C) : ∃ d, Below d p := by
  obtain ⟨d, hd⟩ := exists_strict_bound
    (S := (fun t : nsvTriples C ↦ t.val.2.1) '' (p.1 ∪ p.2 : Set (nsvTriples C)))
    ((p.1.finite_toSet.union p.2.finite_toSet).countable.image _)
  exact ⟨d, fun t ht ↦ hd _ ⟨t, Or.inl ht, rfl⟩, fun t ht ↦ hd _ ⟨t, Or.inr ht, rfl⟩⟩

/-- The pair of sets of integers determined by a pair of finite sets of triples. -/
private def sets (A : OmegaOne → Set ℕ) (p : Pairs C) : Set ℕ × Set ℕ :=
  (nsvUnion A p.1, nsvUnion A p.2)

/-- In a family of pairs, countably many members realise all finite traces. -/
private theorem exists_trace_sequence (E : Set (Pairs C)) (hE : E.Nonempty) :
    ∃ h : ℕ → Pairs C, (∀ i, h i ∈ E) ∧ ∀ p ∈ E, ∀ n, ∃ i,
      (sets A (h i)).1 ∩ Iio n = (sets A p).1 ∩ Iio n ∧
        (sets A (h i)).2 ∩ Iio n = (sets A p).2 ∩ Iio n := by
  classical
  let r (n : ℕ) (p : Pairs C) : Set ℕ × Set ℕ :=
    ((sets A p).1 ∩ Iio n, (sets A p).2 ∩ Iio n)
  have hr (n : ℕ) : (r n '' E).Countable :=
    ((finite_Iio n).finite_subsets.prod (finite_Iio n).finite_subsets).countable.mono (by
      rintro _ ⟨p, -, rfl⟩
      exact ⟨inter_subset_right, inter_subset_right⟩)
  have hS' (n : ℕ) : ∃ S ⊆ E, S.Countable ∧ r n '' S = r n '' E := by
    choose! g hg using fun x (hx : x ∈ r n '' E) ↦ hx
    refine ⟨g '' (r n '' E), ?_, (hr n).image g, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact (hg x hx).1
    · rw [image_image]
      exact (image_congr fun x hx ↦ (hg x hx).2).trans (image_id' _)
  choose S hSE hSc hS using hS'
  obtain ⟨p₀, hp₀⟩ := hE
  have hne : (⋃ n, S n).Nonempty := by
    have := (hS 0).ge (mem_image_of_mem (r 0) hp₀)
    obtain ⟨q, hq, -⟩ := this
    exact ⟨q, mem_iUnion.mpr ⟨0, hq⟩⟩
  obtain ⟨h, hh⟩ := (countable_iUnion hSc).exists_eq_range hne
  refine ⟨h, fun i ↦ ?_, fun p hp n ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hh ▸ mem_range_self i)
    exact hSE n hn
  · obtain ⟨q, hq, hqp⟩ := (hS n).ge (mem_image_of_mem (r n) hp)
    obtain ⟨i, rfl⟩ := hh ▸ mem_iUnion.mpr ⟨n, hq⟩
    exact ⟨i, congrArg Prod.fst hqp, congrArg Prod.snd hqp⟩

private theorem nsvUnion_union (s t : Finset (nsvTriples C)) [DecidableEq (nsvTriples C)] :
    nsvUnion A (s ∪ t) = nsvUnion A s ∪ nsvUnion A t := by
  ext n
  simp only [nsvUnion, mem_iUnion, mem_union, Finset.mem_union, exists_prop]
  constructor
  · rintro ⟨x, hx | hx, hn⟩
    exacts [Or.inl ⟨x, hx, hn⟩, Or.inr ⟨x, hx, hn⟩]
  · rintro (⟨x, hx, hn⟩ | ⟨x, hx, hn⟩)
    exacts [⟨x, Or.inl hx, hn⟩, ⟨x, Or.inr hx, hn⟩]

/-- Under the continuum hypothesis there is an NSV tower. -/
theorem existsNSVTower_of_ch (hCH : continuum.{0} = ℵ₁) : ExistsNSVTower := by
  classical
  obtain ⟨e, he⟩ : ∃ e : OmegaOne → ℕ → Set ℕ × Set ℕ, Function.Surjective e := by
    have : #(ℕ → Set ℕ × Set ℕ) = #OmegaOne := by
      rw [OrdinalCardinalities.omegaOne, ← hCH]
      simp
    obtain ⟨f⟩ := Cardinal.eq.mp this
    exact ⟨f.symm, f.symm.surjective⟩
  obtain ⟨A, hA⟩ := exists_serving_tower e
  have hfin (a b : OmegaOne) (hab : a ≤ b) : (A a \ A b).Finite := by
    rcases hab.eq_or_lt with rfl | hab
    · simp
    · exact (hA b).finite_sdiff ⟨a, hab⟩
  refine ⟨A, ⟨fun a ↦ (hA a).infinite, fun a b hab ↦ ⟨hfin a b hab.le,
    (hA b).infinite_sdiff ⟨a, hab⟩⟩⟩, fun C hC W hW ↦ ?_⟩
  by_contra hWc
  let W' : Set (Pairs C) := Subtype.val '' W
  -- For each `r` a sequence realising the traces of the pairs which extend `r` to a member of `W`.
  let E (r : Pairs C) : Set (Pairs C) := {h | (r.1 ∪ h.1, r.2 ∪ h.2) ∈ W'}
  have hseq (r : Pairs C) : ∃ h : ℕ → Pairs C, (E r).Nonempty → (∀ i, h i ∈ E r) ∧
      ∀ p ∈ E r, ∀ n, ∃ i, (sets A (h i)).1 ∩ Iio n = (sets A p).1 ∩ Iio n ∧
        (sets A (h i)).2 ∩ Iio n = (sets A p).2 ∩ Iio n := by
    by_cases hr : (E r).Nonempty
    · obtain ⟨h, hh⟩ := exists_trace_sequence (A := A) (E r) hr
      exact ⟨h, fun _ ↦ hh⟩
    · exact ⟨fun _ ↦ (∅, ∅), fun h ↦ (hr h).elim⟩
  choose h hh using hseq
  choose v hv using fun r ↦ he fun i ↦ sets A (h r i)
  choose b hb using fun p : Pairs C ↦ exists_below p
  choose f hf using fun x ↦ exists_strict_bound
    (((countable_below (C := C) (Order.succ x)).image v).union
      ((countable_below (C := C) (Order.succ x)).biUnion
        fun r _ ↦ countable_range fun i ↦ b (h r i)))
  obtain ⟨d, ⟨hd, hdC⟩, hd₀⟩ := (((isClub_closed_under f).inter cof_omegaOne_ne hC).inter
    cof_omegaOne_ne (isClub_Ioi ⊥)).nonempty
  -- A member of `W` which is not supported below `d`.
  obtain ⟨p, hpW, hpd⟩ : ∃ p ∈ W, ¬Below d p.val := by
    by_contra! hc
    exact hWc (((countable_below d).preimage Subtype.val_injective).mono fun p hp ↦ hc p hp)
  -- No triple straddles `d`, so `p` is a union of `r` below `d` and `q` above `d`.
  have hsplit (t : nsvTriples C) : t.val.2.1 < d ∨ d ≤ t.val.1 := by
    by_contra! hc
    exact t.property.2 d hdC ⟨hc.2, hc.1⟩
  let r : Pairs C := (p.val.1.filter fun t ↦ t.val.2.1 < d, p.val.2.filter fun t ↦ t.val.2.1 < d)
  let q : Pairs C := (p.val.1.filter fun t ↦ d ≤ t.val.1, p.val.2.filter fun t ↦ d ≤ t.val.1)
  have hrq : (r.1 ∪ q.1, r.2 ∪ q.2) = p.val := by
    refine Prod.ext ?_ ?_ <;>
    · simp only [r, q, ← Finset.filter_or, hsplit, Finset.filter_true]
  have hqE : q ∈ E r := ⟨p, hpW, hrq.symm⟩
  have hr : Below d r := ⟨fun t ht ↦ (Finset.mem_filter.mp ht).2,
    fun t ht ↦ (Finset.mem_filter.mp ht).2⟩
  -- The choices made for `r` are below `d`.
  obtain ⟨x, hxd, hrx⟩ : ∃ x < d, Below (Order.succ x) r := by
    let x : OmegaOne := (r.1 ∪ r.2).sup fun t ↦ t.val.2.1
    have hx (t : nsvTriples C) (ht : t ∈ r.1 ∪ r.2) : t.val.2.1 < Order.succ x :=
      Order.lt_succ_of_le (Finset.le_sup (f := fun t : nsvTriples C ↦ t.val.2.1) ht)
    refine ⟨x, (Finset.sup_lt_iff hd₀).mpr fun t ht ↦ ?_, fun t ht ↦ ?_, fun t ht ↦ ?_⟩
    · exact (Finset.mem_union.mp ht).elim (hr.1 t) (hr.2 t)
    · exact hx t (Finset.mem_union_left _ ht)
    · exact hx t (Finset.mem_union_right _ ht)
  have hvd : v r < d := (hf x _ (Or.inl ⟨r, hrx, rfl⟩)).trans (hd x hxd)
  have hbd (i : ℕ) : Below d (h r i) := by
    have : b (h r i) < d := (hf x _ (Or.inr (mem_iUnion₂.mpr ⟨r, hrx, i, rfl⟩))).trans (hd x hxd)
    exact ⟨fun t ht ↦ ((hb _).1 t ht).trans this, fun t ht ↦ ((hb _).2 t ht).trans this⟩
  obtain ⟨hhE, hht⟩ := hh r ⟨q, hqE⟩
  -- The sets of `q` are almost disjoint from `A d`.
  have hqA (s : Finset (nsvTriples C)) (hs : ∀ t ∈ s, d ≤ t.val.1) :
      (nsvUnion A s ∩ A d).Finite := by
    refine (s.finite_toSet.biUnion fun t ht ↦ hfin d t.val.1 (hs t ht)).subset ?_
    rintro n ⟨hn, hnd⟩
    obtain ⟨t, ht, hnt⟩ := mem_iUnion₂.mp hn
    exact mem_iUnion₂.mpr ⟨t, ht, hnd, hnt.1.2⟩
  obtain ⟨m, hm⟩ := ((hqA q.1 fun t ht ↦ (Finset.mem_filter.mp ht).2).union
    (hqA q.2 fun t ht ↦ (Finset.mem_filter.mp ht).2)).bddAbove
  -- The sets of the chosen pairs are below `A d`, so `A d` serves them.
  have hserve : Serves (A d) (e (v r)) := by
    refine (hA d).serves ⟨v r, hvd⟩ fun i ↦ ?_
    have hside (s : Finset (nsvTriples C)) (hs : ∀ t ∈ s, t.val.2.1 < d) :
        nsvUnion A s ∈ almostIdeal fun a : Iio d ↦ A a :=
      almostIdeal_biUnion s.finite_toSet fun t ht ↦ mem_almostIdeal (⟨_, hs t ht⟩ : Iio d)
        (finite_empty.subset fun n hn ↦ hn.2 hn.1.1.1)
    rw [show e (v r) i = sets A (h r i) from congrFun (hv r) i]
    exact almostIdeal_union (hside _ (hbd i).1) (hside _ (hbd i).2)
  obtain ⟨n, hn, hnj⟩ := hserve (m + 1)
  obtain ⟨i, hi₁, hi₂⟩ := hht q hqE n
  obtain ⟨j, hj₁, hj₂, hjA⟩ := hnj i
  rw [hv r] at hj₁ hj₂ hjA
  replace hj₁ := hj₁.trans hi₁
  replace hj₂ := hj₂.trans hi₂
  obtain ⟨w, hwW, hw⟩ : ∃ w : nsvPoset A C, w ∈ W ∧ w.val = (r.1 ∪ (h r j).1, r.2 ∪ (h r j).2) :=
    hhE j
  -- The member `w` of `W` obtained from the chosen pair is compatible with `p`.
  have hp' := disjoint_nsvUnion_iff.mpr p.property
  have hw' := disjoint_nsvUnion_iff.mpr w.property
  have hcomp : SetTheory.Compatible p w := by
    rw [compatible_nsvPoset_iff]
    rw [← hrq] at hp' ⊢
    rw [hw] at hw' ⊢
    simp only [nsvUnion_union, disjoint_union_left, disjoint_union_right] at hp' hw' ⊢
    have h₁ : Disjoint (nsvUnion A q.1) (nsvUnion A (h r j).2) := by
      refine disjoint_left.mpr fun k hk hk' ↦ ?_
      by_cases hkn : k < n
      · exact disjoint_left.mp hp'.2.2 hk (hj₂.le ⟨hk', hkn⟩).1
      · have := hm (Or.inl ⟨hk, hjA ⟨Or.inr hk', hkn⟩⟩)
        omega
    have h₂ : Disjoint (nsvUnion A (h r j).1) (nsvUnion A q.2) := by
      refine disjoint_left.mpr fun k hk hk' ↦ ?_
      by_cases hkn : k < n
      · exact disjoint_left.mp hp'.2.2 (hj₁.le ⟨hk, hkn⟩).1 hk'
      · have := hm (Or.inr ⟨hk', hjA ⟨Or.inl hk, hkn⟩⟩)
        omega
    tauto
  rw [show p = w from by_contra fun hne ↦ hW p hpW w hwW hne hcomp, hw] at hpd
  refine hpd ⟨fun t ht ↦ ?_, fun t ht ↦ ?_⟩
  · exact (Finset.mem_union.mp ht).elim (hr.1 t) ((hbd j).1 t)
  · exact (Finset.mem_union.mp ht).elim (hr.2 t) ((hbd j).2 t)

end NSVTowers

end TopologyByExample
