/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch09.S_splitting_uncountable

/-!
# Halbeisen 9.12: the partition number is the minimum of the splitting and bounding numbers

The item states that the partition number `𝔭𝔞𝔯` equals the minimum of the splitting number `𝔰`
and the bounding number `𝔟`. All three are the glossary's cardinal characteristics of Chapter 9
(`partitionNumber`, `splittingNumber`, `boundingNumber`), each the least cardinality of a family with
its property, so the claim is a single equality of `Cardinal.{0}` values. The statement is one theorem.

The proof has two inequalities. For the upper bounds, a splitting family gives a family of colourings
(a colouring is "inside `x`" for a member `x`), and a family of increasing majorants of an unbounded
family gives a family of colourings (a pair is coloured `0` when its smaller element `n` satisfies
`g n < m`); in each case an infinite set that is almost homogeneous for all of them would split some
member or dominate the unbounded family. For the lower bound, fewer than `min {𝔰, 𝔟}` colourings are
handled in three stages: a splitting-type argument makes each colouring eventually constant along a
thinning of `ω` (using `𝔰 > ℵ₀`, from the splitting-number lemma imported above), a domination argument
gives a single increasing majorant of all the thresholds, and a sparse subsequence of the last thinning
is then almost homogeneous for every colouring.

No degenerate-case hypothesis is added, and no claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Helpers for the upper bounds -/

/-- The colouring of finite sets that gives colour `0` to the subsets of `x` and colour `1` to the others. -/
private noncomputable def colourIn (x : Set ℕ) : Finset ℕ → Fin 2 := by
  classical
  exact fun s => if (s : Set ℕ) ⊆ x then 0 else 1

/-- The colouring of finite sets that gives colour `0` to a set `s` when some pair `n < m` in `s` has
`g n < m`. On two-element sets `{k, m}` with `k < m` this is `0` exactly when `g k < m`. -/
private noncomputable def colourB (g : ℕ → ℕ) : Finset ℕ → Fin 2 := by
  classical
  exact fun s => if ∃ n ∈ s, ∃ m ∈ s, n < m ∧ g n < m then 0 else 1

private lemma colourB_pair (g : ℕ → ℕ) {k m : ℕ} (hkm : k < m) :
    colourB g {k, m} = 0 ↔ g k < m := by
  unfold colourB
  split_ifs with hex
  · refine iff_of_true rfl ?_
    obtain ⟨n, hn, m', hm', hlt, hg⟩ := hex
    simp only [Finset.mem_insert, Finset.mem_singleton] at hn hm'
    rcases hn with rfl | rfl <;> rcases hm' with rfl | rfl
    · omega
    · exact hg
    · omega
    · omega
  · exact iff_of_false (by decide) (fun hg => hex ⟨k, by simp, m, by simp, hkm, hg⟩)

/-- The sum `n ↦ ∑_{k ≤ n} (g k + 1)`: strictly increasing and above `g` pointwise. -/
private def sumUp (g : ℕ → ℕ) (n : ℕ) : ℕ := ∑ k ∈ Finset.range (n + 1), (g k + 1)

private lemma sumUp_strictMono (g : ℕ → ℕ) : StrictMono (sumUp g) := by
  refine strictMono_nat_of_lt_succ (fun n => ?_)
  unfold sumUp
  rw [Finset.sum_range_succ _ (n + 1)]
  omega

private lemma le_sumUp (g : ℕ → ℕ) (n : ℕ) : g n ≤ sumUp g n := by
  unfold sumUp
  have h : g n + 1 ≤ ∑ k ∈ Finset.range (n + 1), (g k + 1) :=
    Finset.single_le_sum (f := fun k => g k + 1) (fun k _ => Nat.zero_le _)
      (Finset.self_mem_range_succ n)
  omega

/-- The least element of `H` above `n` (junk value `0` when there is none). -/
private noncomputable def nextIn (H : Set ℕ) (n : ℕ) : ℕ := sInf {x | x ∈ H ∧ n < x}

private lemma nextIn_spec {H : Set ℕ} (hH : H.Infinite) (n : ℕ) :
    nextIn H n ∈ H ∧ n < nextIn H n := by
  obtain ⟨b, hb, hnb⟩ := hH.exists_gt n
  exact Nat.sInf_mem (s := {x | x ∈ H ∧ n < x}) ⟨b, hb, hnb⟩

/-- If an infinite `H` is almost homogeneous for `colourB g` with `g` monotone, then the function
`n ↦ next (next n)` (taking two steps in `H` above `n`) eventually dominates `g`. -/
private lemma eventuallyLT_of_almostHom {g : ℕ → ℕ} (hg : Monotone g) {H : Set ℕ} (hH : H.Infinite)
    (hA : IsAlmostHomogeneous (colourB g) 2 H) :
    EventuallyLT g (fun n => nextIn H (nextIn H n)) := by
  obtain ⟨-, K, hK, c, hc⟩ := hA
  obtain ⟨N0, hN0⟩ := hK.bddAbove
  have hcol : ∀ k m, k ∈ H → m ∈ H → N0 < k → k < m → colourB g {k, m} = c := by
    intro k m hk hm hNk hkm
    refine hc _ ⟨?_, Finset.card_pair (ne_of_lt hkm)⟩
    intro n hn
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
      Set.mem_singleton_iff] at hn
    rcases hn with rfl | rfl
    · exact ⟨hk, fun hkK => by have := hN0 hkK; omega⟩
    · exact ⟨hm, fun hmK => by have := hN0 hmK; omega⟩
  have hc0 : c = 0 := by
    obtain ⟨k0, hk0, hNk0⟩ := hH.exists_gt N0
    obtain ⟨m0, hm0, hlt⟩ := hH.exists_gt (max k0 (g k0))
    have hk0m0 : k0 < m0 := lt_of_le_of_lt (le_max_left _ _) hlt
    have hgm0 : g k0 < m0 := lt_of_le_of_lt (le_max_right _ _) hlt
    have h1 := hcol k0 m0 hk0 hm0 hNk0 hk0m0
    have h2 : colourB g {k0, m0} = 0 := (colourB_pair g hk0m0).2 hgm0
    exact h1.symm.trans h2
  refine ⟨N0, fun n hn => ?_⟩
  obtain ⟨hk1H, hnk1⟩ := nextIn_spec hH n
  obtain ⟨hk2H, hk1k2⟩ := nextIn_spec hH (nextIn H n)
  have hcol' := hcol (nextIn H n) (nextIn H (nextIn H n)) hk1H hk2H (by omega) hk1k2
  rw [hc0] at hcol'
  have hgk := (colourB_pair g hk1k2).1 hcol'
  exact lt_of_le_of_lt (hg hnk1.le) hgk

/-! ### Helpers for the lower bound -/

private lemma aleph0_lt_splittingNumber : Cardinal.aleph0 < splittingNumber :=
  lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one aleph_one_le_splittingNumber

/-- If fewer than `𝔰` sets are given, some infinite set is split by none of them. -/
private lemma exists_not_splitting {T : Set (Set ℕ)} (hT : #T < splittingNumber) :
    ∃ y : Set ℕ, y.Infinite ∧ ∀ x ∈ T, ¬ Splits x y := by
  by_contra hcon
  push Not at hcon
  have hsplit : IsSplittingFamily (T ∩ infSubsets (Set.univ : Set ℕ)) := by
    refine ⟨Set.inter_subset_right, fun y hy => ?_⟩
    obtain ⟨x, hxT, hs⟩ := hcon y ((mem_infSubsets_nat _ _).1 hy).2
    refine ⟨x, ⟨hxT, ?_⟩, hs⟩
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hs.1.mono Set.inter_subset_right⟩
  have h1 := splittingNumber_le_of_witness hsplit
  have h2 : #(↥(T ∩ infSubsets (Set.univ : Set ℕ))) ≤ #(↥T) :=
    Cardinal.mk_le_mk_of_subset Set.inter_subset_left
  exact lt_irrefl _ ((h1.trans h2).trans_lt hT)

/-- Fewer than `𝔰` functions `ω → 2` are all eventually constant on some infinite set. -/
private lemma exists_eventually_const (F : Set (ℕ → Fin 2)) (hF : #F < splittingNumber) :
    ∃ y : Set ℕ, y.Infinite ∧ ∀ f ∈ F, ∃ N : ℕ, ∃ c : Fin 2, ∀ m ∈ y, N ≤ m → f m = c := by
  obtain ⟨y, hy, hno⟩ := exists_not_splitting
    (T := (fun f : ℕ → Fin 2 => {m | f m = 1}) '' F)
    (lt_of_le_of_lt Cardinal.mk_image_le hF)
  refine ⟨y, hy, fun f hf => ?_⟩
  have hx : ¬ Splits {m | f m = 1} y := hno _ ⟨f, hf, rfl⟩
  unfold Splits at hx
  have key : ∀ a : Fin 2, a ≠ 1 → a = 0 := by decide
  by_cases hfin : (y ∩ {m | f m = 1}).Finite
  · obtain ⟨N, hN⟩ := hfin.bddAbove
    exact ⟨N + 1, 0, fun m hm hNm => key _ (fun h1 => by
      have := hN ⟨hm, h1⟩
      omega)⟩
  · have hinf : (y ∩ {m | f m = 1}).Infinite := hfin
    have hfin' : (y \ {m | f m = 1}).Finite := by
      by_contra hc
      exact hx ⟨hinf, hc⟩
    obtain ⟨N, hN⟩ := hfin'.bddAbove
    refine ⟨N + 1, 1, fun m hm hNm => ?_⟩
    by_contra hne
    have := hN ⟨hm, hne⟩
    omega

/-- Fewer than `𝔰` functions `ω → 2` are all eventually constant on an infinite subset of a given
infinite set `A`. The subset is obtained by transporting along the increasing enumeration of `A`. -/
private lemma exists_eventually_const_sub (A : Set ℕ) (hA : A.Infinite) (F : Set (ℕ → Fin 2))
    (hF : #F < splittingNumber) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ f ∈ F, ∃ N : ℕ, ∃ c : Fin 2, ∀ m ∈ B, N ≤ m → f m = c := by
  have hmono : StrictMono (Nat.nth (fun x => x ∈ A)) := Nat.nth_strictMono hA
  have hmem : ∀ k, Nat.nth (fun x => x ∈ A) k ∈ A := fun k => Nat.nth_mem_of_infinite hA k
  have hF' : #((fun f : ℕ → Fin 2 => f ∘ Nat.nth (fun x => x ∈ A)) '' F) < splittingNumber :=
    lt_of_le_of_lt Cardinal.mk_image_le hF
  obtain ⟨y, hy, hconst⟩ := exists_eventually_const _ hF'
  refine ⟨Nat.nth (fun x => x ∈ A) '' y, ?_, Set.Infinite.image hmono.injective.injOn hy, ?_⟩
  · rintro _ ⟨k, -, rfl⟩
    exact hmem k
  · intro f hf
    obtain ⟨N, c, hNc⟩ := hconst (f ∘ Nat.nth (fun x => x ∈ A)) ⟨f, hf, rfl⟩
    refine ⟨Nat.nth (fun x => x ∈ A) N, c, ?_⟩
    rintro _ ⟨k, hk, rfl⟩ hNk
    exact hNc k hk (hmono.le_iff_le.1 hNk)

/-- Lower bound: fewer than `min {𝔰, 𝔟}` colourings are all almost homogeneous for some infinite set. -/
private lemma exists_almostHomogeneous_of_lt {P : Set (Finset ℕ → Fin 2)}
    (hP : #P < min splittingNumber boundingNumber) :
    ∃ H ∈ infSubsets (Set.univ : Set ℕ), ∀ π ∈ P, IsAlmostHomogeneous π 2 H := by
  have hPs : #P < splittingNumber := lt_of_lt_of_le hP (min_le_left _ _)
  have hPb : #P < boundingNumber := lt_of_lt_of_le hP (min_le_right _ _)
  -- Stage 1: for each colouring and each `n`, the function `m ↦ π {n, m}` is eventually constant on `B1`.
  have hF1 : #(Set.range (fun q : ↥P × ℕ => (fun m : ℕ => q.1.1 {q.2, m} : ℕ → Fin 2)))
      < splittingNumber := by
    have hprod : #(↥P × ℕ) = #P * Cardinal.aleph0 := by
      simp [Cardinal.mk_prod]
    calc #(Set.range (fun q : ↥P × ℕ => (fun m : ℕ => q.1.1 {q.2, m} : ℕ → Fin 2)))
        ≤ #(↥P × ℕ) := Cardinal.mk_range_le
      _ = #P * Cardinal.aleph0 := hprod
      _ < splittingNumber :=
        Cardinal.mul_lt_of_lt aleph0_lt_splittingNumber.le hPs aleph0_lt_splittingNumber
  obtain ⟨B1, hB1sub, hB1inf, hB1c⟩ :=
    exists_eventually_const_sub Set.univ Set.infinite_univ _ hF1
  have step1 : ∀ (π : ↥P) (n : ℕ), ∃ N : ℕ, ∃ c : Fin 2, ∀ m ∈ B1, N ≤ m → π.1 {n, m} = c :=
    fun π n => hB1c (fun m => π.1 {n, m}) ⟨(π, n), rfl⟩
  choose g j hgj using step1
  -- Stage 2: the constants `j π n`, as functions of `n`, are eventually constant on `B2 ⊆ B1`.
  have hF2 : #(Set.range j) < splittingNumber := lt_of_le_of_lt Cardinal.mk_range_le hPs
  obtain ⟨B2, hB2sub, hB2inf, hB2c⟩ := exists_eventually_const_sub B1 hB1inf _ hF2
  have step2 : ∀ π : ↥P, ∃ M : ℕ, ∃ c : Fin 2, ∀ n ∈ B2, M ≤ n → j π n = c :=
    fun π => hB2c (j π) ⟨π, rfl⟩
  choose M i hMi using step2
  -- Stage 3: a single increasing majorant `h` of all the thresholds `g π`.
  have hdom : ∃ h0 : ℕ → ℕ, ∀ π : ↥P, EventuallyLT (g π) h0 := by
    by_contra hcon
    push Not at hcon
    have hunb : IsUnboundedFamily (Set.range g) := fun f => by
      obtain ⟨π, hπ⟩ := hcon f
      exact ⟨g π, ⟨π, rfl⟩, hπ⟩
    exact lt_irrefl _ ((boundingNumber_le_of_witness hunb).trans_lt
      (lt_of_le_of_lt Cardinal.mk_range_le hPb))
  obtain ⟨h0, hh0⟩ := hdom
  have hhmono : Monotone (sumUp h0) := (sumUp_strictMono h0).monotone
  have hhn : ∀ n, n ≤ sumUp h0 n := fun n => (sumUp_strictMono h0).id_le n
  have hgh : ∀ π : ↥P, ∃ N : ℕ, ∀ n, N ≤ n → g π n < sumUp h0 n := by
    intro π
    obtain ⟨N, hN⟩ := hh0 π
    exact ⟨N, fun n hn => lt_of_lt_of_le (hN n hn) (le_sumUp h0 n)⟩
  choose c hc using hgh
  generalize sumUp h0 = h at hhmono hhn hc
  -- Stage 4: a sparse subsequence of `B2` in which each step jumps past `h` of the previous point.
  have hnext : ∀ a : ℕ, ∃ b ∈ B2, h a < b := fun a => hB2inf.exists_gt (h a)
  choose nx hnxB hnx using hnext
  obtain ⟨x0, hx0⟩ := hB2inf.nonempty
  obtain ⟨x, hx0', hxs⟩ : ∃ x : ℕ → ℕ, x 0 = x0 ∧ ∀ k, x (k + 1) = nx (x k) :=
    ⟨fun k => Nat.rec (motive := fun _ => ℕ) x0 (fun _ a => nx a) k, rfl, fun k => rfl⟩
  have hxB : ∀ k, x k ∈ B2 := by
    intro k
    induction k with
    | zero => rw [hx0']; exact hx0
    | succ k _ => rw [hxs]; exact hnxB _
  have hxmono : StrictMono x :=
    strictMono_nat_of_lt_succ (fun k => by
      rw [hxs]
      exact lt_of_le_of_lt (hhn _) (hnx _))
  have hHinf : (Set.range x).Infinite := Set.infinite_range_of_injective hxmono.injective
  refine ⟨Set.range x, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hHinf⟩, fun π hπ => ?_⟩
  obtain ⟨p, rfl⟩ : ∃ p : ↥P, p.1 = π := ⟨⟨π, hπ⟩, rfl⟩
  have key : ∀ n m, n ∈ Set.range x → m ∈ Set.range x → c p ≤ n → M p ≤ n → n < m →
      p.1 {n, m} = i p := by
    rintro n m ⟨k, rfl⟩ ⟨l, rfl⟩ hcn hMn hnm
    have hkl : k < l := hxmono.lt_iff_lt.1 hnm
    have h1 : x (k + 1) ≤ x l := hxmono.monotone (Nat.succ_le_of_lt hkl)
    have h2 : h (x k) < x (k + 1) := by
      rw [hxs]
      exact hnx _
    have h3 : g p (x k) < h (x k) := hc p (x k) hcn
    have hlt : g p (x k) < x l := lt_of_lt_of_le (lt_trans h3 h2) h1
    rw [hgj p (x k) (x l) (hB2sub (hxB l)) hlt.le, hMi p (x k) (hxB k) hMn]
  refine ⟨hHinf, Set.Iio (max (c p) (M p)), Set.finite_Iio _, i p, fun s hs => ?_⟩
  obtain ⟨hsub, hcard⟩ := hs
  obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.1 hcard
  have ha := hsub (show a ∈ ((({a, b} : Finset ℕ)) : Set ℕ) by simp)
  have hb := hsub (show b ∈ ((({a, b} : Finset ℕ)) : Set ℕ) by simp)
  have ha' : max (c p) (M p) ≤ a := not_lt.1 (fun h' => ha.2 h')
  have hb' : max (c p) (M p) ≤ b := not_lt.1 (fun h' => hb.2 h')
  rcases lt_or_gt_of_ne hab with hlt | hlt
  · exact key a b ha.1 hb.1 ((le_max_left _ _).trans ha') ((le_max_right _ _).trans ha') hlt
  · rw [Finset.pair_comm]
    exact key b a hb.1 ha.1 ((le_max_left _ _).trans hb') ((le_max_right _ _).trans hb') hlt

/-! ### The theorem -/

/-- The partition number is at most the splitting number: colourings "inside `x`" for the members `x` of a
splitting family. -/
private lemma partitionNumber_le_splittingNumber : partitionNumber ≤ splittingNumber := by
  obtain ⟨S, hS, hSc⟩ := splittingNumber_exists_witness
  have hP : ∀ H ∈ infSubsets (Set.univ : Set ℕ), ∃ π ∈ colourIn '' S,
      ¬ IsAlmostHomogeneous π 2 H := by
    intro H hH
    obtain ⟨x, hxS, hs⟩ := hS.2 H hH
    refine ⟨colourIn x, ⟨x, hxS, rfl⟩, ?_⟩
    rintro ⟨-, K, hK, c, hc⟩
    obtain ⟨a, ha, b, hb, hab⟩ := (hs.1.sdiff hK).nontrivial
    obtain ⟨d, hd⟩ := (hs.2.sdiff hK).nonempty
    have had : a ≠ d := by
      rintro rfl
      exact hd.1.2 ha.1.2
    have hpair : ∀ p q : ℕ, p ∈ H \ K → q ∈ H \ K → p ≠ q → ({p, q} : Finset ℕ) ∈ finSubsets (H \ K) 2 := by
      intro p q hp hq hpq
      refine ⟨?_, Finset.card_pair hpq⟩
      intro n hn
      simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
        Set.mem_singleton_iff] at hn
      rcases hn with rfl | rfl
      · exact hp
      · exact hq
    have hsub : ((({a, b} : Finset ℕ)) : Set ℕ) ⊆ x := by
      intro n hn
      simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
        Set.mem_singleton_iff] at hn
      rcases hn with rfl | rfl
      · exact ha.1.2
      · exact hb.1.2
    have hnsub : ¬ ((({a, d} : Finset ℕ)) : Set ℕ) ⊆ x := fun h' => hd.1.2 (h' (by simp))
    have h0 : colourIn x {a, b} = 0 := by
      unfold colourIn
      split_ifs
      rfl
    have h1 : colourIn x {a, d} = 1 := by
      unfold colourIn
      split_ifs
      rfl
    have e0 := hc _ (hpair a b ⟨ha.1.1, ha.2⟩ ⟨hb.1.1, hb.2⟩ hab)
    have e1 := hc _ (hpair a d ⟨ha.1.1, ha.2⟩ ⟨hd.1.1, hd.2⟩ had)
    have : (0 : Fin 2) = 1 := (h0.symm.trans e0).trans (e1.symm.trans h1)
    exact absurd this (by decide)
  have := partitionNumber_le_of_witness hP
  exact this.trans (Cardinal.mk_image_le.trans hSc.le)

/-- The partition number is at most the bounding number: colourings `colourB` of increasing majorants of
an unbounded family. -/
private lemma partitionNumber_le_boundingNumber : partitionNumber ≤ boundingNumber := by
  obtain ⟨B, hB, hBc⟩ := boundingNumber_exists_witness
  have hP : ∀ H ∈ infSubsets (Set.univ : Set ℕ), ∃ π ∈ (fun g => colourB (sumUp g)) '' B,
      ¬ IsAlmostHomogeneous π 2 H := by
    intro H hH
    have hHinf : H.Infinite := ((mem_infSubsets_nat _ _).1 hH).2
    by_contra hcon
    push Not at hcon
    obtain ⟨g, hgB, hng⟩ := hB (fun n => nextIn H (nextIn H n))
    have hdom := eventuallyLT_of_almostHom (sumUp_strictMono g).monotone hHinf
      (hcon (colourB (sumUp g)) ⟨g, hgB, rfl⟩)
    obtain ⟨N, hN⟩ := hdom
    exact hng ⟨N, fun k hk => lt_of_le_of_lt (le_sumUp g k) (hN k hk)⟩
  have := partitionNumber_le_of_witness hP
  exact this.trans (Cardinal.mk_image_le.trans hBc.le)

/-- Halbeisen 9.12. The partition number is the minimum of the splitting number and the bounding number. -/
theorem partitionNumber_eq_min_splittingNumber_boundingNumber :
    partitionNumber = min splittingNumber boundingNumber := by
  apply le_antisymm
  · exact le_min partitionNumber_le_splittingNumber partitionNumber_le_boundingNumber
  · obtain ⟨P, hP, -⟩ := partitionNumber_exists_witness
    unfold partitionNumber
    refine le_csInf ⟨#P, P, hP, rfl⟩ ?_
    rintro κ ⟨Q, hQ, rfl⟩
    by_contra hlt
    obtain ⟨H, hH, hall⟩ := exists_almostHomogeneous_of_lt (not_le.1 hlt)
    obtain ⟨π, hπ, hnot⟩ := hQ H hH
    exact hnot (hall π hπ)

end Halbeisen
