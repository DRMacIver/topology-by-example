/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.6: the bounding number is at most the almost disjoint number

The item states that the bounding number `𝔟` is at most the almost disjoint number `𝔞`. Both are glossary
definitions of type `Cardinal.{0}`: `boundingNumber` is the least cardinality of an unbounded family of
functions `ℕ → ℕ`, and `almostDisjointNumber` is the least cardinality of a mad family of infinite subsets of
the naturals. The statement is therefore about those two named objects and needs no extra hypothesis.

The proof has two parts. First, a mad family exists: an infinite almost disjoint family is extended, by Zorn's
lemma, to a maximal one, and the extension stays infinite. Second, from any mad family `A` we build an
unbounded family of functions `ℕ → ℕ` with at most `|A|` members. Fix a countable sub-family `(E n)` of `A`.
The naturals are cut into pairwise disjoint infinite columns, each almost contained in one `E n`, and the
members of `A` outside the countable sub-family meet every column finitely. Each such member `x` is encoded by
the function recording, for every column, the largest position where `x` occurs. If a function dominates all
these encodings, a set picking one point from each column is almost disjoint from all of `A` and is infinite,
which contradicts maximality.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### An infinite mad family exists -/

/-- The naturals whose first Cantor coordinate is `k`. -/
private def fiberSet (k : ℕ) : Set ℕ := {m | (Nat.unpair m).1 = k}

private theorem fiberSet_infinite (k : ℕ) : (fiberSet k).Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => Nat.pair k n) ?_ ?_
  · intro a b hab
    exact (Nat.pair_eq_pair.mp hab).2
  · intro n
    simp [fiberSet, Nat.unpair_pair]

private theorem fiberSet_injective : Function.Injective fiberSet := by
  intro k j h
  have hm : Nat.pair k 0 ∈ fiberSet k := by
    simp [fiberSet, Nat.unpair_pair]
  rw [h] at hm
  simpa [fiberSet, Nat.unpair_pair] using hm

private theorem fiberSet_ad {k j : ℕ} (hkj : k ≠ j) : (fiberSet k ∩ fiberSet j).Finite := by
  have h : fiberSet k ∩ fiberSet j = ∅ := by
    ext m
    constructor
    · rintro ⟨h1, h2⟩
      have e1 : (Nat.unpair m).1 = k := h1
      have e2 : (Nat.unpair m).1 = j := h2
      exact absurd (e1.symm.trans e2) hkj
    · intro h
      simp at h
  rw [h]
  exact Set.finite_empty

/-- The almost disjoint families that contain the countable family `Set.range fiberSet`. -/
private def madCands : Set (Set (Set ℕ)) :=
  {A | IsAlmostDisjointFamily A ∧ Set.range fiberSet ⊆ A}

private theorem mem_madCands {A : Set (Set ℕ)} :
    A ∈ madCands ↔ IsAlmostDisjointFamily A ∧ Set.range fiberSet ⊆ A := Iff.rfl

private theorem exists_madFamily : ∃ A : Set (Set ℕ), IsMADFamily A := by
  have hB0sub : Set.range fiberSet ⊆ infSubsets (Set.univ : Set ℕ) := by
    rintro _ ⟨k, rfl⟩
    exact (mem_infSubsets_nat _ _).mpr ⟨Set.subset_univ _, fiberSet_infinite k⟩
  have hB0AD : IsAlmostDisjointFamily (Set.range fiberSet) := by
    refine And.intro hB0sub ?_
    rintro _ ⟨k, rfl⟩ _ ⟨j, rfl⟩ hne
    exact fiberSet_ad (fun h => hne (congrArg fiberSet h))
  have hB0inf : (Set.range fiberSet).Infinite := Set.infinite_range_of_injective fiberSet_injective
  have hZ : ∀ c ⊆ madCands, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ madCands, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hchain hne
    obtain ⟨s0, hs0⟩ := hne
    refine ⟨⋃₀ c, mem_madCands.mpr ⟨And.intro ?_ ?_, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    · rintro x ⟨s, hs, hxs⟩
      exact (mem_madCands.mp (hcS hs)).1.1 hxs
    · rintro x ⟨s, hs, hxs⟩ y ⟨t, ht, hyt⟩ hxy
      rcases hchain.total hs ht with h | h
      · exact (mem_madCands.mp (hcS ht)).1.2 x (h hxs) y hyt hxy
      · exact (mem_madCands.mp (hcS hs)).1.2 x hxs y (h hyt) hxy
    · exact (mem_madCands.mp (hcS hs0)).2.trans (Set.subset_sUnion_of_mem hs0)
  obtain ⟨m, hBm, hmax⟩ := zorn_subset_nonempty madCands hZ (Set.range fiberSet)
    (mem_madCands.mpr ⟨hB0AD, subset_rfl⟩)
  have hmC : IsAlmostDisjointFamily m ∧ Set.range fiberSet ⊆ m := mem_madCands.mp hmax.1
  refine ⟨m, And.intro (Set.Infinite.mono hBm hB0inf) (And.intro hmC.1 ?_)⟩
  intro A' hA' hmA'
  have hA'C : A' ∈ madCands := mem_madCands.mpr ⟨hA', hBm.trans hmA'⟩
  exact Set.Subset.antisymm (hmax.2 hA'C hmA') hmA'

/-! ### Columns, cumulative unions and the encoding functions -/

/-- The union of the first `n` columns of the construction. -/
private def cumCols (z : Set ℕ) (E : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => ∅
  | n + 1 => cumCols z E n ∪ ((E n ∪ (z ∪ {n})) \ cumCols z E n)

/-- Column `n`: the part of `E n` (with the finite set `z` and the point `n` added) not used by earlier columns. -/
private def column (z : Set ℕ) (E : ℕ → Set ℕ) (n : ℕ) : Set ℕ :=
  (E n ∪ (z ∪ {n})) \ cumCols z E n

private theorem cumCols_succ (z : Set ℕ) (E : ℕ → Set ℕ) (n : ℕ) :
    cumCols z E (n + 1) = cumCols z E n ∪ column z E n := rfl

private theorem cumCols_mono (z : Set ℕ) (E : ℕ → Set ℕ) : Monotone (cumCols z E) := by
  refine monotone_nat_of_le_succ fun n => ?_
  rw [cumCols_succ]
  exact Set.subset_union_left

private theorem mem_column (z : Set ℕ) (E : ℕ → Set ℕ) (n x : ℕ) :
    x ∈ column z E n ↔ (x ∈ E n ∨ x ∈ z ∨ x = n) ∧ x ∉ cumCols z E n := by
  unfold column
  simp only [Set.mem_sdiff, Set.mem_union, Set.mem_singleton_iff]

private theorem column_subset_succ (z : Set ℕ) (E : ℕ → Set ℕ) (n : ℕ) :
    column z E n ⊆ cumCols z E (n + 1) := by
  rw [cumCols_succ]
  exact Set.subset_union_right

/-- For `j ≥ n`, the set `E j` meets the cumulative union of the first `n` columns finitely. -/
private theorem cumCols_inter_finite (z : Set ℕ) (E : ℕ → Set ℕ) (hz : z.Finite)
    (hE : ∀ j k, j ≠ k → (E j ∩ E k).Finite) (n : ℕ) :
    ∀ j, n ≤ j → (E j ∩ cumCols z E n).Finite := by
  induction n with
  | zero =>
    intro j _
    simp [cumCols]
  | succ n ih =>
    intro j hj
    have hsub : E j ∩ cumCols z E (n + 1) ⊆
        (((E j ∩ cumCols z E n) ∪ (E j ∩ E n)) ∪ z) ∪ {n} := by
      rintro x ⟨hxj, hx⟩
      rw [cumCols_succ] at hx
      rcases hx with hx | hx
      · exact Or.inl (Or.inl (Or.inl ⟨hxj, hx⟩))
      · obtain ⟨h1, -⟩ := (mem_column z E n x).mp hx
        rcases h1 with h | h | h
        · exact Or.inl (Or.inl (Or.inr ⟨hxj, h⟩))
        · exact Or.inl (Or.inr h)
        · exact Or.inr (Set.mem_singleton_iff.mpr h)
    refine Set.Finite.subset ?_ hsub
    exact (((ih j (by omega)).union (hE j n (by omega))).union hz).union (Set.finite_singleton n)

/-- The encoding function of a set `x`: in column `n`, the largest position of a point of `x`. -/
private noncomputable def gfun (z : Set ℕ) (E : ℕ → Set ℕ) (x : Set ℕ) (n : ℕ) : ℕ :=
  sSup {k | Nat.nth (fun m => m ∈ column z E n) k ∈ x}

/-- The set of picks `nth` of column `n` lying in `x`, as positions, is finite when `x` meets the column finitely. -/
private theorem pick_preimage_finite (z : Set ℕ) (E : ℕ → Set ℕ) (hinf : ∀ n, (column z E n).Infinite)
    (x : Set ℕ) (n : ℕ) (hfin : (x ∩ column z E n).Finite) :
    {k | Nat.nth (fun m => m ∈ column z E n) k ∈ x}.Finite := by
  refine (Set.Finite.preimage
    (Nat.nth_injective (p := fun m => m ∈ column z E n) (hinf n)).injOn hfin).subset ?_
  intro k hk
  exact ⟨hk, Nat.nth_mem_of_infinite (p := fun m => m ∈ column z E n) (hinf n) k⟩

private theorem le_gfun (z : Set ℕ) (E : ℕ → Set ℕ) (hinf : ∀ n, (column z E n).Infinite)
    (x : Set ℕ) (n k : ℕ) (hfin : (x ∩ column z E n).Finite)
    (hk : Nat.nth (fun m => m ∈ column z E n) k ∈ x) : k ≤ gfun z E x n :=
  le_csSup (pick_preimage_finite z E hinf x n hfin).bddAbove
    (show k ∈ {k | Nat.nth (fun m => m ∈ column z E n) k ∈ x} from hk)

/-- The set of one picked point from each column, at the height prescribed by `f`. -/
private noncomputable def yset (z : Set ℕ) (E : ℕ → Set ℕ) (f : ℕ → ℕ) : Set ℕ :=
  Set.range fun n => Nat.nth (fun m => m ∈ column z E n) (f n)

/-! ### The unbounded family -/

private theorem exists_unbounded_of_mad (A : Set (Set ℕ)) (hA : IsMADFamily A) :
    ∃ B : Set (ℕ → ℕ), IsUnboundedFamily B ∧ #B ≤ #A := by
  obtain ⟨hAinf, hAAD, hmax⟩ := hA
  have hADA : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → (x ∩ y).Finite := fun x hx y hy hxy =>
    hAAD.2 x hx y hy hxy
  have hAsub : ∀ x ∈ A, x.Infinite := fun x hx =>
    ((mem_infSubsets_nat _ _).mp (hAAD.1 hx)).2
  obtain ⟨E, hEmem, hEinj⟩ : ∃ E : ℕ → Set ℕ, (∀ n, E n ∈ A) ∧ ∀ n k, E n = E k → n = k := by
    let e := Set.Infinite.natEmbedding A hAinf
    exact ⟨fun n => (e n).1, fun n => (e n).2, fun n k h => e.injective (Subtype.ext h)⟩
  have hE_AD : ∀ j k, j ≠ k → (E j ∩ E k).Finite := fun j k hjk =>
    hADA _ (hEmem j) _ (hEmem k) (fun h => hjk (hEinj j k h))
  obtain ⟨z, hzdef⟩ : ∃ z : Set ℕ, z = (⋃₀ A)ᶜ := ⟨_, rfl⟩
  have hzdisj : ∀ x ∈ A, z ∩ x = ∅ := by
    intro x hx
    ext m
    constructor
    · rintro ⟨hm1, hm2⟩
      rw [hzdef] at hm1
      exact (hm1 ⟨x, hx, hm2⟩).elim
    · intro h
      simp at h
  have hzfin : z.Finite := by
    by_contra hzinf
    have hzsub : z ∈ infSubsets (Set.univ : Set ℕ) :=
      (mem_infSubsets_nat _ _).mpr ⟨Set.subset_univ _, hzinf⟩
    have hAD' : IsAlmostDisjointFamily (insert z A) := by
      refine And.intro ?_ ?_
      · exact Set.insert_subset_iff.mpr ⟨hzsub, hAAD.1⟩
      · intro x hx y hy hxy
        unfold AlmostDisjoint
        rcases hx with rfl | hx <;> rcases hy with rfl | hy
        · exact absurd rfl hxy
        · rw [hzdisj y hy]
          exact Set.finite_empty
        · rw [Set.inter_comm, hzdisj x hx]
          exact Set.finite_empty
        · exact hADA x hx y hy hxy
    have hsup := hmax (insert z A) hAD' (Set.subset_insert z A)
    have hzA : z ∈ A := by
      have hmem : z ∈ insert z A := Set.mem_insert z A
      rwa [hsup] at hmem
    have hzz := hzdisj z hzA
    rw [Set.inter_self] at hzz
    exact hzinf (by rw [hzz]; exact Set.finite_empty)
  have hcol_inf : ∀ n, (column z E n).Infinite := by
    intro n hfin
    have hEfin : (E n).Finite := by
      refine Set.Finite.subset (hfin.union (cumCols_inter_finite z E hzfin hE_AD n n le_rfl)) ?_
      intro x hx
      by_cases hxc : x ∈ cumCols z E n
      · exact Or.inr ⟨hx, hxc⟩
      · exact Or.inl ((mem_column z E n x).mpr ⟨Or.inl hx, hxc⟩)
    exact hAsub (E n) (hEmem n) hEfin
  have hcol_sep : ∀ n k, n < k → ∀ x ∈ column z E n, x ∉ column z E k := by
    intro n k hnk x hx hxk
    have h1 : x ∈ cumCols z E k :=
      cumCols_mono z E (Nat.succ_le_of_lt hnk) (column_subset_succ z E n hx)
    exact ((mem_column z E k x).mp hxk).2 h1
  have hcol_ne : ∀ n k, n ≠ k → ∀ x, x ∈ column z E n → x ∈ column z E k → False := by
    intro n k hnk x hxn hxk
    rcases Nat.lt_or_gt_of_ne hnk with h | h
    · exact hcol_sep n k h x hxn hxk
    · exact hcol_sep k n h x hxk hxn
  have hEcum : ∀ k, E k ⊆ cumCols z E (k + 1) := by
    intro k x hx
    by_cases hxc : x ∈ cumCols z E k
    · exact cumCols_mono z E (Nat.le_succ k) hxc
    · rw [cumCols_succ]
      exact Or.inr ((mem_column z E k x).mpr ⟨Or.inl hx, hxc⟩)
  have hxcol : ∀ x ∈ A, (∀ k, x ≠ E k) → ∀ n, (x ∩ column z E n).Finite := by
    intro x hx hxne n
    refine Set.Finite.subset
      (((hADA x hx (E n) (hEmem n) (hxne n)).union hzfin).union (Set.finite_singleton n)) ?_
    rintro m ⟨hmx, hmc⟩
    obtain ⟨h1, -⟩ := (mem_column z E n m).mp hmc
    rcases h1 with h | h | h
    · exact Or.inl (Or.inl ⟨hmx, h⟩)
    · exact Or.inl (Or.inr h)
    · exact Or.inr (Set.mem_singleton_iff.mpr h)
  refine ⟨gfun z E '' {x | x ∈ A ∧ ∀ k, x ≠ E k}, ?_, ?_⟩
  · intro f
    by_contra hcon
    have hdom : ∀ x ∈ A, (∀ k, x ≠ E k) → EventuallyLT (gfun z E x) f := fun x hx hxne =>
      not_not.mp (fun h => hcon ⟨gfun z E x, ⟨x, ⟨hx, hxne⟩, rfl⟩, h⟩)
    have hg : Function.Injective (fun n => Nat.nth (fun m => m ∈ column z E n) (f n)) := by
      intro a b hab
      by_contra hne
      have hab' : Nat.nth (fun m => m ∈ column z E a) (f a)
          = Nat.nth (fun m => m ∈ column z E b) (f b) := hab
      exact hcol_ne a b hne _
        (Nat.nth_mem_of_infinite (p := fun m => m ∈ column z E a) (hcol_inf a) (f a))
        (by
          rw [hab']
          exact Nat.nth_mem_of_infinite (p := fun m => m ∈ column z E b) (hcol_inf b) (f b))
    have hY_inf : (yset z E f).Infinite := Set.infinite_range_of_injective hg
    have hfin_Y : ∀ x ∈ A, (yset z E f ∩ x).Finite := by
      intro x hx
      by_cases hxE : ∃ k, x = E k
      · obtain ⟨k, rfl⟩ := hxE
        refine Set.Finite.subset
          ((Set.finite_Iic k).image (fun n => Nat.nth (fun m => m ∈ column z E n) (f n))) ?_
        rintro m ⟨⟨n, rfl⟩, hm⟩
        refine ⟨n, ?_, rfl⟩
        rw [Set.mem_Iic]
        by_contra hlt
        exact ((mem_column z E n _).mp
          (Nat.nth_mem_of_infinite (p := fun m => m ∈ column z E n) (hcol_inf n) (f n))).2
          (cumCols_mono z E (Nat.succ_le_of_lt (not_le.mp hlt)) (hEcum k hm))
      · have hxE' : ∀ k, x ≠ E k := fun k h => hxE ⟨k, h⟩
        obtain ⟨N, hN⟩ := hdom x hx hxE'
        refine Set.Finite.subset
          ((Set.finite_Iio N).image (fun n => Nat.nth (fun m => m ∈ column z E n) (f n))) ?_
        rintro m ⟨⟨n, rfl⟩, hm⟩
        refine ⟨n, ?_, rfl⟩
        rw [Set.mem_Iio]
        by_contra hge
        have hmx : Nat.nth (fun m => m ∈ column z E n) (f n) ∈ x := hm
        have h1 : f n ≤ gfun z E x n := le_gfun z E hcol_inf x n (f n) (hxcol x hx hxE' n) hmx
        have h2 := hN n (not_lt.mp hge)
        omega
    have hYAD : IsAlmostDisjointFamily (insert (yset z E f) A) := by
      refine And.intro ?_ ?_
      · exact Set.insert_subset_iff.mpr
          ⟨(mem_infSubsets_nat _ _).mpr ⟨Set.subset_univ _, hY_inf⟩, hAAD.1⟩
      · intro x hx y hy hxy
        unfold AlmostDisjoint
        rcases hx with rfl | hx <;> rcases hy with rfl | hy
        · exact absurd rfl hxy
        · exact hfin_Y y hy
        · rw [Set.inter_comm]
          exact hfin_Y x hx
        · exact hADA x hx y hy hxy
    have hsup := hmax (insert (yset z E f) A) hYAD (Set.subset_insert _ A)
    have hyA : yset z E f ∈ A := by
      have hmem : yset z E f ∈ insert (yset z E f) A := Set.mem_insert _ _
      rwa [hsup] at hmem
    have hyy := hfin_Y _ hyA
    rw [Set.inter_self] at hyy
    exact hY_inf hyy
  · exact (Cardinal.mk_image_le (f := gfun z E) (s := {x | x ∈ A ∧ ∀ k, x ≠ E k})).trans
      (Cardinal.mk_le_mk_of_subset fun x hx => hx.1)

/-- Halbeisen 9.6. The bounding number `𝔟` is at most the almost disjoint number `𝔞`. -/
theorem boundingNumber_le_almostDisjointNumber : boundingNumber ≤ almostDisjointNumber := by
  obtain ⟨A₀, hA₀⟩ := exists_madFamily
  unfold almostDisjointNumber
  refine le_csInf ⟨#A₀, A₀, hA₀, rfl⟩ ?_
  rintro κ ⟨A, hA, rfl⟩
  obtain ⟨B, hB, hcard⟩ := exists_unbounded_of_mad A hA
  exact (boundingNumber_le_of_witness hB).trans hcard

end Halbeisen
