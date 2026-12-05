/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.4: the positive sets of a mad filter form a happy family

Item 11.4 says that for a mad family `A` of infinite subsets of `ω`, the family `F⁺_A` of positive sets of the mad
filter `F_A` is a happy family. The Lean statement uses the glossary predicate `IsHappyFamily` applied to
`positiveSets (madFilter A)`. The mad hypothesis is `IsMADFamily A` from Chapter 9, which includes the requirement
that the members of `A` are infinite, so the book's standing condition `A ⊆ [ω]^ω` is part of it.

The proof follows the book's construction, with two simplifications. A set `x` is positive exactly when it meets
infinitely many complements of finite unions of members of `A` in infinite sets, so it suffices to build a
diagonalising sequence that meets infinitely many distinct members of `A` in infinite sets. Given a diagonalising
sequence for the decreasing family of finite intersections `g p`, one builds, in countably many stages, distinct
members `y^i` of `A` and sequences `x^i` that diagonalise the `g` restricted to the complements of the earlier
`y`'s and meet `y^i` infinitely; the final set takes its `k`-th element from `x^i ∩ y^i` above the previous element,
where `i` is the first coordinate of `k` under the Cantor pairing. Every step is checked in Lean, and the book's
Fact 11.2 is not used: the diagonalising sequences are built directly by taking, at each stage, the next element
of an infinite set above the previous one.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

open scoped Classical

/-! ### Helper lemmas about the positive sets of the mad filter -/

/-- A set is positive for `F_A` exactly when its intersection with the complement of each finite union of
members of `A` is infinite. -/
private lemma mem_positive_madFilter_iff (A : Set (Set ℕ)) (x : Set ℕ) :
    x ∈ positiveSets (madFilter A) ↔
      ∀ s : Finset (Set ℕ), (↑s : Set (Set ℕ)) ⊆ A → (x ∩ (⋃₀ (↑s : Set (Set ℕ)))ᶜ).Infinite := by
  have hdiff : ∀ U : Set ℕ, Uᶜ \ xᶜ = x ∩ Uᶜ := fun U => by rw [Set.sdiff_compl, Set.inter_comm]
  constructor
  · intro h s hs hfin
    apply h
    rw [mem_madFilter_iff]
    exact ⟨s, hs, by rw [hdiff]; exact hfin⟩
  · intro h hm
    rw [mem_madFilter_iff] at hm
    obtain ⟨s, hs, hfin⟩ := hm
    rw [hdiff] at hfin
    exact h s hs hfin

/-- A positive set is infinite (take `s = ∅`). -/
private lemma infinite_of_mem_positive {A : Set (Set ℕ)} {x : Set ℕ}
    (hx : x ∈ positiveSets (madFilter A)) : x.Infinite := by
  have h := (mem_positive_madFilter_iff A x).1 hx ∅ (by simp)
  simpa using h

/-- Removing the finitely many members of `A` in a finite family keeps a positive set positive. -/
private lemma diff_sUnion_mem_positive {A : Set (Set ℕ)} {x : Set ℕ}
    (hx : x ∈ positiveSets (madFilter A)) (S : Finset (Set ℕ)) (hS : (↑S : Set (Set ℕ)) ⊆ A) :
    x \ ⋃₀ (↑S : Set (Set ℕ)) ∈ positiveSets (madFilter A) := by
  rw [mem_positive_madFilter_iff] at hx ⊢
  intro t ht
  have hu : (↑(S ∪ t) : Set (Set ℕ)) ⊆ A := by
    rw [Finset.coe_union]
    exact Set.union_subset hS ht
  refine Set.Infinite.mono ?_ (hx (S ∪ t) hu)
  intro z hz
  rw [Finset.coe_union, Set.sUnion_union] at hz
  exact ⟨⟨hz.1, fun h => hz.2 (Or.inl h)⟩, fun h => hz.2 (Or.inr h)⟩

/-- If `Y` is almost disjoint from each member of a finite family, then `Y` meets its union in a finite set. -/
private lemma finite_inter_sUnion (Y : Set ℕ) :
    ∀ s : Finset (Set ℕ), (∀ t ∈ s, (Y ∩ t).Finite) → (Y ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite := by
  intro s
  induction s using Finset.induction_on with
  | empty => intro _; simp
  | @insert a s ha ih =>
    intro h
    rw [Finset.coe_insert, Set.sUnion_insert, Set.inter_union_distrib_left]
    exact (h a (Finset.mem_insert_self a s)).union (ih fun t ht => h t (Finset.mem_insert_of_mem ht))

/-- A mad family meets every infinite set in an infinite set for some member. -/
private lemma exists_inter_infinite_of_mad {A : Set (Set ℕ)} (hA : IsMADFamily A) {X : Set ℕ}
    (hX : X.Infinite) : ∃ y ∈ A, (X ∩ y).Infinite := by
  by_contra hcon
  have hfin : ∀ y ∈ A, (X ∩ y).Finite := fun y hy => by
    by_contra h
    exact hcon ⟨y, hy, h⟩
  have hXA : X ∉ A := fun hm => hX (by simpa [Set.inter_self] using hfin X hm)
  have hAD : IsAlmostDisjointFamily (insert X A) := by
    refine ⟨?_, ?_⟩
    · intro z hz
      rcases hz with rfl | hz
      · exact ⟨Set.subset_univ _, hX, Set.to_countable _⟩
      · exact hA.2.1.1 hz
    · intro x hx y hy hne
      rcases hx with rfl | hx <;> rcases hy with rfl | hy
      · exact absurd rfl hne
      · exact hfin y hy
      · show (x ∩ y).Finite
        rw [Set.inter_comm]
        exact hfin x hx
      · exact hA.2.1.2 x hx y hy hne
  have hmax := hA.2.2 (insert X A) hAD (Set.subset_insert X A)
  exact hXA (hmax ▸ Set.mem_insert X A)

/-- The complement of a finite union of members of a mad family is infinite. -/
private lemma compl_sUnion_infinite {A : Set (Set ℕ)} (hA : IsMADFamily A) (s : Finset (Set ℕ))
    (hs : (↑s : Set (Set ℕ)) ⊆ A) : (⋃₀ (↑s : Set (Set ℕ)))ᶜ.Infinite := by
  obtain ⟨b, hb, hbs⟩ := hA.1.exists_notMem_finset s
  have hbinf : b.Infinite := (hA.2.1.1 hb).2.1
  have hfin : (b ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite :=
    finite_inter_sUnion b s fun t ht => hA.2.1.2 b hb t (hs ht) (fun h => hbs (h ▸ ht))
  refine Set.Infinite.mono ?_ (hbinf.sdiff hfin)
  rintro z ⟨hzb, hzn⟩ hz
  exact hzn ⟨hzb, hz⟩

/-! ### Threads through decreasing families of infinite sets -/

/-- `n` is a thread through `h`: it starts in `h 0` and each term is a member of `h` at the previous term,
strictly larger than it. -/
private def IsThreadOf (h : ℕ → Set ℕ) (n : ℕ → ℕ) : Prop :=
  n 0 ∈ h 0 ∧ ∀ j, n j < n (j + 1) ∧ n (j + 1) ∈ h (n j)

/-- Every family of infinite sets has a thread. -/
private lemma exists_threadOf (h : ℕ → Set ℕ) (hinf : ∀ p, (h p).Infinite) :
    ∃ n : ℕ → ℕ, IsThreadOf h n := by
  have hnxt : ∀ p, ∃ b, b ∈ h p ∧ p < b := fun p => by
    obtain ⟨b, hb, hbp⟩ := (hinf p).exists_notMem_finset (Finset.range (p + 1))
    refine ⟨b, hb, ?_⟩
    by_contra hlt
    exact hbp (Finset.mem_range.2 (by omega))
  choose nxt hnxt using hnxt
  obtain ⟨z0, hz0⟩ := (hinf 0).nonempty
  refine ⟨fun j => nxt^[j] z0, hz0, fun j => ?_⟩
  have hsucc : nxt^[j + 1] z0 = nxt (nxt^[j] z0) := Function.iterate_succ_apply' nxt j z0
  show nxt^[j] z0 < nxt^[j + 1] z0 ∧ nxt^[j + 1] z0 ∈ h (nxt^[j] z0)
  rw [hsucc]
  exact ⟨(hnxt _).2, (hnxt _).1⟩

/-- Along a thread through an antitone family, every later term lies in the family at an earlier term. -/
private lemma threadOf_tail {h : ℕ → Set ℕ} {n : ℕ → ℕ} (hn : IsThreadOf h n)
    (hanti : ∀ p q, p ≤ q → h q ⊆ h p) (hmono : StrictMono n) (j : ℕ) {z : ℕ}
    (hz : z ∈ Set.range n) (hzj : n j < z) : z ∈ h (n j) := by
  obtain ⟨l, rfl⟩ := hz
  have hjl : j < l := hmono.lt_iff_lt.1 hzj
  obtain ⟨m, rfl⟩ : ∃ m, l = m + 1 := ⟨l - 1, by omega⟩
  exact hanti (n j) (n m) (hmono.monotone (by omega)) ((hn.2 m).2)

/-! ### One stage of the construction -/

/-- For a finite family `S` of members of `A`, there is a further member `y` of `A` not in `S`, and a thread
through the family `g p ∖ ⋃S`, such that the thread meets `y` in an infinite set. -/
private lemma exists_step (A : Set (Set ℕ)) (hA : IsMADFamily A) (g : ℕ → Set ℕ)
    (hgE : ∀ p, g p ∈ positiveSets (madFilter A)) (S : Finset (Set ℕ)) :
    ∃ y : Set ℕ, ∃ N : ℕ → ℕ, (↑S : Set (Set ℕ)) ⊆ A →
      (y ∈ A ∧ y ∉ S ∧ IsThreadOf (fun p => g p \ ⋃₀ (↑S : Set (Set ℕ))) N ∧
        (Set.range N ∩ y).Infinite) := by
  by_cases hS : (↑S : Set (Set ℕ)) ⊆ A
  · have hgS : ∀ p, g p \ ⋃₀ (↑S : Set (Set ℕ)) ∈ positiveSets (madFilter A) :=
      fun p => diff_sUnion_mem_positive (hgE p) S hS
    have hinf : ∀ p, (g p \ ⋃₀ (↑S : Set (Set ℕ))).Infinite :=
      fun p => infinite_of_mem_positive (hgS p)
    obtain ⟨N, hN⟩ := exists_threadOf (fun p => g p \ ⋃₀ (↑S : Set (Set ℕ))) hinf
    have hmono : StrictMono N := strictMono_nat_of_lt_succ fun j => (hN.2 j).1
    obtain ⟨y, hyA, hy⟩ := exists_inter_infinite_of_mad hA (Set.infinite_range_of_injective hmono.injective)
    have hnot : ∀ j, N j ∉ ⋃₀ (↑S : Set (Set ℕ)) := by
      intro j
      cases j with
      | zero => exact hN.1.2
      | succ j => exact ((hN.2 j).2).2
    have hyS : y ∉ S := by
      intro hyS
      apply hy
      have hempty : Set.range N ∩ y = ∅ := by
        ext z
        constructor
        · rintro ⟨⟨j, rfl⟩, hzy⟩
          exact absurd ⟨y, Finset.mem_coe.2 hyS, hzy⟩ (hnot j)
        · intro hz
          exact hz.elim
      rw [hempty]
      exact Set.finite_empty
    exact ⟨y, N, fun _ => ⟨hyA, hyS, hN, hy⟩⟩
  · exact ⟨∅, id, fun h => absurd h hS⟩

/-- The finite sets of members of `A` built by the construction: at each stage one more member is added. -/
private noncomputable def stepSets (Yf : Finset (Set ℕ) → Set ℕ) : ℕ → Finset (Set ℕ)
  | 0 => ∅
  | i + 1 => insert (Yf (stepSets Yf i)) (stepSets Yf i)

/-- The element-by-element choice of the next term of the final sequence. -/
private noncomputable def hitSeq (H : ℕ → ℕ → ℕ) (z0 : ℕ) : ℕ → ℕ
  | 0 => z0
  | k + 1 => H (Nat.unpair k).1 (hitSeq H z0 k)

/-- The construction of the positive diagonalising sequence, from a decreasing family `g` of positive sets. -/
private lemma exists_positive_diagonal (A : Set (Set ℕ)) (hA : IsMADFamily A) (g : ℕ → Set ℕ)
    (hgE : ∀ p, g p ∈ positiveSets (madFilter A)) (hanti : ∀ p q, p ≤ q → g q ⊆ g p) :
    ∃ n : ℕ → ℕ, StrictMono n ∧ n 0 ∈ g 0 ∧ (∀ k, n (k + 1) ∈ g (n k)) ∧
      Set.range n ∈ positiveSets (madFilter A) := by
  choose Yf Nf hYf using fun S => exists_step A hA g hgE S
  have hsub : ∀ i, (↑(stepSets Yf i) : Set (Set ℕ)) ⊆ A := by
    intro i
    induction i with
    | zero => simp [stepSets]
    | succ i ih =>
      show (↑(insert (Yf (stepSets Yf i)) (stepSets Yf i)) : Set (Set ℕ)) ⊆ A
      rw [Finset.coe_insert]
      exact Set.insert_subset_iff.2 ⟨(hYf _ (ih)).1, ih⟩
  have hmono : Monotone (stepSets Yf) :=
    monotone_nat_of_le_succ fun i => Finset.subset_insert _ _
  have hYA : ∀ i, Yf (stepSets Yf i) ∈ A := fun i => (hYf _ (hsub i)).1
  have hYnot : ∀ i, Yf (stepSets Yf i) ∉ stepSets Yf i := fun i => (hYf _ (hsub i)).2.1
  have hNth : ∀ i, IsThreadOf (fun p => g p \ ⋃₀ (↑(stepSets Yf i) : Set (Set ℕ))) (Nf (stepSets Yf i)) :=
    fun i => (hYf _ (hsub i)).2.2.1
  have hNY : ∀ i, (Set.range (Nf (stepSets Yf i)) ∩ Yf (stepSets Yf i)).Infinite :=
    fun i => (hYf _ (hsub i)).2.2.2
  have hkey : ∀ i j, i < j → Yf (stepSets Yf i) ≠ Yf (stepSets Yf j) := by
    intro i j hij heq
    have h1 : Yf (stepSets Yf i) ∈ stepSets Yf (i + 1) := Finset.mem_insert_self _ _
    have hmem : Yf (stepSets Yf i) ∈ stepSets Yf j := hmono (Nat.succ_le_of_lt hij) h1
    rw [heq] at hmem
    exact hYnot j hmem
  have hYinj : Function.Injective (fun i => Yf (stepSets Yf i)) := by
    intro i j hij
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with h | h
    · exact hkey i j h hij
    · exact hkey j i h hij.symm
  -- the sets the next term may be taken from
  have hNmono : ∀ i, StrictMono (Nf (stepSets Yf i)) :=
    fun i => strictMono_nat_of_lt_succ fun j => ((hNth i).2 j).1
  have hinf : ∀ i p, ((Set.range (Nf (stepSets Yf i)) ∩ Yf (stepSets Yf i)) ∩
      (g p ∩ Set.Ioi p)).Infinite := by
    intro i p
    refine Set.Infinite.mono ?_ ((hNY i).sdiff (Set.finite_Iic (Nf (stepSets Yf i) p)))
    rintro z ⟨⟨hzR, hzY⟩, hzI⟩
    have hlt : Nf (stepSets Yf i) p < z := not_le.1 hzI
    have hpN : p ≤ Nf (stepSets Yf i) p := (hNmono i).id_le p
    have hzS : z ∈ g (Nf (stepSets Yf i) p) \ ⋃₀ (↑(stepSets Yf i) : Set (Set ℕ)) :=
      threadOf_tail (hNth i)
        (fun p q hpq => Set.sdiff_subset_sdiff_left (hanti p q hpq)) (hNmono i) p hzR hlt
    exact ⟨⟨hzR, hzY⟩, hanti p _ hpN hzS.1, lt_of_le_of_lt hpN hlt⟩
  choose H hH using fun i p => (hinf i p).nonempty
  obtain ⟨z0, hz0⟩ := (infinite_of_mem_positive (hgE 0)).nonempty
  have hstep : ∀ k, hitSeq H z0 (k + 1) = H (Nat.unpair k).1 (hitSeq H z0 k) := fun k => rfl
  have hmono : StrictMono (hitSeq H z0) :=
    strictMono_nat_of_lt_succ fun k => by
      rw [hstep]
      exact (hH _ _).2.2
  refine ⟨hitSeq H z0, hmono, hz0, fun k => ?_, ?_⟩
  · rw [hstep]
    exact (hH _ _).2.1
  · rw [mem_positive_madFilter_iff]
    intro s hs
    obtain ⟨i, hi⟩ : ∃ i, Yf (stepSets Yf i) ∉ (↑s : Set (Set ℕ)) := by
      by_contra hcon
      have hall : ∀ i, Yf (stepSets Yf i) ∈ (↑s : Set (Set ℕ)) := fun i =>
        by_contra fun h => hcon ⟨i, h⟩
      exact Set.infinite_range_of_injective hYinj (s.finite_toSet.subset (Set.range_subset_iff.2 hall))
    have hinj : Function.Injective (fun m => hitSeq H z0 (Nat.pair i m + 1)) := by
      intro m1 m2 h
      have h' := hmono.injective h
      exact (Nat.pair_eq_pair.1 (Nat.add_right_cancel h')).2
    have hY : (Set.range (hitSeq H z0) ∩ Yf (stepSets Yf i)).Infinite := by
      refine Set.Infinite.mono ?_ (Set.infinite_range_of_injective hinj)
      rintro _ ⟨m, rfl⟩
      refine ⟨⟨Nat.pair i m + 1, rfl⟩, ?_⟩
      show hitSeq H z0 (Nat.pair i m + 1) ∈ Yf (stepSets Yf i)
      rw [hstep]
      have := (hH (Nat.unpair (Nat.pair i m)).1 (hitSeq H z0 (Nat.pair i m))).1.2
      simpa only [Nat.unpair_pair] using this
    have hfin : (Yf (stepSets Yf i) ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite :=
      finite_inter_sUnion _ s fun t ht =>
        hA.2.1.2 _ (hYA i) t (hs (Finset.mem_coe.2 ht)) (fun h => hi (by rw [h]; exact Finset.mem_coe.2 ht))
    refine Set.Infinite.mono ?_ (Set.Infinite.sdiff hY hfin)
    rintro z ⟨⟨hzR, hzY⟩, hzN⟩
    exact ⟨hzR, fun hzs => hzN ⟨hzY, hzs⟩⟩

/-- Halbeisen 11.4. If `A` is a mad family, then the positive sets of the mad filter of `A` form a happy family. -/
theorem positiveSets_madFilter_isHappyFamily {A : Set (Set ℕ)} (hA : IsMADFamily A) :
    IsHappyFamily (positiveSets (madFilter A)) := by
  refine ⟨⟨madFilter A, ?_, rfl⟩, ?_⟩
  · rw [isFreeFilter_iff]
    refine ⟨?_, fun s hs => (mem_madFilter_iff A s).2 ⟨∅, by simp, hs.subset fun z hz => hz.2⟩⟩
    · intro x hx
      obtain ⟨s, hs, hfin⟩ := (mem_madFilter_iff A x).1 hx
      intro hxfin
      exact compl_sUnion_infinite hA s hs (hfin.union hxfin |>.subset fun z hz => by
        by_cases hzx : z ∈ x
        · exact Or.inr hzx
        · exact Or.inl ⟨hz, hzx⟩)
  · intro f hfinf hfil
    -- the family `g p` of finite intersections of the `f t` with `t ⊆ {0, …, p}`
    let g : ℕ → Set ℕ := fun p => ⋂ t ∈ (Finset.range (p + 1)).powerset, f t
    have hgmem : ∀ p, g p ∈ positiveSets (madFilter A) := by
      intro p
      refine hfil (g p) ?_
      refine (Filter.biInter_mem (Finset.finite_toSet _)).2 ?_
      intro t _
      exact Filter.GenerateSets.basic (Set.mem_range_self t)
    have hanti : ∀ p q, p ≤ q → g q ⊆ g p := by
      intro p q hpq z hz
      have hsub : Finset.range (p + 1) ⊆ Finset.range (q + 1) := by
        intro x hx
        rw [Finset.mem_range] at hx ⊢
        omega
      simp only [g, Set.mem_iInter, Finset.mem_powerset] at hz ⊢
      intro t ht
      exact hz t (ht.trans hsub)
    have hbar : ∀ s : Finset ℕ, g (bar s) ⊆ f s := by
      intro s z hz
      simp only [g, Set.mem_iInter, Finset.mem_powerset] at hz
      apply hz s
      intro x hx
      rw [Finset.mem_range]
      have : x ≤ bar s := Finset.le_sup (f := id) hx
      omega
    have hg0 : g 0 ⊆ f ∅ := by
      have := hbar ∅
      rwa [bar_empty] at this
    obtain ⟨n, hmono, hz0, hstep, hE⟩ := exists_positive_diagonal A hA g hgmem hanti
    refine ⟨Set.range n, hE, ?_, ?_⟩
    · rintro _ ⟨k, rfl⟩
      cases k with
      | zero => exact hg0 hz0
      | succ k => exact hg0 (hanti 0 (n k) (Nat.zero_le _) (hstep k))
    · intro s hbs z hz
      obtain ⟨k, hk⟩ := hbs
      obtain ⟨l, hl⟩ := hz.1
      have hlt : bar s < z := by
        have := hz.2
        simp only [Set.mem_Iio, not_lt] at this
        omega
      have hkl : k < l := hmono.lt_iff_lt.1 (by rw [hk, hl]; exact hlt)
      obtain ⟨j, rfl⟩ : ∃ j, l = j + 1 := ⟨l - 1, by omega⟩
      have hkj : n k ≤ n j := hmono.monotone (by omega)
      have hzg : z ∈ g (bar s) := by
        rw [← hk, ← hl]
        exact hanti (n k) (n j) hkj (hstep j)
      exact hbar s hzg

end Halbeisen
