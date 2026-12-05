/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.8: a P-point that is not a Q-point under MA(σ-centred)

The item assumes MA(σ-centred) and asserts the existence of an ultrafilter on ω, all of whose members
are infinite, that has the P-point property and fails the Q-point property. The ultrafilter is `Ultrafilter ℕ`; the condition
that its members are infinite is the book's inclusion of the ultrafilter in `[ω]^ω`, stated through
`infSubsets`. The P-point and Q-point notions are the glossary definitions of Chapter 11. The
hypothesis MA(σ-centred) is the glossary proposition `MAProp` applied to σ-centredness.

The proof builds, by transfinite recursion along the continuum, a family of sets with the strong finite
intersection property that contains the Fréchet filter and the complements of the sparse sets (the sets
meeting each block of the partition in at most one point). Each step either adds a piece of the partition
handled at that stage or a set obtained from a generic filter for a σ-centred poset of finite block
assignments; Martin's Axiom for σ-centred posets supplies the generic filter. The ultrafilter is any
ultrafilter extending the union of the stages. Its P-point property comes from the steps, and its failure
to be a Q-point comes from the complements of the sparse sets, which lie in it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

open Set

open Classical

/-- Blocks: the `n`-th block is the set of naturals whose integer square root is `n`. -/
private def sqBlk (n : ℕ) : Set ℕ := {m | Nat.sqrt m = n}

private lemma mem_sqBlk {n m : ℕ} : m ∈ sqBlk n ↔ Nat.sqrt m = n := Iff.rfl

private lemma sqBlk_finite (n : ℕ) : (sqBlk n).Finite := by
  apply (Set.finite_Iio ((n + 1) * (n + 1))).subset
  intro m hm
  rw [mem_sqBlk] at hm
  show m < (n + 1) * (n + 1)
  have h := Nat.lt_succ_sqrt m
  rw [hm] at h
  exact h

private lemma sqrt_le_of_mem_sqBlk {n z : ℕ} (hz : z ∈ sqBlk n) : n ≤ z := by
  rw [mem_sqBlk] at hz
  rw [← hz]
  exact Nat.sqrt_le_self z

private lemma sqBlk_isIndexedPartition : IsIndexedPartition sqBlk := by
  refine ⟨?_, ?_⟩
  · apply Set.eq_univ_of_forall
    intro m
    exact Set.mem_iUnion.2 ⟨Nat.sqrt m, rfl⟩
  · intro m n hmn
    apply Set.eq_empty_of_forall_notMem
    intro z hz
    rw [Set.mem_inter_iff, mem_sqBlk, mem_sqBlk] at hz
    exact hmn (hz.1.symm.trans hz.2)

/-- A set is sparse when it meets each block in at most one point. -/
private def IsSparse (a : Set ℕ) : Prop :=
  ∀ n, (a ∩ sqBlk n).Subsingleton

/-- The complements of sparse sets. -/
private def coSparse : Set (Set ℕ) :=
  {c | ∃ a, IsSparse a ∧ c = aᶜ}

/-- Some point of a block of size greater than the number of sparse complements avoids them all. -/
private lemma exists_avoid (C : Finset (Set ℕ)) (hC : ∀ c ∈ C, c ∈ coSparse) (n : ℕ)
    (s : Finset ℕ) (hs : ∀ z ∈ s, z ∈ sqBlk n) (hcard : C.card < s.card) :
    ∃ z ∈ s, ∀ c ∈ C, z ∈ c := by
  by_contra hcon
  push Not at hcon
  choose! f hf1 hf2 using hcon
  have hinj : Set.InjOn f s := by
    intro z hz z' hz' hEq
    by_contra hne
    obtain ⟨a, ha, hfa⟩ := hC (f z) (hf1 z hz)
    have h1 : z ∈ a := by
      by_contra h
      apply hf2 z hz
      rw [hfa]
      exact h
    have h2 : z' ∈ a := by
      by_contra h
      apply hf2 z' hz'
      rw [← hEq, hfa]
      exact h
    exact hne (ha n ⟨h1, hs z hz⟩ ⟨h2, hs z' hz'⟩)
  have := Finset.card_le_card_of_injOn f (fun z hz => hf1 z hz) hinj
  omega

/-- Covering lemma: a set with at most `k` points in each block is covered by `k` sparse sets. -/
private lemma sparse_cover (k : ℕ) : ∀ Z : Set ℕ, (∀ n, (Z ∩ sqBlk n).ncard ≤ k) →
    ∃ A : Finset (Set ℕ), (∀ a ∈ A, IsSparse a) ∧ A.card ≤ k ∧ Z ⊆ ⋃₀ (A : Set (Set ℕ)) := by
  induction k with
  | zero =>
    intro Z hZ
    refine ⟨∅, by simp, by simp, ?_⟩
    intro z hz
    have hfin : (Z ∩ sqBlk (Nat.sqrt z)).Finite :=
      (sqBlk_finite (Nat.sqrt z)).subset Set.inter_subset_right
    have h0 := hZ (Nat.sqrt z)
    have hne : (Z ∩ sqBlk (Nat.sqrt z)).Nonempty :=
      ⟨z, hz, (mem_sqBlk).2 rfl⟩
    have := (Set.ncard_pos hfin).2 hne
    omega
  | succ k ih =>
    intro Z hZ
    -- the least point of `Z` in each block
    let a0 : Set ℕ := {z | z ∈ Z ∧ ∀ w ∈ Z, Nat.sqrt w = Nat.sqrt z → z ≤ w}
    have ha0 : IsSparse a0 := by
      intro n z hz z' hz'
      have e : Nat.sqrt z = n := (mem_sqBlk).1 hz.2
      have e' : Nat.sqrt z' = n := (mem_sqBlk).1 hz'.2
      have h1 : z ≤ z' := hz.1.2 z' hz'.1.1 (e'.trans e.symm)
      have h2 : z' ≤ z := hz'.1.2 z hz.1.1 (e.trans e'.symm)
      exact le_antisymm h1 h2
    have hZ' : ∀ n, ((Z \ a0) ∩ sqBlk n).ncard ≤ k := by
      intro n
      by_cases hS : (Z ∩ sqBlk n).Nonempty
      · have hfin : (Z ∩ sqBlk n).Finite := (sqBlk_finite n).subset Set.inter_subset_right
        obtain ⟨m0, hm0, hmin⟩ := Set.exists_min_image (Z ∩ sqBlk n) id hfin hS
        have hm0a : m0 ∈ a0 := by
          refine ⟨hm0.1, fun w hw hsq => hmin w ⟨hw, ?_⟩⟩
          exact (mem_sqBlk).2 (hsq.trans ((mem_sqBlk).1 hm0.2))
        have hsub : (Z \ a0) ∩ sqBlk n ⊆ (Z ∩ sqBlk n) \ {m0} := by
          rintro z ⟨⟨hzZ, hza⟩, hzb⟩
          refine ⟨⟨hzZ, hzb⟩, ?_⟩
          intro hzm
          rw [Set.mem_singleton_iff] at hzm
          subst hzm
          exact hza hm0a
        calc ((Z \ a0) ∩ sqBlk n).ncard ≤ ((Z ∩ sqBlk n) \ {m0}).ncard :=
              Set.ncard_le_ncard hsub (hfin.sdiff)
          _ = (Z ∩ sqBlk n).ncard - 1 := Set.ncard_sdiff_singleton_of_mem hm0
          _ ≤ k := by have := hZ n; omega
      · rw [Set.not_nonempty_iff_eq_empty] at hS
        have hempty : (Z \ a0) ∩ sqBlk n = ∅ := by
          apply Set.eq_empty_of_subset_empty
          intro z hz
          have hzZ : z ∈ Z ∩ sqBlk n := ⟨hz.1.1, hz.2⟩
          rw [hS] at hzZ
          exact hzZ
        rw [hempty, Set.ncard_empty]
        exact Nat.zero_le _
    obtain ⟨A', hA's, hcard', hcov'⟩ := ih (Z \ a0) hZ'
    refine ⟨insert a0 A', ?_, ?_, ?_⟩
    · intro a ha
      rcases Finset.mem_insert.1 ha with rfl | ha
      · exact ha0
      · exact hA's a ha
    · exact (Finset.card_insert_le _ _).trans (by omega)
    · intro z hz
      by_cases hza : z ∈ a0
      · exact Set.mem_sUnion.2 ⟨a0, Finset.mem_coe.2 (Finset.mem_insert_self _ _), hza⟩
      · obtain ⟨b, hb, hzb⟩ := Set.mem_sUnion.1 (hcov' ⟨hz, hza⟩)
        exact Set.mem_sUnion.2 ⟨b, Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_coe.1 hb)), hzb⟩

/-- The family of finite intersections of members of `F ∪ coSparse`. -/
private def Ecl (F : Set (Set ℕ)) : Set (Set ℕ) :=
  {E | ∃ X : Finset (Set ℕ), (X : Set (Set ℕ)) ⊆ F ∪ coSparse ∧ E = ⋂₀ (X : Set (Set ℕ))}

/-- The standing invariant of a stage: the strong finite intersection property for `F ∪ coSparse`,
the Fréchet filter is contained in `F`, and `F` is smaller than the continuum. -/
private def Inv (F : Set (Set ℕ)) : Prop :=
  HasSFIP (F ∪ coSparse) ∧ (∀ s : Set ℕ, sᶜ.Finite → s ∈ F) ∧ Cardinal.mk F < Cardinal.continuum.{0}

private lemma ecl_inter {F : Set (Set ℕ)} {E E' : Set ℕ} (hE : E ∈ Ecl F) (hE' : E' ∈ Ecl F) :
    E ∩ E' ∈ Ecl F := by
  obtain ⟨X, hX, rfl⟩ := hE
  obtain ⟨X', hX', rfl⟩ := hE'
  refine ⟨X ∪ X', ?_, ?_⟩
  · rw [Finset.coe_union]
    exact Set.union_subset hX hX'
  · rw [Finset.coe_union, Set.sInter_union]

private lemma ecl_univ (F : Set (Set ℕ)) : (univ : Set ℕ) ∈ Ecl F :=
  ⟨∅, by simp, by simp⟩

private lemma ecl_biInter {F : Set (Set ℕ)} {ι : Type} (S : Finset ι) (E : ι → Set ℕ)
    (h : ∀ j, E j ∈ Ecl F) : (⋂ j ∈ S, E j) ∈ Ecl F := by
  induction S using Finset.induction_on with
  | empty => simpa using ecl_univ F
  | insert a S ha ih =>
    rw [Finset.set_biInter_insert]
    exact ecl_inter (h a) ih

private lemma infinite_of_ecl {F : Set (Set ℕ)} (hI : HasSFIP (F ∪ coSparse)) {E : Set ℕ}
    (hE : E ∈ Ecl F) : E.Infinite := by
  obtain ⟨X, hX, rfl⟩ := hE
  have := hI X hX
  convert this using 1
  ext x
  simp

/-- Claim 1 of the construction: under the two alternatives (1) and (2), every `E ∈ Ecl F` meets
infinitely many pieces of `u` in an infinite set. -/
private lemma claim1 {F : Set (Set ℕ)} (u : ℕ → Set ℕ)
    (h1 : ∀ j, ∃ E ∈ Ecl F, (E ∩ u j).Finite)
    (h2 : ∀ E ∈ Ecl F, ∃ j, (E ∩ u j).Infinite) (E0 : Set ℕ) (hE0 : E0 ∈ Ecl F) :
    {j | (E0 ∩ u j).Infinite}.Infinite := by
  intro hfin
  choose Ej hEj hfinj using h1
  let S := hfin.toFinset
  have hEstar : (⋂ j ∈ S, Ej j) ∈ Ecl F := ecl_biInter S Ej hEj
  obtain ⟨j', hj'2⟩ := h2 _ (ecl_inter hEstar hE0)
  have hj'E0 : (E0 ∩ u j').Infinite := by
    apply hj'2.mono
    intro z hz
    exact ⟨hz.1.2, hz.2⟩
  have hj'S : j' ∈ S := by
    simp only [S, Set.Finite.mem_toFinset]
    exact hj'E0
  have hsub : (⋂ j ∈ S, Ej j) ∩ u j' ⊆ Ej j' ∩ u j' := by
    intro z hz
    refine ⟨?_, hz.2⟩
    exact Set.mem_iInter₂.1 hz.1 j' hj'S
  have hfinite : ((⋂ j ∈ S, Ej j) ∩ u j').Finite := (hfinj j').subset hsub
  exact hj'2 (hfinite.subset (fun z hz => ⟨hz.1.1, hz.2⟩))

/-- Claim 2 of the construction: the blocks of `E ∖ ⋃_{j ∈ Ỹ} u j` are large in some block of index
at least `N`. -/
private lemma claim2 {F : Set (Set ℕ)} (u : ℕ → Set ℕ) (hu : IsIndexedPartition u)
    (h1 : ∀ j, ∃ E ∈ Ecl F, (E ∩ u j).Finite)
    (h2 : ∀ E ∈ Ecl F, ∃ j, (E ∩ u j).Infinite)
    (Yt : Finset ℕ) (E : Set ℕ) (hE : E ∈ Ecl F) (k N : ℕ) :
    ∃ n, N ≤ n ∧ k < ((E ∩ sqBlk n) \ ⋃ j ∈ Yt, u j).ncard := by
  by_contra hcon
  push Not at hcon
  let Z : Set ℕ := (E \ ⋃ j ∈ Yt, u j) ∩ {z | N ≤ Nat.sqrt z}
  have hZ : ∀ n, (Z ∩ sqBlk n).ncard ≤ k := by
    intro n
    by_cases hn : N ≤ n
    · have heq : Z ∩ sqBlk n = (E ∩ sqBlk n) \ ⋃ j ∈ Yt, u j := by
        ext z
        simp only [Z, Set.mem_inter_iff, Set.mem_sdiff, Set.mem_ofPred_eq, mem_sqBlk]
        constructor
        · rintro ⟨⟨⟨hzE, hzU⟩, hzN⟩, hzs⟩
          exact ⟨⟨hzE, hzs⟩, hzU⟩
        · rintro ⟨⟨hzE, hzs⟩, hzU⟩
          exact ⟨⟨⟨hzE, hzU⟩, hzs ▸ hn⟩, hzs⟩
      rw [heq]
      exact hcon n hn
    · have hempty : Z ∩ sqBlk n = ∅ := by
        apply Set.eq_empty_of_forall_notMem
        rintro z ⟨hzZ, hzs⟩
        have h3 : N ≤ Nat.sqrt z := hzZ.2
        rw [mem_sqBlk] at hzs
        exact hn (hzs ▸ h3)
      rw [hempty, Set.ncard_empty]
      exact Nat.zero_le _
  obtain ⟨A, hAsp, hAcard, hcov⟩ := sparse_cover k Z hZ
  have hE' : E ∩ ⋂₀ ((A.image (fun a : Set ℕ => aᶜ) : Finset (Set ℕ)) : Set (Set ℕ)) ∈ Ecl F := by
    refine ecl_inter hE ⟨A.image (fun a : Set ℕ => aᶜ), ?_, rfl⟩
    intro c hc
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hc)
    exact Or.inr ⟨a, hAsp a (Finset.mem_coe.1 ha), rfl⟩
  obtain ⟨j, hjinf, hjY⟩ := Set.Infinite.exists_notMem_finset (claim1 u h1 h2 _ hE') Yt
  simp only [Set.mem_ofPred_eq] at hjinf
  apply hjinf
  apply (Set.finite_Iio (N * N)).subset
  rintro z ⟨⟨hzE, hzC⟩, hzU⟩
  show z < N * N
  by_contra hge
  push Not at hge
  have hNle : N ≤ Nat.sqrt z := by
    by_contra hlt
    push Not at hlt
    have h1' := Nat.lt_succ_sqrt z
    have h3 := Nat.mul_le_mul (show Nat.sqrt z + 1 ≤ N from hlt) (show Nat.sqrt z + 1 ≤ N from hlt)
    exact lt_irrefl z (lt_of_lt_of_le h1' (le_trans h3 hge))
  have hzZ : z ∈ Z := ⟨⟨hzE, ?_⟩, hNle⟩
  · obtain ⟨a, ha, hza⟩ := Set.mem_sUnion.1 (hcov hzZ)
    have hzac : z ∈ aᶜ := Set.mem_sInter.1 hzC aᶜ
      (Finset.mem_coe.2 (Finset.mem_image_of_mem _ (Finset.mem_coe.1 ha)))
    exact hzac hza
  · intro hz'
    obtain ⟨m, hm, hzm⟩ := Set.mem_iUnion₂.1 hz'
    have hmj : m ≠ j := fun h => hjY (h ▸ hm)
    exact Set.disjoint_left.1 (Set.disjoint_iff_inter_eq_empty.2 (hu.2 m j hmj)) hzm hzU

/-- A finite block assignment `blk` with the finite set `X` of already chosen members of `F`. A block
`(i, n, s)` places the finite set `s` in the `n`-th block, with `i + 1` points, avoiding the first `i`
pieces of `u`; distinct blocks have distinct indices and distinct block numbers. -/
private structure HCond (F : Set (Set ℕ)) (u : ℕ → Set ℕ) where
  blk : Finset (ℕ × ℕ × Finset ℕ)
  X : Finset (Set ℕ)
  hX : (X : Set (Set ℕ)) ⊆ F
  hfun : ∀ t ∈ blk, ∀ t' ∈ blk, t.1 = t'.1 → t = t'
  hinj : ∀ t ∈ blk, ∀ t' ∈ blk, t.2.1 = t'.2.1 → t = t'
  hsub : ∀ t ∈ blk, (t.2.2 : Set ℕ) ⊆ sqBlk t.2.1
  hcard : ∀ t ∈ blk, t.2.2.card = t.1 + 1
  hle : ∀ t ∈ blk, t.1 ≤ t.2.1
  havoid : ∀ t ∈ blk, ∀ j < t.1, Disjoint (t.2.2 : Set ℕ) (u j)

private def emptyCond (F : Set (Set ℕ)) (u : ℕ → Set ℕ) : HCond F u where
  blk := ∅
  X := ∅
  hX := by simp
  hfun := by simp
  hinj := by simp
  hsub := by simp
  hcard := by simp
  hle := by simp
  havoid := by simp

private instance hcondNonempty (F : Set (Set ℕ)) (u : ℕ → Set ℕ) : Nonempty (HCond F u) :=
  ⟨emptyCond F u⟩

/-- The order of the forcing: `p ≤ q` when `q` has all the blocks and chosen sets of `p`, and each
new block of `q` lies inside every chosen set of `p`. -/
private instance hcondPreorder (F : Set (Set ℕ)) (u : ℕ → Set ℕ) : Preorder (HCond F u) where
  le p q := p.blk ⊆ q.blk ∧ p.X ⊆ q.X ∧ ∀ t ∈ q.blk, t ∉ p.blk → ∀ x ∈ p.X, (t.2.2 : Set ℕ) ⊆ x
  le_refl p := ⟨subset_rfl, subset_rfl, fun _ ht h => absurd ht h⟩
  le_trans p q r hpq hqr := ⟨hpq.1.trans hqr.1, hpq.2.1.trans hqr.2.1, fun t ht htp x hx => by
    by_cases htq : t ∈ q.blk
    · exact hpq.2.2 t htq htp x hx
    · exact hqr.2.2 t ht htq x (hpq.2.1 hx)⟩

/-- The σ-centred decomposition: conditions with the same block assignment are compatible. -/
private lemma hcond_sigmaCentred (F : Set (Set ℕ)) (u : ℕ → Set ℕ) :
    IsSigmaCentred (HCond F u) := by
  refine ⟨Set.range (fun b : Finset (ℕ × ℕ × Finset ℕ) => {p : HCond F u | p.blk = b}),
    Set.countable_range _, ?_, ?_⟩
  · rintro c ⟨b, rfl⟩ Fs hFs
    by_cases hne : Fs.Nonempty
    · obtain ⟨q0, hq0⟩ := hne
      have e0 : q0.blk = b := hFs (Finset.mem_coe.2 hq0)
      refine ⟨{ q0 with X := Fs.biUnion (fun q => q.X), hX := ?_ }, ?_⟩
      · intro x hx
        obtain ⟨q, hq, hxq⟩ := Finset.mem_biUnion.1 (Finset.mem_coe.1 hx)
        exact q.hX (Finset.mem_coe.2 hxq)
      · intro q hq
        have e1 : q.blk = b := hFs (Finset.mem_coe.2 hq)
        refine ⟨?_, Finset.subset_biUnion_of_mem (fun q : HCond F u => q.X) hq, ?_⟩
        · show q.blk ⊆ q0.blk
          rw [e1, e0]
        · intro t ht htq
          exfalso
          apply htq
          show t ∈ q.blk
          have h2 : t ∈ q0.blk := ht
          rw [e1, ← e0]
          exact h2
    · refine ⟨emptyCond F u, fun q hq => (hne ⟨q, hq⟩).elim⟩
  · apply Set.eq_univ_of_forall
    intro p
    exact Set.mem_sUnion.2 ⟨{q : HCond F u | q.blk = p.blk}, ⟨p.blk, rfl⟩, rfl⟩

/-- The open dense sets: the conditions whose chosen sets contain `X0` and which have a block of index
at least `N` lying inside the intersection of `X0`. -/
private def Dset {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (X0 : Finset (Set ℕ)) (N : ℕ) :
    Set (HCond F u) :=
  {p | (X0 : Set (Set ℕ)) ⊆ (p.X : Set (Set ℕ)) ∧
    ∃ t ∈ p.blk, N ≤ t.1 ∧ (t.2.2 : Set ℕ) ⊆ ⋂₀ (X0 : Set (Set ℕ))}

private lemma dset_upper {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (X0 : Finset (Set ℕ)) (N : ℕ) :
    IsUpperSet (Dset (F := F) (u := u) X0 N) := by
  intro p q hpq hp
  obtain ⟨hX, t, ht, hN, hsub⟩ := hp
  exact ⟨hX.trans (Finset.coe_subset.2 hpq.2.1), t, hpq.1 ht, hN, hsub⟩

/-- Density of the sets `Dset X0 N`, the step where Claim 2 supplies a block. -/
private lemma dset_cofinal {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (hu : IsIndexedPartition u)
    (h1 : ∀ j, ∃ E ∈ Ecl F, (E ∩ u j).Finite)
    (h2 : ∀ E ∈ Ecl F, ∃ j, (E ∩ u j).Infinite)
    (X0 : Finset (Set ℕ)) (hX0 : (X0 : Set (Set ℕ)) ⊆ F) (N : ℕ) (p : HCond F u) :
    ∃ q ∈ Dset (F := F) (u := u) X0 N, p ≤ q := by
  have hE : (⋂₀ ((p.X ∪ X0 : Finset (Set ℕ)) : Set (Set ℕ))) ∈ Ecl F := by
    refine ⟨p.X ∪ X0, ?_, rfl⟩
    rw [Finset.coe_union]
    exact Set.union_subset (p.hX.trans Set.subset_union_left) (hX0.trans Set.subset_union_left)
  obtain ⟨E, hEdef⟩ : ∃ E : Set ℕ, E = ⋂₀ ((p.X ∪ X0 : Finset (Set ℕ)) : Set (Set ℕ)) :=
    ⟨_, rfl⟩
  rw [← hEdef] at hE
  have hsum1 : ∀ t ∈ p.blk, t.1 + 1 ≤ ∑ t ∈ p.blk, (t.1 + 1) := fun t ht =>
    Finset.single_le_sum (f := fun t : ℕ × ℕ × Finset ℕ => t.1 + 1) (fun _ _ => Nat.zero_le _) ht
  have hsum2 : ∀ t ∈ p.blk, t.2.1 + 1 ≤ ∑ t ∈ p.blk, (t.2.1 + 1) := fun t ht =>
    Finset.single_le_sum (f := fun t : ℕ × ℕ × Finset ℕ => t.2.1 + 1) (fun _ _ => Nat.zero_le _) ht
  obtain ⟨i, hi⟩ : ∃ i, i = N + ∑ t ∈ p.blk, (t.1 + 1) := ⟨_, rfl⟩
  obtain ⟨M, hM⟩ : ∃ M, M = i + ∑ t ∈ p.blk, (t.2.1 + 1) := ⟨_, rfl⟩
  have hiblk : ∀ t ∈ p.blk, t.1 < i := fun t ht => by
    have := hsum1 t ht
    omega
  have hMblk : ∀ t ∈ p.blk, t.2.1 < M := fun t ht => by
    have := hsum2 t ht
    omega
  obtain ⟨n, hnM, hcardW⟩ := claim2 u hu h1 h2 (Finset.range i) E hE i M
  obtain ⟨W, hWdef⟩ : ∃ W : Set ℕ, W = (E ∩ sqBlk n) \ ⋃ j ∈ Finset.range i, u j := ⟨_, rfl⟩
  rw [← hWdef] at hcardW
  have hWfin : W.Finite := by
    apply (sqBlk_finite n).subset
    intro z hz
    rw [hWdef] at hz
    exact hz.1.2
  have hcardW' : i + 1 ≤ hWfin.toFinset.card := by
    rw [← Set.ncard_eq_toFinset_card W hWfin]
    omega
  obtain ⟨s, hsW, hscard⟩ := Finset.exists_subset_card_eq hcardW'
  have hsW' : ∀ z ∈ s, z ∈ W := fun z hz => (Set.Finite.mem_toFinset hWfin).1 (hsW hz)
  have hsE : ∀ z ∈ s, z ∈ E := fun z hz => by
    have := hsW' z hz
    rw [hWdef] at this
    exact this.1.1
  have hsn : ∀ z ∈ s, z ∈ sqBlk n := fun z hz => by
    have := hsW' z hz
    rw [hWdef] at this
    exact this.1.2
  have hsU : ∀ z ∈ s, ∀ j < i, z ∉ u j := fun z hz j hj hzu => by
    have := hsW' z hz
    rw [hWdef] at this
    exact this.2 (Set.mem_iUnion₂.2 ⟨j, Finset.mem_range.2 hj, hzu⟩)
  have hMi : i ≤ M := by omega
  have hiN : N ≤ i := by omega
  let q : HCond F u :=
    { blk := insert (i, n, s) p.blk
      X := p.X ∪ X0
      hX := by
        rw [Finset.coe_union]
        exact Set.union_subset p.hX hX0
      hfun := by
        intro a ha b hb hab
        rcases Finset.mem_insert.1 ha with rfl | ha <;> rcases Finset.mem_insert.1 hb with rfl | hb
        · rfl
        · exfalso
          have := hiblk b hb
          change i = b.1 at hab
          omega
        · exfalso
          have := hiblk a ha
          change a.1 = i at hab
          omega
        · exact p.hfun a ha b hb hab
      hinj := by
        intro a ha b hb hab
        rcases Finset.mem_insert.1 ha with rfl | ha <;> rcases Finset.mem_insert.1 hb with rfl | hb
        · rfl
        · exfalso
          have := hMblk b hb
          change n = b.2.1 at hab
          omega
        · exfalso
          have := hMblk a ha
          change a.2.1 = n at hab
          omega
        · exact p.hinj a ha b hb hab
      hsub := by
        intro a ha
        rcases Finset.mem_insert.1 ha with rfl | ha
        · intro z hz
          exact hsn z (Finset.mem_coe.1 hz)
        · exact p.hsub a ha
      hcard := by
        intro a ha
        rcases Finset.mem_insert.1 ha with rfl | ha
        · exact hscard
        · exact p.hcard a ha
      hle := by
        intro a ha
        rcases Finset.mem_insert.1 ha with rfl | ha
        · exact le_trans hMi hnM
        · exact p.hle a ha
      havoid := by
        intro a ha
        rcases Finset.mem_insert.1 ha with rfl | ha
        · intro j hj
          have hj' : j < i := hj
          exact Set.disjoint_left.2 fun z hz hzu => hsU z (Finset.mem_coe.1 hz) j hj' hzu
        · exact p.havoid a ha }
  refine ⟨q, ⟨?_, (i, n, s), Finset.mem_insert_self _ _, hiN, ?_⟩, ?_⟩
  · intro x hx
    exact Finset.mem_coe.2 (Finset.mem_union_right _ (Finset.mem_coe.1 hx))
  · intro z hz
    apply Set.mem_sInter.2
    intro x hx
    exact Set.mem_sInter.1 (hEdef ▸ hsE z (Finset.mem_coe.1 hz)) x
      (Finset.mem_coe.2 (Finset.mem_union_right _ (Finset.mem_coe.1 hx)))
  · refine ⟨Finset.subset_insert _ _, Finset.subset_union_left, ?_⟩
    intro t ht htp x hx
    rcases Finset.mem_insert.1 ht with rfl | ht
    · intro z hz
      exact Set.mem_sInter.1 (hEdef ▸ hsE z (Finset.mem_coe.1 hz)) x
        (Finset.mem_coe.2 (Finset.mem_union_left _ (Finset.mem_coe.1 hx)))
    · exact absurd ht htp

/-- The points of the generic filter: the union of all the blocks of its conditions. -/
private def xG {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (G : Set (HCond F u)) : Set ℕ :=
  {z | ∃ p ∈ G, ∃ t ∈ p.blk, z ∈ (t.2.2 : Set ℕ)}

/-- Two conditions of a filter agree on every block index they share. -/
private lemma coherent {F : Set (Set ℕ)} {u : ℕ → Set ℕ} {G : Set (HCond F u)}
    (hG : IsPosetFilter G) {p q : HCond F u} (hp : p ∈ G) (hq : q ∈ G)
    {t t' : ℕ × ℕ × Finset ℕ} (ht : t ∈ p.blk) (ht' : t' ∈ q.blk) (h : t.1 = t'.1) : t = t' := by
  obtain ⟨r, hr, hpr, hqr⟩ := hG.2.1 p hp q hq
  have hpr' : p.blk ⊆ r.blk := hpr.1
  have hqr' : q.blk ⊆ r.blk := hqr.1
  exact r.hfun t (hpr' ht) t' (hqr' ht') h

/-- Every point of the generic set lying in a piece `u m` comes from a block of index at most `m`,
and there are finitely many such blocks. -/
private lemma xG_inter_finite {F : Set (Set ℕ)} {u : ℕ → Set ℕ} {G : Set (HCond F u)}
    (hG : IsPosetFilter G) (m : ℕ) : (xG G ∩ u m).Finite := by
  have hT : ∀ i : ℕ, {t : ℕ × ℕ × Finset ℕ | (∃ p ∈ G, t ∈ p.blk) ∧ t.1 = i}.Subsingleton := by
    rintro i t ⟨⟨p, hp, htp⟩, hti⟩ t' ⟨⟨q, hq, htq⟩, hti'⟩
    exact coherent hG hp hq htp htq (hti.trans hti'.symm)
  have hTfin : {t : ℕ × ℕ × Finset ℕ | (∃ p ∈ G, t ∈ p.blk) ∧ t.1 ≤ m}.Finite := by
    apply Set.Finite.subset (Set.Finite.biUnion (Finset.finite_toSet (Finset.range (m + 1)))
      (fun i _ => (hT i).finite))
    rintro t ⟨h1, h2⟩
    exact Set.mem_iUnion₂.2 ⟨t.1, Finset.mem_range.2 (by omega), h1, rfl⟩
  apply Set.Finite.subset (Set.Finite.biUnion hTfin (fun t _ => Finset.finite_toSet t.2.2))
  rintro z ⟨⟨p, hp, t, ht, hzt⟩, hzu⟩
  have hle : t.1 ≤ m := by
    by_contra hlt
    push Not at hlt
    exact Set.disjoint_left.1 (p.havoid t ht m hlt) (Finset.mem_coe.2 (Finset.mem_coe.1 hzt)) hzu
  exact Set.mem_iUnion₂.2 ⟨t, ⟨⟨p, hp, ht⟩, hle⟩, hzt⟩

/-- The sets `Dset X0 N` meet the generic filter: a finite family of chosen sets with a block inside
their intersection, of large index, can be found, and the block gives points of `xG G` in any
`E ∈ Ecl F`. -/
private lemma xG_sfip {F : Set (Set ℕ)} {u : ℕ → Set ℕ} {G : Set (HCond F u)}
    (hmeet : ∀ (X0 : Finset (Set ℕ)), (X0 : Set (Set ℕ)) ⊆ F → ∀ N, ∃ p ∈ G, p ∈ Dset X0 N)
    (X : Finset (Set ℕ)) (hX : (X : Set (Set ℕ)) ⊆ F ∪ coSparse) (K : ℕ) :
    ∃ z, K < z ∧ z ∈ ⋂₀ (X : Set (Set ℕ)) ∧ z ∈ xG G := by
  let X0 := X.filter (fun x => x ∈ F)
  let C := X.filter (fun x => x ∉ F)
  have hX0 : (X0 : Set (Set ℕ)) ⊆ F := by
    intro x hx
    exact (Finset.mem_filter.1 (Finset.mem_coe.1 hx)).2
  have hC : ∀ c ∈ C, c ∈ coSparse := by
    intro c hc
    have hc' := Finset.mem_filter.1 hc
    exact (hX (Finset.mem_coe.2 hc'.1)).resolve_left hc'.2
  obtain ⟨p, hp, hpD⟩ := hmeet X0 hX0 (K + C.card + 1)
  obtain ⟨_, t, ht, hN, hsub⟩ := hpD
  have hs : ∀ z ∈ t.2.2, z ∈ sqBlk t.2.1 := fun z hz => p.hsub t ht (Finset.mem_coe.2 hz)
  have hcard : C.card < t.2.2.card := by
    rw [p.hcard t ht]
    omega
  obtain ⟨z, hz, hzC⟩ := exists_avoid C hC t.2.1 t.2.2 hs hcard
  refine ⟨z, ?_, ?_, ⟨p, hp, t, ht, Finset.mem_coe.2 hz⟩⟩
  · have h1 := sqrt_le_of_mem_sqBlk (hs z hz)
    have h2 := p.hle t ht
    omega
  · apply Set.mem_sInter.2
    intro x hx
    by_cases hxF : x ∈ F
    · have hxX0 : x ∈ X0 := Finset.mem_filter.2 ⟨Finset.mem_coe.1 hx, hxF⟩
      exact Set.mem_sInter.1 (hsub (Finset.mem_coe.2 hz)) x (Finset.mem_coe.2 hxX0)
    · exact hzC x (Finset.mem_filter.2 ⟨Finset.mem_coe.1 hx, hxF⟩)

/-- For each `E` in `Ecl F` the generic points meet `E` in an infinite set. -/
private lemma ecl_xG_infinite {F : Set (Set ℕ)} {u : ℕ → Set ℕ} {G : Set (HCond F u)}
    (hmeet : ∀ (X0 : Finset (Set ℕ)), (X0 : Set (Set ℕ)) ⊆ F → ∀ N, ∃ p ∈ G, p ∈ Dset X0 N)
    {E : Set ℕ} (hE : E ∈ Ecl F) : (E ∩ xG G).Infinite := by
  obtain ⟨X, hX, rfl⟩ := hE
  apply Set.infinite_of_forall_exists_gt
  intro K
  obtain ⟨z, hzK, hzE, hzG⟩ := xG_sfip hmeet X hX K
  exact ⟨z, ⟨hzE, hzG⟩, hzK⟩

/-- Adding one set with infinite intersections with all the members of `Ecl F` keeps the sfip. -/
private lemma insert_hasSFIP {F : Set (Set ℕ)} (Z : Set ℕ) (hZ : ∀ E ∈ Ecl F, (E ∩ Z).Infinite) :
    HasSFIP (insert Z F ∪ coSparse) := by
  intro G' hG'
  let X := G'.filter (fun x => x ≠ Z)
  have hX : (X : Set (Set ℕ)) ⊆ F ∪ coSparse := by
    intro x hx
    have hx' := Finset.mem_filter.1 (Finset.mem_coe.1 hx)
    have := hG' (Finset.mem_coe.2 hx'.1)
    rw [Set.mem_union, Set.mem_insert_iff] at this
    rcases this with (h | h) | h
    · exact absurd h hx'.2
    · exact Or.inl h
    · exact Or.inr h
  refine Set.Infinite.mono ?_ (hZ _ ⟨X, hX, rfl⟩)
  intro z hz
  apply Set.mem_iInter₂.2
  intro x hx
  by_cases hxZ : x = Z
  · rw [hxZ]
    exact hz.2
  · exact Set.mem_sInter.1 hz.1 x (Finset.mem_coe.2 (Finset.mem_filter.2 ⟨hx, hxZ⟩))

private lemma inv_insert {F : Set (Set ℕ)} (hF : Inv F) (Z : Set ℕ)
    (hZ : ∀ E ∈ Ecl F, (E ∩ Z).Infinite) : Inv (insert Z F) := by
  refine ⟨insert_hasSFIP Z hZ, fun s hs => Set.mem_insert_of_mem _ (hF.2.1 s hs), ?_⟩
  exact (Cardinal.mk_insert_le).trans_lt
    (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hF.2.2
      (Cardinal.one_lt_aleph0.trans_le Cardinal.aleph0_le_continuum))

/-- MA(σ-centred) yields a generic filter for the dense sets `Dset X0 N`, for finite `X0 ⊆ F`. -/
private lemma ma_generic {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (hu : IsIndexedPartition u)
    (h1 : ∀ j, ∃ E ∈ Ecl F, (E ∩ u j).Finite) (h2 : ∀ E ∈ Ecl F, ∃ j, (E ∩ u j).Infinite)
    (hF : Inv F) (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    ∃ G : Set (HCond F u), IsPosetFilter G ∧
      ∀ (X0 : Finset (Set ℕ)), (X0 : Set (Set ℕ)) ⊆ F → ∀ N, ∃ p ∈ G, p ∈ Dset X0 N := by
  have hFinf : F.Infinite := by
    apply Set.infinite_of_injective_forall_mem (f := fun n : ℕ => ({n}ᶜ : Set ℕ))
    · intro a b h
      simpa using h
    · intro n
      apply hF.2.1
      rw [compl_compl]
      exact Set.finite_singleton n
  have : Infinite F := hFinf.to_subtype
  have hfinite_card : Cardinal.mk (Finset F) = Cardinal.mk F := Cardinal.mk_finset_of_infinite F
  let emb := Function.Embedding.subtype (fun x => x ∈ F)
  let D : Set (Set (HCond F u)) :=
    Set.range (fun a : Finset F × ℕ => Dset (a.1.map emb) a.2)
  have hsub : ∀ S : Finset F, (S.map emb : Set (Set ℕ)) ⊆ F := by
    intro S x hx
    obtain ⟨y, _, rfl⟩ := Finset.mem_map.1 (Finset.mem_coe.1 hx)
    exact y.2
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro d ⟨a, rfl⟩
    exact ⟨dset_upper _ _, fun p => dset_cofinal hu h1 h2 _ (hsub a.1) a.2 p⟩
  have hcardD : Cardinal.mk D < Cardinal.continuum.{0} := by
    have hle : Cardinal.mk D ≤ Cardinal.mk (Finset F × ℕ) := Cardinal.mk_range_le
    have hprod : Cardinal.mk (Finset F × ℕ) = Cardinal.mk F * Cardinal.aleph0 := by
      rw [Cardinal.mk_prod, Cardinal.mk_nat, hfinite_card, Cardinal.lift_id, Cardinal.lift_id]
    calc Cardinal.mk D ≤ Cardinal.mk (Finset F × ℕ) := hle
      _ = Cardinal.mk F * Cardinal.aleph0 := hprod
      _ < Cardinal.continuum.{0} :=
        Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum hF.2.2 Cardinal.aleph0_lt_continuum
  obtain ⟨G, hG⟩ := hMA (HCond F u) (hcond_sigmaCentred F u) D hD hcardD
  refine ⟨G, hG.1, fun X0 hX0 N => ?_⟩
  have hmem : Dset X0 N ∈ D := by
    refine ⟨(X0.subtype (fun x => x ∈ F), N), ?_⟩
    have hmap : (X0.subtype (fun x => x ∈ F)).map emb = X0 := by
      rw [Finset.subtype_map, Finset.filter_true_of_mem (fun x hx => hX0 (Finset.mem_coe.2 hx))]
    show Dset ((X0.subtype (fun x => x ∈ F)).map emb) N = Dset X0 N
    rw [hmap]
  obtain ⟨p, hpG, hpD⟩ := hG.2 (Dset X0 N) hmem
  exact ⟨p, hpG, hpD⟩

/-- The step of the construction: one new set, either a piece of `u` or a generic set, which keeps the
invariant and handles the partition `u`. -/
private lemma step_exists {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (hu : IsIndexedPartition u) (hF : Inv F)
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    ∃ x : Set ℕ, Inv (insert x F) ∧
      ((∃ n, u n ∈ insert x F) ∨ ∃ y ∈ insert x F, ∀ n, (y ∩ u n).Finite) := by
  by_cases hc1 : ∃ j, ∀ E ∈ Ecl F, (E ∩ u j).Infinite
  · obtain ⟨j, hj⟩ := hc1
    exact ⟨u j, inv_insert hF (u j) (fun E hE => hj E hE), Or.inl ⟨j, Set.mem_insert _ _⟩⟩
  by_cases hc2 : ∃ E0 ∈ Ecl F, ∀ j, (E0 ∩ u j).Finite
  · obtain ⟨E0, hE0, hfin⟩ := hc2
    exact ⟨E0, inv_insert hF E0 (fun E hE => infinite_of_ecl hF.1 (ecl_inter hE hE0)),
      Or.inr ⟨E0, Set.mem_insert _ _, hfin⟩⟩
  have h1 : ∀ j, ∃ E ∈ Ecl F, (E ∩ u j).Finite := by
    intro j
    by_contra hcon
    push Not at hcon
    exact hc1 ⟨j, fun E hE => hcon E hE⟩
  have h2 : ∀ E ∈ Ecl F, ∃ j, (E ∩ u j).Infinite := by
    intro E hE
    by_contra hcon
    push Not at hcon
    exact hc2 ⟨E, hE, fun j => hcon j⟩
  obtain ⟨G, hGP, hmeet⟩ := ma_generic hu h1 h2 hF hMA
  exact ⟨xG G, inv_insert hF (xG G) (fun E hE => ecl_xG_infinite hmeet hE),
    Or.inr ⟨xG G, Set.mem_insert _ _, fun n => xG_inter_finite hGP n⟩⟩

/-- The Fréchet filter: the sets with finite complement. -/
private def F0 : Set (Set ℕ) := {s | sᶜ.Finite}

/-- The Fréchet filter together with the complements of sparse sets has the sfip. -/
private lemma hasSFIP_base : HasSFIP (F0 ∪ coSparse) := by
  intro G hG
  let G0 := G.filter (fun x => x ∈ F0)
  let C := G.filter (fun x => x ∉ F0)
  have hC : ∀ c ∈ C, c ∈ coSparse := fun c hc =>
    (hG (Finset.mem_coe.2 (Finset.mem_filter.1 hc).1)).resolve_left (Finset.mem_filter.1 hc).2
  have hM : (⋃ x ∈ G0, xᶜ).Finite :=
    Set.Finite.biUnion (Finset.finite_toSet G0)
      (fun x hx => (Finset.mem_filter.1 hx).2)
  obtain ⟨B, hB⟩ := hM.bddAbove
  apply Set.infinite_of_forall_exists_gt
  intro K
  let N := B + K + C.card + 2
  let s : Finset ℕ := (Finset.range (C.card + 1)).image (fun j => N * N + j)
  have hs_card : s.card = C.card + 1 := by
    rw [Finset.card_image_of_injective _ (fun a b h => by simpa using h), Finset.card_range]
  have hs_block : ∀ z ∈ s, z ∈ sqBlk N := by
    intro z hz
    obtain ⟨j, hj, hzj⟩ := Finset.mem_image.1 hz
    rw [Finset.mem_range] at hj
    rw [← hzj, mem_sqBlk]
    exact Nat.sqrt_add_eq N (by omega)
  obtain ⟨z, hz, hzC⟩ := exists_avoid C hC N s hs_block (by omega)
  obtain ⟨j, _, hzj⟩ := Finset.mem_image.1 hz
  have hNN : N ≤ N * N := Nat.le_mul_self N
  have hzbig : N ≤ z := by omega
  refine ⟨z, ?_, by omega⟩
  apply Set.mem_iInter₂.2
  intro x hx
  by_cases hxF : x ∈ F0
  · show z ∈ x
    by_contra hzx
    have hmem : z ∈ ⋃ y ∈ G0, yᶜ := Set.mem_biUnion (Finset.mem_filter.2 ⟨hx, hxF⟩) hzx
    have := hB hmem
    omega
  · exact hzC x (Finset.mem_filter.2 ⟨hx, hxF⟩)

private lemma F0_countable : F0.Countable := by
  have hc : F0 ⊆ Set.range (fun S : Finset ℕ => ((S : Set ℕ))ᶜ) := by
    intro s hs
    have hfin : sᶜ.Finite := hs
    refine ⟨hfin.toFinset, ?_⟩
    simp only [Set.Finite.coe_toFinset, compl_compl]
  exact (Set.countable_range _).mono hc

/-- The Fréchet filter has fewer than continuum many members. -/
private lemma inv_F0 : Inv F0 :=
  ⟨hasSFIP_base, fun _ hs => hs,
    lt_of_le_of_lt (Cardinal.mk_le_aleph0_iff.2 F0_countable) Cardinal.aleph0_lt_continuum⟩

/-- The sfip passes to the union of a chain of families. -/
private lemma hasSFIP_chain {S : Ordinal.{0} → Set (Set ℕ)} (hmono : ∀ b c, b ≤ c → S b ⊆ S c)
    {a : Ordinal.{0}} (ha : 0 < a) (hS : ∀ b < a, HasSFIP (S b ∪ coSparse)) :
    HasSFIP ((⋃ b : Set.Iio a, S b.1) ∪ coSparse) := by
  have key : ∀ G' : Finset (Set ℕ), (G' : Set (Set ℕ)) ⊆ (⋃ b : Set.Iio a, S b.1) ∪ coSparse →
      ∃ β < a, (G' : Set (Set ℕ)) ⊆ S β ∪ coSparse := by
    intro G'
    induction G' using Finset.induction_on with
    | empty => intro _; exact ⟨0, ha, by simp⟩
    | @insert g G' hg ih =>
      intro hsub
      have hsub' : (G' : Set (Set ℕ)) ⊆ (⋃ b : Set.Iio a, S b.1) ∪ coSparse := fun x hx =>
        hsub (Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_coe.1 hx)))
      obtain ⟨β, hβ, hβs⟩ := ih hsub'
      have hgmem := hsub (Finset.mem_coe.2 (Finset.mem_insert_self g G'))
      rcases hgmem with hg1 | hg2
      · obtain ⟨⟨γ, hγ⟩, hgγ⟩ := Set.mem_iUnion.1 hg1
        refine ⟨max β γ, max_lt hβ hγ, ?_⟩
        intro x hx
        rw [Finset.coe_insert, Set.mem_insert_iff] at hx
        rcases hx with rfl | hx
        · exact Or.inl (hmono γ _ (le_max_right _ _) hgγ)
        · rcases hβs hx with h | h
          · exact Or.inl (hmono β _ (le_max_left _ _) h)
          · exact Or.inr h
      · refine ⟨β, hβ, ?_⟩
        intro x hx
        rw [Finset.coe_insert, Set.mem_insert_iff] at hx
        rcases hx with rfl | hx
        · exact Or.inr hg2
        · exact hβs hx
  intro G hG
  obtain ⟨β, hβ, hβs⟩ := key G hG
  exact hS β hβ G hβs

/-- One step of the construction, as a function of the partition handled at that step. -/
private noncomputable def stepFam (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (T : {u : ℕ → Set ℕ // IsIndexedPartition u}) (F : Set (Set ℕ)) : Set (Set ℕ) :=
  if h : Inv F then insert (Classical.choose (step_exists T.2 h hMA)) F else F

private lemma stepFam_spec (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (T : {u : ℕ → Set ℕ // IsIndexedPartition u}) {F : Set (Set ℕ)} (hF : Inv F) :
    Inv (stepFam hMA T F) ∧
      ((∃ n, T.1 n ∈ stepFam hMA T F) ∨ ∃ y ∈ stepFam hMA T F, ∀ n, (y ∩ T.1 n).Finite) ∧
      F ⊆ stepFam hMA T F := by
  have hspec := Classical.choose_spec (step_exists T.2 hF hMA)
  have heq : stepFam hMA T F = insert (Classical.choose (step_exists T.2 hF hMA)) F := by
    unfold stepFam
    simp only [hF, dite_true]
  rw [heq]
  exact ⟨hspec.1, hspec.2, Set.subset_insert _ _⟩

private lemma stepFam_card (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (T : {u : ℕ → Set ℕ // IsIndexedPartition u}) (F : Set (Set ℕ)) :
    Cardinal.mk (stepFam hMA T F) ≤ Cardinal.mk F + 1 := by
  unfold stepFam
  split_ifs
  · exact Cardinal.mk_insert_le
  · exact le_self_add

/-- Every indexed partition is handled at some stage below the continuum. -/
private lemma exists_enum : ∃ τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u},
    ∀ T : {u : ℕ → Set ℕ // IsIndexedPartition u},
      ∃ β < Cardinal.continuum.{0}.ord, τ β = T := by
  let Pi := {u : ℕ → Set ℕ // IsIndexedPartition u}
  have hPi : Cardinal.mk Pi ≤ Cardinal.continuum.{0} := by
    have h1 : Cardinal.mk Pi ≤ Cardinal.mk (ℕ → Set ℕ) :=
      Cardinal.mk_le_of_injective Subtype.val_injective
    have h2 : Cardinal.mk (ℕ → Set ℕ) = Cardinal.continuum.{0} := by
      rw [Cardinal.mk_arrow, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0, Cardinal.continuum_power_aleph0]
    exact h1.trans h2.le
  have hle : Cardinal.lift.{1} (Cardinal.mk Pi) ≤
      Cardinal.lift.{0} (Cardinal.mk (Set.Iio (Cardinal.continuum.{0}.ord))) := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord, Cardinal.lift_lift]
    exact Cardinal.lift_le.2 hPi
  obtain ⟨f⟩ := Cardinal.lift_mk_le'.1 hle
  have hne : Nonempty Pi := ⟨⟨sqBlk, sqBlk_isIndexedPartition⟩⟩
  refine ⟨fun β => Function.invFun
    (fun T : Pi => ((f T : Set.Iio (Cardinal.continuum.{0}.ord)) : Ordinal.{0})) β, ?_⟩
  intro T
  have hinj : Function.Injective
      (fun T : Pi => ((f T : Set.Iio (Cardinal.continuum.{0}.ord)) : Ordinal.{0})) := by
    intro a b hab
    exact f.injective (Subtype.ext hab)
  refine ⟨((f T : Set.Iio (Cardinal.continuum.{0}.ord)) : Ordinal.{0}), (f T).2, ?_⟩
  exact Function.leftInverse_invFun hinj T

/-- The stages of the construction, indexed by ordinals: at a successor the next partition is
handled, at a limit the union of the earlier stages is taken. -/
private noncomputable def Fseq (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) (o : Ordinal.{0}) : Set (Set ℕ) :=
  Ordinal.limitRecOn (motive := fun _ => Set (Set ℕ)) o F0
    (fun b F => stepFam hMA (τ b) F)
    (fun a _ rec => ⋃ b : Set.Iio a, rec b.1 b.2)

private lemma Fseq_zero (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) : Fseq hMA τ 0 = F0 := by
  unfold Fseq
  rw [Ordinal.limitRecOn_zero]

private lemma Fseq_succ (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) (o : Ordinal.{0}) :
    Fseq hMA τ (o + 1) = stepFam hMA (τ o) (Fseq hMA τ o) := by
  unfold Fseq
  rw [Ordinal.limitRecOn_add_one]

private lemma Fseq_limit (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) {a : Ordinal.{0}}
    (ha : Order.IsSuccLimit a) : Fseq hMA τ a = ⋃ b : Set.Iio a, Fseq hMA τ b.1 := by
  unfold Fseq
  rw [Ordinal.limitRecOn_limit _ _ _ _ ha]

private lemma stepFam_supset (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (T : {u : ℕ → Set ℕ // IsIndexedPartition u}) (F : Set (Set ℕ)) : F ⊆ stepFam hMA T F := by
  unfold stepFam
  split_ifs
  · exact Set.subset_insert _ _
  · exact subset_rfl

/-- The stages increase. -/
private lemma Fseq_mono (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) (β : Ordinal.{0}) :
    ∀ γ : Ordinal.{0}, β ≤ γ → Fseq hMA τ β ⊆ Fseq hMA τ γ := by
  intro γ
  induction γ using Ordinal.limitRecOn with
  | zero =>
    intro h
    have hb : β = 0 := by simpa using h
    rw [hb]
  | add_one c ih =>
    intro h
    rcases lt_or_eq_of_le h with h' | h'
    · have hc : β ≤ c := Order.le_of_lt_succ (by rwa [Order.succ_eq_add_one])
      rw [Fseq_succ]
      exact (ih hc).trans (stepFam_supset hMA (τ c) (Fseq hMA τ c))
    · rw [h']
  | limit a ha ih =>
    intro h
    rcases lt_or_eq_of_le h with h' | h'
    · rw [Fseq_limit hMA τ ha]
      exact Set.subset_iUnion (fun b : Set.Iio a => Fseq hMA τ b.1) ⟨β, h'⟩
    · rw [h']

/-- The cardinality of a union of stages below a limit is bounded by the cardinal of the index. -/
private lemma card_iUnion_Iio (a : Ordinal.{0}) (S : Ordinal.{0} → Set (Set ℕ))
    (h : ∀ b < a, Cardinal.mk (S b) ≤ b.card + Cardinal.aleph0) :
    Cardinal.mk (⋃ b : Set.Iio a, S b.1) ≤ a.card + Cardinal.aleph0 := by
  have hK : Cardinal.aleph0 ≤ a.card + Cardinal.aleph0 := le_add_left le_rfl
  have hIio : Cardinal.lift.{0} (Cardinal.mk (Set.Iio a)) ≤
      Cardinal.lift.{1} (a.card + Cardinal.aleph0) := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.lift_lift]
    exact Cardinal.lift_le.2 le_self_add
  have hS : ∀ b : Set.Iio a, Cardinal.lift.{1} (Cardinal.mk (S b.1)) ≤
      Cardinal.lift.{1} (a.card + Cardinal.aleph0) := fun b => by
    have hba : b.1 < a := Set.mem_Iio.1 b.2
    have hcard : b.1.card ≤ a.card := Ordinal.card_le_card hba.le
    have hsum : b.1.card + Cardinal.aleph0 ≤ a.card + Cardinal.aleph0 := by gcongr
    exact Cardinal.lift_le.2 ((h b.1 hba).trans hsum)
  have hsup : (⨆ i : Set.Iio a, Cardinal.lift.{1} (Cardinal.mk (S i.1))) ≤
      Cardinal.lift.{1} (a.card + Cardinal.aleph0) := ciSup_le' hS
  have hmain := Cardinal.mk_iUnion_le_lift (fun b : Set.Iio a => S b.1)
  have hlift : Cardinal.lift.{1} Cardinal.aleph0 ≤ Cardinal.lift.{1} (a.card + Cardinal.aleph0) :=
    Cardinal.lift_le.2 hK
  rw [Cardinal.lift_aleph0] at hlift
  have hfinal : Cardinal.lift.{1} (Cardinal.mk (⋃ b : Set.Iio a, S b.1)) ≤
      Cardinal.lift.{1} (a.card + Cardinal.aleph0) := by
    calc Cardinal.lift.{1} (Cardinal.mk (⋃ b : Set.Iio a, S b.1))
        ≤ Cardinal.lift.{0} (Cardinal.mk (Set.Iio a)) * ⨆ i : Set.Iio a,
            Cardinal.lift.{1} (Cardinal.mk (S i.1)) := hmain
      _ ≤ Cardinal.lift.{1} (a.card + Cardinal.aleph0) *
            Cardinal.lift.{1} (a.card + Cardinal.aleph0) := mul_le_mul' hIio hsup
      _ = Cardinal.lift.{1} (a.card + Cardinal.aleph0) := Cardinal.mul_eq_self hlift
  exact Cardinal.lift_le.1 hfinal

/-- The stages have cardinality at most the cardinal of the ordinal plus `ℵ₀`. -/
private lemma Fseq_card (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) (o : Ordinal.{0}) :
    Cardinal.mk (Fseq hMA τ o) ≤ o.card + Cardinal.aleph0 := by
  induction o using Ordinal.limitRecOn with
  | zero =>
    rw [Fseq_zero, Ordinal.card_zero, zero_add]
    exact Cardinal.mk_le_aleph0_iff.2 F0_countable
  | add_one c ih =>
    rw [Fseq_succ, Ordinal.card_add_one]
    calc Cardinal.mk (stepFam hMA (τ c) (Fseq hMA τ c))
        ≤ Cardinal.mk (Fseq hMA τ c) + 1 := stepFam_card hMA (τ c) (Fseq hMA τ c)
      _ ≤ (c.card + Cardinal.aleph0) + 1 := add_le_add ih le_rfl
      _ = c.card + Cardinal.aleph0 := by rw [add_assoc, Cardinal.add_one_eq le_rfl]
      _ ≤ (c.card + 1) + Cardinal.aleph0 := add_le_add le_self_add le_rfl
  | limit a ha ih =>
    rw [Fseq_limit hMA τ ha]
    exact card_iUnion_Iio a (Fseq hMA τ) (fun b hb => ih b hb)

/-- Every stage below the continuum satisfies the invariant. -/
private lemma Fseq_inv (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) (o : Ordinal.{0}) :
    o < Cardinal.continuum.{0}.ord → Inv (Fseq hMA τ o) := by
  induction o using Ordinal.limitRecOn with
  | zero =>
    intro _
    rw [Fseq_zero]
    exact inv_F0
  | add_one c ih =>
    intro hlt
    rw [Fseq_succ]
    exact (stepFam_spec hMA (τ c) (ih (lt_trans (lt_add_one c) hlt))).1
  | limit a ha ih =>
    intro hlt
    rw [Fseq_limit hMA τ ha]
    have hpos : 0 < a := ha.pos
    have hS : ∀ b < a, HasSFIP (Fseq hMA τ b ∪ coSparse) := fun b hb =>
      (ih b hb (lt_trans hb hlt)).1
    refine ⟨hasSFIP_chain (fun b c hbc => Fseq_mono hMA τ b c hbc) hpos hS, ?_, ?_⟩
    · intro s hs
      refine Set.mem_iUnion.2 ⟨⟨0, hpos⟩, ?_⟩
      show s ∈ Fseq hMA τ 0
      rw [Fseq_zero]
      exact hs
    · exact lt_of_le_of_lt (card_iUnion_Iio a (Fseq hMA τ) (fun b _ => Fseq_card hMA τ b))
        (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum (Cardinal.lt_ord.1 hlt)
          Cardinal.aleph0_lt_continuum)

/-- Halbeisen 14.8. Assuming MA(σ-centred), there is an ultrafilter `U` on ω with every member infinite,
which is a P-point and is not a Q-point. -/
theorem exists_ppoint_not_qpoint_ultrafilter
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    ∃ U : Ultrafilter ℕ, (∀ x ∈ U, x ∈ infSubsets (Set.univ : Set ℕ)) ∧
      IsPPointUltrafilter U ∧ ¬ IsQPointUltrafilter U := by
  obtain ⟨τ, hτ⟩ := exists_enum
  have hord : Order.IsSuccLimit (Cardinal.continuum.{0}.ord) :=
    Cardinal.isSuccLimit_ord Cardinal.aleph0_le_continuum
  have hpos : 0 < Cardinal.continuum.{0}.ord := hord.pos
  let FF : Set (Set ℕ) := ⋃ b : Set.Iio (Cardinal.continuum.{0}.ord), Fseq hMA τ b.1
  have hFFinv : HasSFIP (FF ∪ coSparse) :=
    hasSFIP_chain (fun b c hbc => Fseq_mono hMA τ b c hbc) hpos
      (fun b hb => (Fseq_inv hMA τ b hb).1)
  have hF0FF : ∀ s : Set ℕ, sᶜ.Finite → s ∈ FF := fun s hs =>
    Set.mem_iUnion.2 ⟨⟨0, hpos⟩, by
      show s ∈ Fseq hMA τ 0
      rw [Fseq_zero]
      exact hs⟩
  have hsuccFF : ∀ β, β < Cardinal.continuum.{0}.ord → Fseq hMA τ (β + 1) ⊆ FF := by
    intro β hβ x hx
    have hlt : β + 1 < Cardinal.continuum.{0}.ord := by
      rw [← Order.succ_eq_add_one]
      exact hord.succ_lt hβ
    exact Set.mem_iUnion.2 ⟨⟨β + 1, hlt⟩, hx⟩
  have hcond : ∀ T : Finset (Set ℕ), (T : Set (Set ℕ)) ⊆ FF ∪ coSparse →
      (⋂₀ (T : Set (Set ℕ))).Nonempty := by
    intro T hT
    have e : ⋂₀ (T : Set (Set ℕ)) = ⋂ x ∈ T, x := by
      ext z
      simp
    rw [e]
    exact (hFFinv T hT).nonempty
  obtain ⟨U, hU⟩ := Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty (FF ∪ coSparse) hcond
  have hmem : ∀ s ∈ FF ∪ coSparse, s ∈ U := fun s hs => hU hs
  have hnoempty : ∀ A B : Set ℕ, A ∈ U → B ∈ U → (A ∩ B).Nonempty := by
    intro A B hA hB
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    have h0 : (∅ : Set ℕ) ∈ U := by
      rw [← h]
      exact Filter.inter_mem hA hB
    exact (inferInstance : (U : Filter ℕ).NeBot).ne' (Filter.empty_mem_iff_bot.1 h0)
  have hfree : IsFreeUltrafilter U := by
    unfold IsFreeUltrafilter
    rw [isFreeFilter_iff]
    refine ⟨fun x hx => ?_, fun s hs => hmem s (Or.inl (hF0FF s hs))⟩
    by_contra hfin
    have hxc : xᶜ ∈ U := hmem xᶜ (Or.inl (hF0FF xᶜ (by
      rw [compl_compl]
      exact Set.not_infinite.1 hfin)))
    obtain ⟨z, hz⟩ := hnoempty x xᶜ hx hxc
    exact hz.2 hz.1
  have hinf : ∀ x ∈ U, x ∈ infSubsets (Set.univ : Set ℕ) := by
    intro x hx
    rw [mem_infSubsets_nat]
    exact ⟨Set.subset_univ x, ((isFreeFilter_iff (U : Filter ℕ)).1 hfree).1 x hx⟩
  have hPpt : IsPPointUltrafilter U := by
    refine ⟨hfree, fun u hu => ?_⟩
    obtain ⟨β, hβ, hτβ⟩ := hτ ⟨u, hu⟩
    have hu' : (τ β).1 = u := congrArg Subtype.val hτβ
    have hβF := Fseq_inv hMA τ β hβ
    have hwit := (stepFam_spec hMA (τ β) hβF).2.1
    rw [hu'] at hwit
    rw [← Fseq_succ hMA τ β] at hwit
    rcases hwit with ⟨n, hn⟩ | ⟨y, hy, hyfin⟩
    · have hnU : u n ∈ U := hmem _ (Or.inl (hsuccFF β hβ hn))
      refine Or.inl ⟨n, hnU, fun m hm => ?_⟩
      by_contra hne
      obtain ⟨z, hz⟩ := hnoempty (u m) (u n) hm hnU
      have hz' : z ∈ u m ∩ u n := hz
      rw [hu.2 m n hne] at hz'
      simp at hz'
    · exact Or.inr ⟨y, hmem _ (Or.inl (hsuccFF β hβ hy)), hyfin⟩
  have hnotQ : ¬ IsQPointUltrafilter U := by
    rintro ⟨-, hQ⟩
    obtain ⟨x, hxU, hxsub⟩ := hQ sqBlk sqBlk_isIndexedPartition sqBlk_finite
    have hc : xᶜ ∈ U := hmem _ (Or.inr ⟨x, hxsub, rfl⟩)
    obtain ⟨z, hz⟩ := hnoempty x xᶜ hxU hc
    exact hz.2 hz.1
  exact ⟨U, hinf, hPpt, hnotQ⟩

end Halbeisen
