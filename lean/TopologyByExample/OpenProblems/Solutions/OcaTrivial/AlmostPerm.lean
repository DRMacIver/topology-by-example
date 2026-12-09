/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Basic

/-!
# A completely additive lifting of an automorphism of `P(ℕ)/Fin` is an almost permutation

Let `Φ` lift an automorphism of `P(ℕ)/Fin` and suppose `Φ` is lifted, modulo finite sets, by the
completely additive map `X ↦ ⋃ m ∈ X, g m` with finite values `g m`. We show
(`exists_perm_of_addMap`) that `Φ` is then induced by a bijection `e` between cofinite subsets
of `ℕ`: `Φ S` agrees modulo finite sets with the set of points `a` of the domain of `e` with
`e a ∈ S`.

The argument is elementary combinatorics and is our own write-up of a standard fact (it is not
claimed as new); it is the step "completely additive liftings of automorphisms are almost
permutations" used in B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between reduced
products*, arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*,
arXiv:2412.09716 (preprint).

* All but finitely many points lie in at most one `g m`: otherwise one finds infinitely many such
  points with pairwise separated pairs of indices, and the set `X` of first indices makes the
  images of `X` and of its complement meet in an infinite set.
* All but finitely many points lie in some `g m`, since the image of `ℕ` is cofinite.
* Only finitely many indices `m` carry two points lying in no other `g m'` (by surjectivity), and
  only finitely many `g m` contain no such point (by injectivity).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace AlmostPerm

variable {Φ : Set ℕ → Set ℕ} {g : ℕ → Set ℕ}

/-- For a lifted endomorphism, `Φ X` and `Φ Xᶜ` are almost disjoint. -/
lemma inter_compl_finite (hΦ : LiftedHom Φ) (X : Set ℕ) : (Φ X ∩ Φ Xᶜ).Finite := by
  refine Set.Finite.subset (hΦ.compl X) ?_
  rintro p ⟨h1, h2⟩
  exact mem_symmDiff.2 (Or.inl ⟨h2, fun h => h.2 h1⟩)

/-- Membership in `addMap g X`. -/
lemma mem_addMap {X : Set ℕ} {p : ℕ} : p ∈ addMap g X ↔ ∃ m ∈ X, p ∈ g m := by
  simp [addMap]

/-- A point of `g m` with `m ∈ X` lies in `addMap g X`. -/
lemma mem_addMap_of {X : Set ℕ} {p m : ℕ} (hm : m ∈ X) (hp : p ∈ g m) : p ∈ addMap g X :=
  mem_addMap.2 ⟨m, hm, hp⟩

/-- An index of a point: some `m` with `p ∈ g m` if there is one. -/
def ix (g : ℕ → Set ℕ) (p : ℕ) : ℕ := by
  classical
  exact if h : ∃ m, p ∈ g m then h.choose else 0

/-- The points lying in exactly one of the sets `g m`. -/
def Good (g : ℕ → Set ℕ) : Set ℕ := {p | ∃ m, p ∈ g m ∧ ∀ m', p ∈ g m' → m' = m}

/-- A point of `Good g` lies in the set indexed by its index. -/
lemma mem_g_ix {p : ℕ} (hp : p ∈ Good g) : p ∈ g (ix g p) := by
  obtain ⟨m, hm, -⟩ := hp
  have h : ∃ m, p ∈ g m := ⟨m, hm⟩
  unfold ix
  split_ifs
  exact h.choose_spec

/-- A point of `Good g` lies in no set `g m` other than the one indexed by its index. -/
lemma eq_ix {p : ℕ} (hp : p ∈ Good g) {m : ℕ} (hm : p ∈ g m) : m = ix g p := by
  obtain ⟨m₀, hm₀, huniq⟩ := id hp
  rw [huniq m hm, huniq _ (mem_g_ix hp)]

/-- The indices carrying two distinct points of `Good g`. -/
def M (g : ℕ → Set ℕ) : Set ℕ :=
  {m | ∃ p q, p ∈ Good g ∧ q ∈ Good g ∧ p ≠ q ∧ ix g p = m ∧ ix g q = m}

section lift

variable (hΦ : LiftedAut Φ) (hg : ∀ m, (g m).Finite) (hlift : ∀ X, addMap g X =* Φ X)
include hΦ hlift

/-- The images of `X` and of `Xᶜ` under the additive lifting are almost disjoint. -/
lemma addMap_inter_compl_finite (X : Set ℕ) : (addMap g X ∩ addMap g Xᶜ).Finite := by
  refine (((Set.Finite.union (hlift X) (hlift Xᶜ))).union
    (inter_compl_finite hΦ.toLiftedHom X)).subset ?_
  rintro p ⟨h1, h2⟩
  by_cases a : p ∈ Φ X <;> by_cases b : p ∈ Φ Xᶜ <;> simp [mem_symmDiff, *]

/-- All but finitely many points lie in some `g m`. -/
lemma finite_noIndex : {p | ∀ m, p ∉ g m}.Finite := by
  refine (Set.Finite.union (hlift univ) hΦ.univ_cofinite).subset ?_
  intro p hp
  have : p ∉ addMap g univ := by simpa [addMap] using hp
  by_cases h : p ∈ Φ univ <;> simp [mem_symmDiff, *]

include hg in
/-- All but finitely many points lie in at most one `g m`. -/
lemma finite_twoIndices : {p | ∃ m m', m < m' ∧ p ∈ g m ∧ p ∈ g m'}.Finite := by
  by_contra hinf
  have hex : ∀ N : ℕ, ∃ q : ℕ × ℕ × ℕ, q.2.1 < q.2.2 ∧ q.1 ∈ g q.2.1 ∧ q.1 ∈ g q.2.2 ∧
      ∀ k ≤ N, q.1 ∉ g k := by
    intro N
    have hfin : (⋃ k ∈ Iic N, g k).Finite := (finite_Iic N).biUnion fun k _ => hg k
    obtain ⟨p, hpD, hpN⟩ := (Set.Infinite.sdiff hinf hfin).nonempty
    obtain ⟨m, m', hmm', hm, hm'⟩ := hpD
    exact ⟨(p, m, m'), hmm', hm, hm', fun k hk hpk => hpN (mem_biUnion (mem_Iic.2 hk) hpk)⟩
  choose nx hnx using hex
  let Q : ℕ → ℕ × ℕ × ℕ := fun i => Nat.rec (nx 0) (fun _ q => nx q.2.2) i
  have hQs : ∀ i, Q (i + 1) = nx (Q i).2.2 := fun i => rfl
  have hspec : ∀ i, ∃ N, Q i = nx N := fun i => by
    cases i with
    | zero => exact ⟨0, rfl⟩
    | succ i => exact ⟨_, hQs i⟩
  have h1 : ∀ i, (Q i).2.1 < (Q i).2.2 := fun i => by
    obtain ⟨N, hN⟩ := hspec i; rw [hN]; exact (hnx N).1
  have hm1 : ∀ i, (Q i).1 ∈ g (Q i).2.1 := fun i => by
    obtain ⟨N, hN⟩ := hspec i; rw [hN]; exact (hnx N).2.1
  have hm2 : ∀ i, (Q i).1 ∈ g (Q i).2.2 := fun i => by
    obtain ⟨N, hN⟩ := hspec i; rw [hN]; exact (hnx N).2.2.1
  have havoid : ∀ i, ∀ k ≤ (Q i).2.2, (Q (i + 1)).1 ∉ g k := fun i => by
    rw [hQs]; exact (hnx _).2.2.2
  have hstep : ∀ i, (Q i).2.2 < (Q (i + 1)).2.1 := fun i => by
    by_contra h
    exact havoid i _ (not_lt.1 h) (hm1 (i + 1))
  have hc : StrictMono fun i => (Q i).2.1 :=
    strictMono_nat_of_lt_succ fun i => (h1 i).trans (hstep i)
  have hd : StrictMono fun i => (Q i).2.2 :=
    strictMono_nat_of_lt_succ fun i => (hstep i).trans (h1 (i + 1))
  set X : Set ℕ := range fun i => (Q i).2.1 with hX
  have hdX : ∀ i, (Q i).2.2 ∉ X := by
    rintro i ⟨j, hj⟩
    have hj' : (Q j).2.1 = (Q i).2.2 := hj
    rcases le_or_gt j i with hji | hij
    · have : (Q j).2.1 ≤ (Q i).2.1 := hc.monotone hji
      have := h1 i
      omega
    · have : (Q (i + 1)).2.1 ≤ (Q j).2.1 := hc.monotone (Nat.succ_le_of_lt hij)
      have := hstep i
      omega
  have hmem : ∀ i, (Q i).1 ∈ addMap g X ∩ addMap g Xᶜ := fun i =>
    ⟨mem_addMap_of (mem_range_self i) (hm1 i), mem_addMap_of (hdX i) (hm2 i)⟩
  have hkey : ∀ i j, i < j → (Q i).1 ≠ (Q j).1 := by
    intro i j hij heq
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hij
    have hle : (Q i).2.1 ≤ (Q (i + k)).2.2 :=
      (h1 i).le.trans (hd.monotone (Nat.le_add_right i k))
    exact havoid (i + k) _ hle (heq ▸ hm1 i)
  have hinj : Injective fun i => (Q i).1 := by
    intro i j hij
    rcases lt_trichotomy i j with h | h | h
    · exact absurd hij (hkey i j h)
    · exact h
    · exact absurd hij.symm (hkey j i h)
  exact ((infinite_range_of_injective hinj).mono (range_subset_iff.2 hmem))
    (addMap_inter_compl_finite hΦ hlift X)

include hg in
/-- All but finitely many points lie in exactly one `g m`. -/
lemma compl_good_finite : (Good g)ᶜ.Finite := by
  refine ((finite_noIndex hΦ hlift).union (finite_twoIndices hΦ hg hlift)).subset ?_
  intro p hp
  by_cases h : ∃ m, p ∈ g m
  · obtain ⟨m, hm⟩ := h
    right
    have : ∃ m', p ∈ g m' ∧ m' ≠ m := by
      by_contra hc
      push Not at hc
      exact hp ⟨m, hm, hc⟩
    obtain ⟨m', hm', hne⟩ := this
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact ⟨m', m, hlt, hm', hm⟩
    · exact ⟨m, m', hlt, hm, hm'⟩
  · left
    push Not at h
    exact h

/-- Only finitely many indices carry two distinct points of `Good g`. -/
lemma finite_M : (M g).Finite := by
  classical
  have hex : ∀ m ∈ M g, ∃ pq : ℕ × ℕ, pq.1 ∈ Good g ∧ pq.2 ∈ Good g ∧ pq.1 ≠ pq.2 ∧
      ix g pq.1 = m ∧ ix g pq.2 = m := by
    rintro m ⟨p, q, hp, hq, hpq, hpm, hqm⟩
    exact ⟨(p, q), hp, hq, hpq, hpm, hqm⟩
  choose! ts hts using hex
  set t : ℕ → ℕ := fun m => (ts m).1 with ht
  set s : ℕ → ℕ := fun m => (ts m).2 with hs
  have htinj : InjOn t (M g) := fun m₁ h₁ m₂ h₂ h => by
    rw [← (hts m₁ h₁).2.2.2.1, ← (hts m₂ h₂).2.2.2.1]
    exact congrArg (ix g) h
  have hsinj : InjOn s (M g) := fun m₁ h₁ m₂ h₂ h => by
    rw [← (hts m₁ h₁).2.2.2.2, ← (hts m₂ h₂).2.2.2.2]
    exact congrArg (ix g) h
  obtain ⟨X, hX⟩ := hΦ.surjective (t '' M g)
  have hX' : addMap g X =* t '' M g := AlmostEq.trans (hlift X) hX
  have hA : {m ∈ M g | t m ∉ addMap g X}.Finite := by
    refine Set.Finite.of_finite_image (Set.Finite.subset hX' ?_) (htinj.mono fun _ h => h.1)
    rintro _ ⟨m, ⟨hm, hmX⟩, rfl⟩
    exact mem_symmDiff.2 (Or.inr ⟨mem_image_of_mem t hm, hmX⟩)
  have hB : {m ∈ M g | t m ∈ addMap g X}.Finite := by
    refine Set.Finite.of_finite_image (Set.Finite.subset hX' ?_) (hsinj.mono fun _ h => h.1)
    rintro _ ⟨m, ⟨hm, hmX⟩, rfl⟩
    obtain ⟨htg, hsg, hne, hti, hsi⟩ := hts m hm
    obtain ⟨m', hm'X, htm'⟩ := mem_addMap.1 hmX
    have hm' : m' = m := (eq_ix htg htm').trans hti
    subst hm'
    refine mem_symmDiff.2 (Or.inl ⟨mem_addMap_of hm'X ?_, ?_⟩)
    · have := mem_g_ix hsg
      rwa [hsi] at this
    · rintro ⟨m'', hm'', heq⟩
      have h1 : m'' = m' := by
        rw [← (hts m'' hm'').2.2.2.1, ← hsi]
        exact congrArg (ix g) heq
      subst h1
      exact hne heq
  refine (hA.union hB).subset ?_
  intro m hm
  by_cases h : t m ∈ addMap g X
  · exact Or.inr ⟨hm, h⟩
  · exact Or.inl ⟨hm, h⟩

end lift

end AlmostPerm

open AlmostPerm in
/-- A lifted automorphism of `P(ℕ)/Fin` with a completely additive lifting by finite sets is
induced by a bijection `e : A ≃ B` between cofinite sets: `Φ S` agrees modulo finite sets with
`{a ∈ A | e a ∈ S}`. -/
theorem exists_perm_of_addMap {Φ : Set ℕ → Set ℕ} (hΦ : LiftedAut Φ) (g : ℕ → Set ℕ)
    (hg : ∀ m, (g m).Finite) (hlift : ∀ X, addMap g X =* Φ X) :
    ∃ (A B : Set ℕ) (e : A ≃ B), Aᶜ.Finite ∧ Bᶜ.Finite ∧
      ∀ S, Φ S =* Subtype.val '' (e ⁻¹' (Subtype.val ⁻¹' S)) := by
  classical
  set A : Set ℕ := {p | p ∈ Good g ∧ ∀ q ∈ Good g, ix g q = ix g p → q = p} with hAdef
  have hinj : InjOn (ix g) A := fun p hp q hq h => (hp.2 q hq.1 h.symm).symm
  have hAc : Aᶜ.Finite := by
    refine ((compl_good_finite hΦ hg hlift).union
      ((finite_M hΦ hlift).biUnion fun m _ => hg m)).subset ?_
    intro p hp
    by_cases hpg : p ∈ Good g
    · right
      have : ∃ q ∈ Good g, ix g q = ix g p ∧ q ≠ p := by
        by_contra hc
        push Not at hc
        exact hp ⟨hpg, hc⟩
      obtain ⟨q, hq, hqi, hqp⟩ := this
      exact mem_biUnion (show ix g p ∈ M g from ⟨q, p, hq, hpg, hqp, hqi, rfl⟩) (mem_g_ix hpg)
    · exact Or.inl hpg
  refine ⟨A, ix g '' A, Equiv.Set.imageOfInjOn (ix g) A hinj, hAc, ?_, ?_⟩
  · set Z : Set ℕ := {m | ∀ p ∈ g m, p ∉ Good g} with hZdef
    have hZ : Z.Finite := by
      apply hΦ.injective
      refine ((compl_good_finite hΦ hg hlift).union (hlift Z)).subset ?_
      intro p hp
      by_cases h : p ∈ addMap g Z
      · left
        obtain ⟨m, hm, hpm⟩ := mem_addMap.1 h
        exact hm p hpm
      · right
        exact mem_symmDiff.2 (Or.inr ⟨hp, h⟩)
    refine (hZ.union (finite_M hΦ hlift)).subset ?_
    intro m hm
    by_cases h : ∀ p ∈ g m, p ∉ Good g
    · exact Or.inl h
    · right
      push Not at h
      obtain ⟨p, hpm, hpg⟩ := h
      have hix : ix g p = m := (eq_ix hpg hpm).symm
      have hpA : p ∉ A := fun hpA => hm ⟨p, hpA, hix⟩
      have : ∃ q ∈ Good g, ix g q = ix g p ∧ q ≠ p := by
        by_contra hc
        push Not at hc
        exact hpA ⟨hpg, hc⟩
      obtain ⟨q, hq, hqi, hqp⟩ := this
      exact ⟨q, p, hq, hpg, hqp, hqi.trans hix, hix⟩
  · intro S
    refine AlmostEq.trans (hlift S).symm (Set.Finite.subset hAc ?_)
    intro p hp hpA
    have key : p ∈ addMap g S ↔
        p ∈ Subtype.val '' (Equiv.Set.imageOfInjOn (ix g) A hinj ⁻¹' (Subtype.val ⁻¹' S)) := by
      constructor
      · intro h
        obtain ⟨m, hmS, hpm⟩ := mem_addMap.1 h
        refine ⟨⟨p, hpA⟩, ?_, rfl⟩
        change ix g p ∈ S
        rwa [← eq_ix hpA.1 hpm]
      · rintro ⟨a, ha, rfl⟩
        exact mem_addMap_of (show ix g a ∈ S from ha) (mem_g_ix a.property.1)
    rcases mem_symmDiff.1 hp with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact h2 (key.1 h1)
    · exact h2 (key.2 h1)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
