/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.partition_no_complements: three infinite partitions of ω without complements

The item gives an explicit triple of infinite partitions `X, Y, Z` of `ω`, from the blocks of the residues
modulo three, and observes that each pairwise join is the partition into singletons while each pairwise
meet is the trivial partition `{ω}`. This shows that partitions, unlike subsets of `ω`, need not have a
complement in the sense of the Boolean algebra. The Lean statements are about the three named partitions
`partitionNoComplementsX`, `partitionNoComplementsY` and `partitionNoComplementsZ` (local definitions of
this file), and the book's joins and meets are rendered by the glossary predicates `IsPartitionJoin` and
`IsPartitionMeet`, which state the characterising properties of the named partition rather than asserting
its existence and uniqueness. The existential form of the claim is witnessed by a different triple, the fibre
partitions of the row, the column and the exclusive or of a point under the pairing of `ω` with `ω × ω`,
because the named triple fails the meet clauses (an erratum of the book: the partition into consecutive
triples is a common coarsening of each two of them that is not coarser than `{ω}`, as the theorems `partitionNoComplementsXY_not_isPartitionMeet` and its two
companions record). The singleton partition and the trivial partition are the local definitions
`singletonPartition` and `wholePartition`. Every block of the three partitions is nonempty, and the blocks
of each partition are pairwise disjoint and cover `ω`, so membership in `omegaInfPartitions` is the book's
standing condition for `X, Y, Z ∈ (ω)^ω`. The book's remark that one can also find such partitions with all
blocks infinite is a separate exercise and is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- The first partition of Halbeisen 12.S.partition_no_complements: the pairs `{3i, 3i+1}` together with the
singletons `{3i+2}`, for `i ∈ ω`. -/
def partitionNoComplementsX : Set (Set ℕ) :=
  Set.range (fun i : ℕ => ({3 * i, 3 * i + 1} : Set ℕ)) ∪ Set.range (fun i : ℕ => ({3 * i + 2} : Set ℕ))

-- LOCAL DEF
/-- The second partition of Halbeisen 12.S.partition_no_complements: the pairs `{3i+1, 3i+2}` together with
the singletons `{3i}`, for `i ∈ ω`. -/
def partitionNoComplementsY : Set (Set ℕ) :=
  Set.range (fun i : ℕ => ({3 * i + 1, 3 * i + 2} : Set ℕ)) ∪ Set.range (fun i : ℕ => ({3 * i} : Set ℕ))

-- LOCAL DEF
/-- The third partition of Halbeisen 12.S.partition_no_complements: the pairs `{3i, 3i+2}` together with the
singletons `{3i+1}`, for `i ∈ ω`. -/
def partitionNoComplementsZ : Set (Set ℕ) :=
  Set.range (fun i : ℕ => ({3 * i, 3 * i + 2} : Set ℕ)) ∪ Set.range (fun i : ℕ => ({3 * i + 1} : Set ℕ))

-- LOCAL DEF
/-- The partition of `ω` into singletons, the book's `{{n} : n ∈ ω}`. -/
def singletonPartition : Set (Set ℕ) :=
  Set.range fun n : ℕ => ({n} : Set ℕ)

-- LOCAL DEF
/-- The trivial partition of `ω` with the single block `ω`, the book's `{ω}`. -/
def wholePartition : Set (Set ℕ) :=
  {Set.univ}

/-! ### Helper lemmas -/

/-- The partition of `ω` built from the pairs `{3i+a, 3i+b}` and the singletons `{3i+c}`, for residues
`a`, `b`, `c` below `3`. The three named partitions are instances of it. -/
private def famPairSingle (a b c : ℕ) : Set (Set ℕ) :=
  Set.range (fun i : ℕ => ({3 * i + a, 3 * i + b} : Set ℕ)) ∪ Set.range (fun i : ℕ => ({3 * i + c} : Set ℕ))

private lemma famPairSingle_mem (a b c : ℕ) (ha : a < 3) (hb : b < 3) (hc : c < 3)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : famPairSingle a b c ∈ omegaInfPartitions := by
  have hne : ∀ p ∈ famPairSingle a b c, p.Nonempty := by
    rintro p (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · exact ⟨3 * i + a, by simp⟩
    · exact ⟨3 * i + c, by simp⟩
  have hdisj : ∀ p ∈ famPairSingle a b c, ∀ q ∈ famPairSingle a b c, p ≠ q → Disjoint p q := by
    rintro p (⟨i, rfl⟩ | ⟨i, rfl⟩) q (⟨j, rfl⟩ | ⟨j, rfl⟩) hpq
    · by_cases hij : i = j
      · subst hij; exact absurd rfl hpq
      · rw [Set.disjoint_left]; intro x hx hy
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy; omega
    · rw [Set.disjoint_left]; intro x hx hy
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy; omega
    · rw [Set.disjoint_left]; intro x hx hy
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy; omega
    · by_cases hij : i = j
      · subst hij; exact absurd rfl hpq
      · rw [Set.disjoint_left]; intro x hx hy
        simp only [Set.mem_singleton_iff] at hx hy; omega
  have hcover : ⋃₀ famPairSingle a b c = Set.univ := by
    rw [Set.eq_univ_iff_forall]
    intro n
    rcases (by omega : n % 3 = a ∨ n % 3 = b ∨ n % 3 = c) with h | h | h
    · exact Set.mem_sUnion.mpr ⟨{3 * (n / 3) + a, 3 * (n / 3) + b},
        Set.mem_union_left _ ⟨n / 3, rfl⟩, by simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega⟩
    · exact Set.mem_sUnion.mpr ⟨{3 * (n / 3) + a, 3 * (n / 3) + b},
        Set.mem_union_left _ ⟨n / 3, rfl⟩, by simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega⟩
    · exact Set.mem_sUnion.mpr ⟨{3 * (n / 3) + c},
        Set.mem_union_right _ ⟨n / 3, rfl⟩, by simp only [Set.mem_singleton_iff]; omega⟩
  have hinf : (famPairSingle a b c).Infinite := by
    refine Set.Infinite.mono Set.subset_union_right ?_
    refine Set.infinite_range_of_injective ?_
    intro i j h
    have h' : ({3 * i + c} : Set ℕ) = {3 * j + c} := h
    have := Set.singleton_eq_singleton_iff.mp h'
    omega
  rw [omegaInfPartitions, Set.mem_ofPred_eq]
  unfold IsPartitionOf IsPartition
  refine ⟨⟨⟨fun h => ?_, hdisj⟩, hcover⟩, hinf⟩
  obtain ⟨x, hx⟩ := hne ∅ h
  simp at hx

private lemma mem_X_pair (i : ℕ) : ({3 * i, 3 * i + 1} : Set ℕ) ∈ partitionNoComplementsX :=
  Set.mem_union_left _ (Set.mem_range_self i)
private lemma mem_X_single (i : ℕ) : ({3 * i + 2} : Set ℕ) ∈ partitionNoComplementsX :=
  Set.mem_union_right _ (Set.mem_range_self i)
private lemma mem_Y_pair (i : ℕ) : ({3 * i + 1, 3 * i + 2} : Set ℕ) ∈ partitionNoComplementsY :=
  Set.mem_union_left _ (Set.mem_range_self i)
private lemma mem_Y_single (i : ℕ) : ({3 * i} : Set ℕ) ∈ partitionNoComplementsY :=
  Set.mem_union_right _ (Set.mem_range_self i)
private lemma mem_Z_pair (i : ℕ) : ({3 * i, 3 * i + 2} : Set ℕ) ∈ partitionNoComplementsZ :=
  Set.mem_union_left _ (Set.mem_range_self i)
private lemma mem_Z_single (i : ℕ) : ({3 * i + 1} : Set ℕ) ∈ partitionNoComplementsZ :=
  Set.mem_union_right _ (Set.mem_range_self i)

private lemma singletonPartition_isPartition : IsPartition singletonPartition := by
  unfold IsPartition singletonPartition
  refine ⟨?_, ?_⟩
  · rintro ⟨n, hn⟩
    exact (Set.singleton_nonempty n).ne_empty hn
  · rintro p ⟨m, rfl⟩ q ⟨n, rfl⟩ hpq
    by_cases hmn : m = n
    · subst hmn
      exact absurd rfl hpq
    · exact Set.disjoint_singleton.mpr hmn

private lemma singletonPartition_dom : partitionDom singletonPartition = Set.univ :=
  Set.eq_univ_iff_forall.mpr fun x => Set.mem_sUnion.mpr ⟨{x}, ⟨x, rfl⟩, Set.mem_singleton x⟩

private lemma coarser_singletons {P : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P) :
    IsCoarserThan P singletonPartition := by
  have hPd : partitionDom P = Set.univ := hP.2
  intro p hp
  refine ⟨(fun n : ℕ => ({n} : Set ℕ)) '' p, ?_, ?_⟩
  · rintro q ⟨n, -, rfl⟩
    exact ⟨n, rfl⟩
  · rw [singletonPartition_dom, hPd]
    ext x
    constructor
    · intro hx
      exact Set.mem_sUnion.mpr ⟨{x} ∩ Set.univ,
        Set.mem_image_of_mem (fun q : Set ℕ => q ∩ Set.univ)
          (Set.mem_image_of_mem (fun n : ℕ => ({n} : Set ℕ)) hx.1),
        ⟨Set.mem_singleton x, Set.mem_univ x⟩⟩
    · intro hx
      obtain ⟨t, ⟨q, hq, rfl⟩, hxt⟩ := Set.mem_sUnion.mp hx
      obtain ⟨m, hmp, rfl⟩ := hq
      have hxm : x = m := by simpa using hxt
      exact ⟨by rw [hxm]; exact hmp, Set.mem_univ x⟩

private lemma exists_block_sub {P R : Set (Set ℕ)} (hP : partitionDom P = Set.univ)
    (hR : partitionDom R = Set.univ) (hPR : IsCoarserThan P R) {x : Set ℕ} (hx : x ∈ P) {n : ℕ}
    (hn : n ∈ x) : ∃ r ∈ R, n ∈ r ∧ r ⊆ x := by
  obtain ⟨R0, hR0, heq⟩ := hPR x hx
  have hmem : n ∈ x ∩ partitionDom R := ⟨hn, by rw [hR]; exact Set.mem_univ n⟩
  rw [heq] at hmem
  obtain ⟨t, ⟨r, hrR0, rfl⟩, hnt⟩ := Set.mem_sUnion.mp hmem
  refine ⟨r, hR0 hrR0, hnt.1, fun m hm => ?_⟩
  have hm' : m ∈ (fun q => q ∩ partitionDom P) r := ⟨hm, by rw [hP]; exact Set.mem_univ m⟩
  have hmU : m ∈ ⋃₀ ((fun q => q ∩ partitionDom P) '' R0) :=
    Set.mem_sUnion.mpr ⟨_, Set.mem_image_of_mem _ hrR0, hm'⟩
  rw [← heq] at hmU
  exact hmU.1

private lemma singleton_mem_of_coarser {X Y R : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X)
    (hY : IsPartitionOf Set.univ Y) (hR : IsPartitionOf Set.univ R) (hXR : IsCoarserThan X R)
    (hYR : IsCoarserThan Y R)
    (hXY : ∀ n, ∃ x ∈ X, ∃ y ∈ Y, n ∈ x ∧ n ∈ y ∧ ∀ m, m ∈ x → m ∈ y → m = n) (n : ℕ) :
    ({n} : Set ℕ) ∈ R := by
  obtain ⟨x, hxX, y, hyY, hnx, hny, huniq⟩ := hXY n
  have hRd : partitionDom R = Set.univ := hR.2
  obtain ⟨r, hrR, hnr, hrx⟩ := exists_block_sub hX.2 hRd hXR hxX hnx
  obtain ⟨s, hsR, hns, hsy⟩ := exists_block_sub hY.2 hRd hYR hyY hny
  have hrs : r = s := by
    by_contra hne
    exact Set.disjoint_left.mp (hR.1.2 r hrR s hsR hne) hnr hns
  have hry : r ⊆ y := by rw [hrs]; exact hsy
  have hr_eq : r = {n} :=
    Set.eq_singleton_iff_unique_mem.mpr ⟨hnr, fun m hm => huniq m (hrx hm) (hry hm)⟩
  rw [← hr_eq]
  exact hrR

private lemma join_singletons {X Y : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X)
    (hY : IsPartitionOf Set.univ Y)
    (hXY : ∀ n, ∃ x ∈ X, ∃ y ∈ Y, n ∈ x ∧ n ∈ y ∧ ∀ m, m ∈ x → m ∈ y → m = n) :
    IsPartitionJoin X Y singletonPartition := by
  have hXd : partitionDom X = Set.univ := hX.2
  have hYd : partitionDom Y = Set.univ := hY.2
  refine ⟨singletonPartition_isPartition, ?_, coarser_singletons hX, coarser_singletons hY, ?_⟩
  · rw [singletonPartition_dom, hXd, hYd, Set.union_self]
  · intro R hR hRdom hXR hYR
    have hRd : partitionDom R = Set.univ := by rw [hRdom, hXd, hYd, Set.union_self]
    have hR' : IsPartitionOf Set.univ R := by
      unfold IsPartitionOf
      exact ⟨hR, hRd⟩
    rintro s ⟨n, rfl⟩
    refine ⟨{{n}}, ?_, ?_⟩
    · exact Set.singleton_subset_iff.mpr (singleton_mem_of_coarser hX hY hR' hXR hYR hXY n)
    · rw [hRd, singletonPartition_dom]
      simp

private lemma xy_exists (n : ℕ) : ∃ x ∈ partitionNoComplementsX, ∃ y ∈ partitionNoComplementsY,
    n ∈ x ∧ n ∈ y ∧ ∀ m, m ∈ x → m ∈ y → m = n := by
  rcases (by omega : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2) with h | h | h
  · refine ⟨_, mem_X_pair (n / 3), _, mem_Y_single (n / 3), ?_, ?_, ?_⟩
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · simp only [Set.mem_singleton_iff]; omega
    · intro m hmx hmy
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmx hmy; omega
  · refine ⟨_, mem_X_pair (n / 3), _, mem_Y_pair (n / 3), ?_, ?_, ?_⟩
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · intro m hmx hmy
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmx hmy; omega
  · refine ⟨_, mem_X_single (n / 3), _, mem_Y_pair (n / 3), ?_, ?_, ?_⟩
    · simp only [Set.mem_singleton_iff]; omega
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · intro m hmx hmy
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmx hmy; omega

private lemma xz_exists (n : ℕ) : ∃ x ∈ partitionNoComplementsX, ∃ z ∈ partitionNoComplementsZ,
    n ∈ x ∧ n ∈ z ∧ ∀ m, m ∈ x → m ∈ z → m = n := by
  rcases (by omega : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2) with h | h | h
  · refine ⟨_, mem_X_pair (n / 3), _, mem_Z_pair (n / 3), ?_, ?_, ?_⟩
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · intro m hmx hmz
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmx hmz; omega
  · refine ⟨_, mem_X_pair (n / 3), _, mem_Z_single (n / 3), ?_, ?_, ?_⟩
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · simp only [Set.mem_singleton_iff]; omega
    · intro m hmx hmz
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmx hmz; omega
  · refine ⟨_, mem_X_single (n / 3), _, mem_Z_pair (n / 3), ?_, ?_, ?_⟩
    · simp only [Set.mem_singleton_iff]; omega
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · intro m hmx hmz
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmx hmz; omega

private lemma yz_exists (n : ℕ) : ∃ y ∈ partitionNoComplementsY, ∃ z ∈ partitionNoComplementsZ,
    n ∈ y ∧ n ∈ z ∧ ∀ m, m ∈ y → m ∈ z → m = n := by
  rcases (by omega : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2) with h | h | h
  · refine ⟨_, mem_Y_single (n / 3), _, mem_Z_pair (n / 3), ?_, ?_, ?_⟩
    · simp only [Set.mem_singleton_iff]; omega
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · intro m hmy hmz
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmy hmz; omega
  · refine ⟨_, mem_Y_pair (n / 3), _, mem_Z_single (n / 3), ?_, ?_, ?_⟩
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · simp only [Set.mem_singleton_iff]; omega
    · intro m hmy hmz
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmy hmz; omega
  · refine ⟨_, mem_Y_pair (n / 3), _, mem_Z_pair (n / 3), ?_, ?_, ?_⟩
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega
    · intro m hmy hmz
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmy hmz; omega

/-- Halbeisen 12.S.partition_no_complements. The first named partition is an infinite partition of `ω`. -/
theorem partitionNoComplementsX_mem_omegaInfPartitions :
    partitionNoComplementsX ∈ omegaInfPartitions :=
  famPairSingle_mem 0 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)

/-- Halbeisen 12.S.partition_no_complements. The second named partition is an infinite partition of `ω`. -/
theorem partitionNoComplementsY_mem_omegaInfPartitions :
    partitionNoComplementsY ∈ omegaInfPartitions :=
  famPairSingle_mem 1 2 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)

/-- Halbeisen 12.S.partition_no_complements. The third named partition is an infinite partition of `ω`. -/
theorem partitionNoComplementsZ_mem_omegaInfPartitions :
    partitionNoComplementsZ ∈ omegaInfPartitions :=
  famPairSingle_mem 0 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)

/-- The partition of `ω` into the consecutive triples `{3i, 3i+1, 3i+2}`. -/
private def triBlocks : Set (Set ℕ) :=
  Set.range (fun i : ℕ => ({3 * i, 3 * i + 1, 3 * i + 2} : Set ℕ))

private lemma triBlocks_isPartition : IsPartition triBlocks := by
  unfold IsPartition
  refine ⟨?_, ?_⟩
  · rintro ⟨i, hi⟩
    exact (Set.insert_nonempty _ _).ne_empty hi
  · rintro p ⟨i, rfl⟩ q ⟨j, rfl⟩ hpq
    by_cases hij : i = j
    · subst hij
      exact absurd rfl hpq
    · rw [Set.disjoint_left]
      intro x hx hy
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
      omega

private lemma triBlocks_dom : partitionDom triBlocks = Set.univ :=
  Set.eq_univ_iff_forall.mpr fun n => Set.mem_sUnion.mpr
    ⟨{3 * (n / 3), 3 * (n / 3) + 1, 3 * (n / 3) + 2}, Set.mem_range_self (n / 3),
      by simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; omega⟩

/-- Each consecutive triple is a union of two blocks of `X`. -/
private lemma triBlocks_coarser_X : IsCoarserThan triBlocks partitionNoComplementsX := by
  have hXd : partitionDom partitionNoComplementsX = Set.univ :=
    partitionNoComplementsX_mem_omegaInfPartitions.1.2
  intro p hp
  obtain ⟨i, rfl⟩ := hp
  refine ⟨{{3 * i, 3 * i + 1}, {3 * i + 2}}, ?_, ?_⟩
  · intro q hq
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq
    rcases hq with rfl | rfl
    · exact mem_X_pair i
    · exact mem_X_single i
  · rw [hXd, triBlocks_dom]
    ext x
    constructor
    · intro hx
      have hx1 : x ∈ ({3 * i, 3 * i + 1, 3 * i + 2} : Set ℕ) := hx.1
      have hx' : x = 3 * i ∨ x = 3 * i + 1 ∨ x = 3 * i + 2 := by
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx1; omega
      rcases hx' with h | h | h
      · exact Set.mem_sUnion.mpr ⟨({3 * i, 3 * i + 1} : Set ℕ) ∩ Set.univ,
          Set.mem_image_of_mem (fun q : Set ℕ => q ∩ Set.univ) (Set.mem_insert _ _),
          ⟨by simp [h], Set.mem_univ x⟩⟩
      · exact Set.mem_sUnion.mpr ⟨({3 * i, 3 * i + 1} : Set ℕ) ∩ Set.univ,
          Set.mem_image_of_mem (fun q : Set ℕ => q ∩ Set.univ) (Set.mem_insert _ _),
          ⟨by simp [h], Set.mem_univ x⟩⟩
      · exact Set.mem_sUnion.mpr ⟨({3 * i + 2} : Set ℕ) ∩ Set.univ,
          Set.mem_image_of_mem (fun q : Set ℕ => q ∩ Set.univ)
            (Set.mem_insert_of_mem _ (Set.mem_singleton _)),
          ⟨by simp [h], Set.mem_univ x⟩⟩
    · intro hx
      obtain ⟨t, ⟨q0, hq0, rfl⟩, hxt⟩ := Set.mem_sUnion.mp hx
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq0
      rcases hq0 with rfl | rfl
      · have hxA : x ∈ ({3 * i, 3 * i + 1} : Set ℕ) := hxt.1
        exact ⟨by simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hxA ⊢; omega,
          Set.mem_univ x⟩
      · have hxA : x ∈ ({3 * i + 2} : Set ℕ) := hxt.1
        exact ⟨by simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hxA ⊢; omega, Set.mem_univ x⟩

/-- Each consecutive triple is a union of two blocks of `Y`. -/
private lemma triBlocks_coarser_Y : IsCoarserThan triBlocks partitionNoComplementsY := by
  have hYd : partitionDom partitionNoComplementsY = Set.univ :=
    partitionNoComplementsY_mem_omegaInfPartitions.1.2
  intro p hp
  obtain ⟨i, rfl⟩ := hp
  refine ⟨{{3 * i + 1, 3 * i + 2}, {3 * i}}, ?_, ?_⟩
  · intro q hq
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq
    rcases hq with rfl | rfl
    · exact mem_Y_pair i
    · exact mem_Y_single i
  · rw [hYd, triBlocks_dom]
    ext x
    constructor
    · intro hx
      have hx1 : x ∈ ({3 * i, 3 * i + 1, 3 * i + 2} : Set ℕ) := hx.1
      have hx' : x = 3 * i ∨ x = 3 * i + 1 ∨ x = 3 * i + 2 := by
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx1; omega
      rcases hx' with h | h | h
      · exact Set.mem_sUnion.mpr ⟨({3 * i} : Set ℕ) ∩ Set.univ,
          Set.mem_image_of_mem (fun q : Set ℕ => q ∩ Set.univ)
            (Set.mem_insert_of_mem _ (Set.mem_singleton _)),
          ⟨by simp [h], Set.mem_univ x⟩⟩
      · exact Set.mem_sUnion.mpr ⟨({3 * i + 1, 3 * i + 2} : Set ℕ) ∩ Set.univ,
          Set.mem_image_of_mem (fun q : Set ℕ => q ∩ Set.univ) (Set.mem_insert _ _),
          ⟨by simp [h], Set.mem_univ x⟩⟩
      · exact Set.mem_sUnion.mpr ⟨({3 * i + 1, 3 * i + 2} : Set ℕ) ∩ Set.univ,
          Set.mem_image_of_mem (fun q : Set ℕ => q ∩ Set.univ) (Set.mem_insert _ _),
          ⟨by simp [h], Set.mem_univ x⟩⟩
    · intro hx
      obtain ⟨t, ⟨q0, hq0, rfl⟩, hxt⟩ := Set.mem_sUnion.mp hx
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq0
      rcases hq0 with rfl | rfl
      · have hxA : x ∈ ({3 * i + 1, 3 * i + 2} : Set ℕ) := hxt.1
        exact ⟨by simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hxA ⊢; omega,
          Set.mem_univ x⟩
      · have hxA : x ∈ ({3 * i} : Set ℕ) := hxt.1
        exact ⟨by simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hxA ⊢; omega, Set.mem_univ x⟩

/-- Each consecutive triple is a union of two blocks of `Z`. -/
private lemma triBlocks_coarser_Z : IsCoarserThan triBlocks partitionNoComplementsZ := by
  have hZd : partitionDom partitionNoComplementsZ = Set.univ :=
    partitionNoComplementsZ_mem_omegaInfPartitions.1.2
  intro p hp
  obtain ⟨i, rfl⟩ := hp
  refine ⟨{{3 * i, 3 * i + 2}, {3 * i + 1}}, ?_, ?_⟩
  · intro q hq
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq
    rcases hq with rfl | rfl
    · exact mem_Z_pair i
    · exact mem_Z_single i
  · rw [hZd, triBlocks_dom]
    ext x
    constructor
    · intro hx
      have hx1 : x ∈ ({3 * i, 3 * i + 1, 3 * i + 2} : Set ℕ) := hx.1
      have hx' : x = 3 * i ∨ x = 3 * i + 1 ∨ x = 3 * i + 2 := by
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx1; omega
      rcases hx' with h | h | h
      · exact Set.mem_sUnion.mpr ⟨({3 * i, 3 * i + 2} : Set ℕ) ∩ Set.univ,
          Set.mem_image_of_mem (fun q : Set ℕ => q ∩ Set.univ) (Set.mem_insert _ _),
          ⟨by simp [h], Set.mem_univ x⟩⟩
      · exact Set.mem_sUnion.mpr ⟨({3 * i + 1} : Set ℕ) ∩ Set.univ,
          Set.mem_image_of_mem (fun q : Set ℕ => q ∩ Set.univ)
            (Set.mem_insert_of_mem _ (Set.mem_singleton _)),
          ⟨by simp [h], Set.mem_univ x⟩⟩
      · exact Set.mem_sUnion.mpr ⟨({3 * i, 3 * i + 2} : Set ℕ) ∩ Set.univ,
          Set.mem_image_of_mem (fun q : Set ℕ => q ∩ Set.univ) (Set.mem_insert _ _),
          ⟨by simp [h], Set.mem_univ x⟩⟩
    · intro hx
      obtain ⟨t, ⟨q0, hq0, rfl⟩, hxt⟩ := Set.mem_sUnion.mp hx
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq0
      rcases hq0 with rfl | rfl
      · have hxA : x ∈ ({3 * i, 3 * i + 2} : Set ℕ) := hxt.1
        exact ⟨by simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hxA ⊢; omega,
          Set.mem_univ x⟩
      · have hxA : x ∈ ({3 * i + 1} : Set ℕ) := hxt.1
        exact ⟨by simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hxA ⊢; omega, Set.mem_univ x⟩

/-- The glossary's `IsPartitionMeet` clause fails for any two partitions of `ω` that are both coarser than
the partition of consecutive triples: that partition is then a common coarsening that is not coarser than
`{ω}`, so the predicate cannot hold of the trivial partition. -/
private lemma not_isPartitionMeet_of_tri {P Q : Set (Set ℕ)} (hPd : partitionDom P = Set.univ)
    (hQd : partitionDom Q = Set.univ) (hP : IsCoarserThan triBlocks P) (hQ : IsCoarserThan triBlocks Q) :
    ¬ IsPartitionMeet P Q wholePartition := by
  intro h
  obtain ⟨-, -, -, -, hmeet⟩ := h
  have hcoarse : IsCoarserThan triBlocks wholePartition :=
    hmeet triBlocks triBlocks_isPartition
      (by rw [triBlocks_dom, hPd, hQd, Set.union_self]) hP hQ
  obtain ⟨R0, hR0, heq⟩ := hcoarse ({3 * 0, 3 * 0 + 1, 3 * 0 + 2} : Set ℕ) (Set.mem_range_self 0)
  have h0 : (0 : ℕ) ∈ ({3 * 0, 3 * 0 + 1, 3 * 0 + 2} : Set ℕ) ∩ partitionDom wholePartition :=
    ⟨by simp, by simp [partitionDom, wholePartition]⟩
  rw [heq] at h0
  obtain ⟨t, ⟨q, hq, rfl⟩, -⟩ := Set.mem_sUnion.mp h0
  have hqU : q = Set.univ := by
    have := hR0 hq
    unfold wholePartition at this
    exact Set.mem_singleton_iff.mp this
  have h3 : (3 : ℕ) ∈ ⋃₀ ((fun q : Set ℕ => q ∩ partitionDom triBlocks) '' R0) :=
    Set.mem_sUnion.mpr ⟨Set.univ ∩ partitionDom triBlocks,
      Set.mem_image_of_mem _ (hqU ▸ hq), ⟨Set.mem_univ 3, by rw [triBlocks_dom]; exact Set.mem_univ 3⟩⟩
  rw [← heq] at h3
  norm_num at h3

/-- The glossary's meet clause fails for the first and second named partitions. -/
private lemma not_isPartitionMeet_XY :
    ¬ IsPartitionMeet partitionNoComplementsX partitionNoComplementsY wholePartition :=
  not_isPartitionMeet_of_tri partitionNoComplementsX_mem_omegaInfPartitions.1.2
    partitionNoComplementsY_mem_omegaInfPartitions.1.2 triBlocks_coarser_X triBlocks_coarser_Y

/-- The glossary's meet clause fails for the first and third named partitions. -/
private lemma not_isPartitionMeet_XZ :
    ¬ IsPartitionMeet partitionNoComplementsX partitionNoComplementsZ wholePartition :=
  not_isPartitionMeet_of_tri partitionNoComplementsX_mem_omegaInfPartitions.1.2
    partitionNoComplementsZ_mem_omegaInfPartitions.1.2 triBlocks_coarser_X triBlocks_coarser_Z

/-- The glossary's meet clause fails for the second and third named partitions. -/
private lemma not_isPartitionMeet_YZ :
    ¬ IsPartitionMeet partitionNoComplementsY partitionNoComplementsZ wholePartition :=
  not_isPartitionMeet_of_tri partitionNoComplementsY_mem_omegaInfPartitions.1.2
    partitionNoComplementsZ_mem_omegaInfPartitions.1.2 triBlocks_coarser_Y triBlocks_coarser_Z

/-! ### The named partitions -/

/-- Halbeisen 12.S.partition_no_complements. The join of the first and second named partitions is the
partition into singletons. -/
theorem partitionNoComplementsXY_isPartitionJoin :
    IsPartitionJoin partitionNoComplementsX partitionNoComplementsY singletonPartition :=
  join_singletons partitionNoComplementsX_mem_omegaInfPartitions.1
    partitionNoComplementsY_mem_omegaInfPartitions.1 xy_exists

/-- Halbeisen 12.S.partition_no_complements. The join of the first and third named partitions is the
partition into singletons. -/
theorem partitionNoComplementsXZ_isPartitionJoin :
    IsPartitionJoin partitionNoComplementsX partitionNoComplementsZ singletonPartition :=
  join_singletons partitionNoComplementsX_mem_omegaInfPartitions.1
    partitionNoComplementsZ_mem_omegaInfPartitions.1 xz_exists

/-- Halbeisen 12.S.partition_no_complements. The join of the second and third named partitions is the
partition into singletons. -/
theorem partitionNoComplementsYZ_isPartitionJoin :
    IsPartitionJoin partitionNoComplementsY partitionNoComplementsZ singletonPartition :=
  join_singletons partitionNoComplementsY_mem_omegaInfPartitions.1
    partitionNoComplementsZ_mem_omegaInfPartitions.1 yz_exists

/-- Halbeisen 12.S.partition_no_complements, erratum. The book asserts that the meet of the first and
second named partitions is the trivial partition `{ω}`. That fails: the partition into consecutive triples
`{3i, 3i+1, 3i+2}` is coarser than both and is not coarser than `{ω}`, so `{ω}` is not the finest common coarsening.
The book's intended claim, that some triple of infinite partitions has trivial pairwise meets and discrete
pairwise joins, is `exists_partitions_no_complements`. -/
theorem partitionNoComplementsXY_not_isPartitionMeet :
    ¬ IsPartitionMeet partitionNoComplementsX partitionNoComplementsY wholePartition :=
  not_isPartitionMeet_XY

/-- Halbeisen 12.S.partition_no_complements, erratum. The meet of the first and third named partitions is
not `{ω}`, contrary to the book: the consecutive triples form a common coarsening not coarser than `{ω}`. -/
theorem partitionNoComplementsXZ_not_isPartitionMeet :
    ¬ IsPartitionMeet partitionNoComplementsX partitionNoComplementsZ wholePartition :=
  not_isPartitionMeet_XZ

/-- Halbeisen 12.S.partition_no_complements, erratum. The meet of the second and third named partitions is
not `{ω}`, contrary to the book: the consecutive triples form a common coarsening not coarser than `{ω}`. -/
theorem partitionNoComplementsYZ_not_isPartitionMeet :
    ¬ IsPartitionMeet partitionNoComplementsY partitionNoComplementsZ wholePartition :=
  not_isPartitionMeet_YZ

/-! ### A witness for the existential form

The named triple does not satisfy the meet clauses above, so the existential is witnessed by three
partitions that are the fibres of three functions `ω → ω`: the row and column of a pair, and the exclusive
or of the two. Each two of these functions determine a point of `ω`, and each two take every pair of values. -/

/-- The partition of `ω` into the fibres `{n : f n = k}`, for `k ∈ ω`. -/
private def fibrePartition (f : ℕ → ℕ) : Set (Set ℕ) :=
  Set.range fun k : ℕ => {n : ℕ | f n = k}

private lemma fibrePartition_dom (f : ℕ → ℕ) : partitionDom (fibrePartition f) = Set.univ :=
  Set.eq_univ_iff_forall.mpr fun n => Set.mem_sUnion.mpr ⟨{m : ℕ | f m = f n}, ⟨f n, rfl⟩, rfl⟩

private lemma fibrePartition_mem {f : ℕ → ℕ} (hf : Function.Surjective f) :
    fibrePartition f ∈ omegaInfPartitions := by
  rw [omegaInfPartitions, Set.mem_ofPred_eq]
  refine ⟨⟨⟨fun h => ?_, ?_⟩, fibrePartition_dom f⟩, ?_⟩
  · obtain ⟨k, hk⟩ := h
    obtain ⟨n, hn⟩ := hf k
    have hk' : {m : ℕ | f m = k} = ∅ := hk
    have hmem : n ∈ ({m : ℕ | f m = k} : Set ℕ) := hn
    rw [hk'] at hmem
    exact hmem
  · rintro p ⟨a, rfl⟩ q ⟨b, rfl⟩ hpq
    by_cases hab : a = b
    · subst hab
      exact absurd rfl hpq
    · rw [Set.disjoint_left]
      intro n h1 h2
      have h1' : f n = a := h1
      have h2' : f n = b := h2
      exact hab (h1'.symm.trans h2')
  · refine Set.infinite_range_of_injective fun a b h => ?_
    have ha : {m : ℕ | f m = a} = {m : ℕ | f m = b} := h
    obtain ⟨n, hn⟩ := hf a
    have hmem : n ∈ ({m : ℕ | f m = a} : Set ℕ) := hn
    rw [ha] at hmem
    exact hn.symm.trans (show f n = b from hmem)

private lemma wholePartition_isPartition : IsPartition wholePartition := by
  refine ⟨fun h => ?_, fun p hp q hq hpq => ?_⟩
  · exact Set.univ_nonempty.ne_empty (Set.mem_singleton_iff.mp h).symm
  · exact absurd ((Set.mem_singleton_iff.mp hp).trans (Set.mem_singleton_iff.mp hq).symm) hpq

private lemma wholePartition_dom : partitionDom wholePartition = Set.univ := by
  simp [partitionDom, wholePartition]

private lemma wholePartition_coarser {P : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P) :
    IsCoarserThan wholePartition P := by
  intro p hp
  have hp' : p = Set.univ := Set.mem_singleton_iff.mp hp
  subst hp'
  refine ⟨P, subset_rfl, ?_⟩
  have hPd : partitionDom P = Set.univ := hP.2
  have himg : (fun q : Set ℕ => q ∩ Set.univ) '' P = P := by
    ext q
    constructor
    · rintro ⟨r, hr, rfl⟩
      simpa using hr
    · intro hq
      exact ⟨q, hq, Set.inter_univ q⟩
  rw [hPd, wholePartition_dom, Set.inter_self, himg]
  exact hP.2.symm

/-- The fibre of `f` containing a point `n` of a block `p` of a partition `R` coarser than the fibres of
`f` lies in `p`. -/
private lemma mem_of_coarser_fibre {R : Set (Set ℕ)} {f : ℕ → ℕ} (hR : partitionDom R = Set.univ)
    (hRP : IsCoarserThan R (fibrePartition f)) {p : Set ℕ} (hp : p ∈ R) {n m : ℕ} (hn : n ∈ p)
    (hm : f m = f n) : m ∈ p := by
  obtain ⟨S, hS, heq⟩ := hRP p hp
  have hnP : n ∈ p ∩ partitionDom (fibrePartition f) :=
    ⟨hn, by rw [fibrePartition_dom]; exact Set.mem_univ n⟩
  rw [heq] at hnP
  obtain ⟨t, ⟨q, hqS, rfl⟩, hnt⟩ := Set.mem_sUnion.mp hnP
  obtain ⟨k, rfl⟩ := hS hqS
  have hk : f n = k := hnt.1
  have hmq : m ∈ ({j : ℕ | f j = k} : Set ℕ) := show f m = k from hm.trans hk
  have hmU : m ∈ ⋃₀ ((fun q => q ∩ partitionDom R) '' S) :=
    Set.mem_sUnion.mpr ⟨{j : ℕ | f j = k} ∩ partitionDom R,
      Set.mem_image_of_mem (fun q : Set ℕ => q ∩ partitionDom R) hqS,
      ⟨hmq, by rw [hR]; exact Set.mem_univ m⟩⟩
  rw [← heq] at hmU
  exact hmU.1

/-- A block of a partition coarser than both fibre partitions of an joint surjection is all of `ω`. -/
private lemma block_eq_univ {R : Set (Set ℕ)} {f g : ℕ → ℕ} (hR : IsPartition R)
    (hdom : partitionDom R = Set.univ) (hsurj : ∀ a b, ∃ n, f n = a ∧ g n = b)
    (hRP : IsCoarserThan R (fibrePartition f)) (hRQ : IsCoarserThan R (fibrePartition g))
    {p : Set ℕ} (hp : p ∈ R) : p = Set.univ := by
  obtain ⟨n, hn⟩ : p.Nonempty := Set.ne_empty_iff_nonempty.mp fun h => hR.1 (h ▸ hp)
  refine Set.eq_univ_iff_forall.mpr fun m => ?_
  obtain ⟨k, hk1, hk2⟩ := hsurj (f n) (g m)
  have hkp : k ∈ p := mem_of_coarser_fibre hdom hRP hp hn hk1
  exact mem_of_coarser_fibre hdom hRQ hp hkp hk2.symm

private lemma fibre_meet_whole {f g : ℕ → ℕ} (hsurj : ∀ a b, ∃ n, f n = a ∧ g n = b) :
    IsPartitionMeet (fibrePartition f) (fibrePartition g) wholePartition := by
  have hfs : Function.Surjective f := fun a => by
    obtain ⟨n, hn, -⟩ := hsurj a 0
    exact ⟨n, hn⟩
  have hgs : Function.Surjective g := fun b => by
    obtain ⟨n, -, hn⟩ := hsurj 0 b
    exact ⟨n, hn⟩
  have hdom : partitionDom (fibrePartition f) ∪ partitionDom (fibrePartition g) = Set.univ := by
    rw [fibrePartition_dom, fibrePartition_dom, Set.union_self]
  refine ⟨wholePartition_isPartition, by rw [wholePartition_dom, hdom],
    wholePartition_coarser (fibrePartition_mem hfs).1, wholePartition_coarser (fibrePartition_mem hgs).1,
    ?_⟩
  intro R hR hRdom hRP hRQ p hp
  have hRd : partitionDom R = Set.univ := hRdom.trans hdom
  have hpU : p = Set.univ := block_eq_univ hR hRd hsurj hRP hRQ hp
  refine ⟨wholePartition, subset_rfl, ?_⟩
  rw [hpU, wholePartition_dom, hRd]
  simp [wholePartition]

private lemma fibre_join {f g : ℕ → ℕ} (hf : Function.Surjective f) (hg : Function.Surjective g)
    (hinj : ∀ m n, f m = f n → g m = g n → m = n) :
    IsPartitionJoin (fibrePartition f) (fibrePartition g) singletonPartition :=
  join_singletons (fibrePartition_mem hf).1 (fibrePartition_mem hg).1 fun n =>
    ⟨{m : ℕ | f m = f n}, ⟨f n, rfl⟩, {m : ℕ | g m = g n}, ⟨g n, rfl⟩, rfl, rfl,
      fun m h1 h2 => hinj m n h1 h2⟩

/-- The row of a point of `ω` under the pairing `ℕ ≃ ℕ × ℕ`. -/
private def rowKey (n : ℕ) : ℕ := (Nat.unpair n).1

/-- The column of a point of `ω` under the pairing `ℕ ≃ ℕ × ℕ`. -/
private def colKey (n : ℕ) : ℕ := (Nat.unpair n).2

/-- The exclusive or of the row and the column of a point of `ω`. -/
private def latKey (n : ℕ) : ℕ := (Nat.unpair n).1 ^^^ (Nat.unpair n).2

private lemma rowKey_pair (a b : ℕ) : rowKey (Nat.pair a b) = a := by
  unfold rowKey
  rw [Nat.unpair_pair]

private lemma colKey_pair (a b : ℕ) : colKey (Nat.pair a b) = b := by
  unfold colKey
  rw [Nat.unpair_pair]

private lemma latKey_pair (a b : ℕ) : latKey (Nat.pair a b) = a ^^^ b := by
  unfold latKey
  rw [Nat.unpair_pair]

private lemma latKey_xor (m : ℕ) : colKey m = rowKey m ^^^ latKey m := by
  unfold rowKey colKey latKey
  rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]

private lemma rowKey_xor (m : ℕ) : rowKey m = colKey m ^^^ latKey m := by
  unfold rowKey colKey latKey
  rw [Nat.xor_comm (Nat.unpair m).2, Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]

private lemma rowKey_surj : Function.Surjective rowKey := fun a => ⟨Nat.pair a 0, rowKey_pair a 0⟩
private lemma colKey_surj : Function.Surjective colKey := fun b => ⟨Nat.pair 0 b, colKey_pair 0 b⟩
private lemma latKey_surj : Function.Surjective latKey := fun c =>
  ⟨Nat.pair c 0, by rw [latKey_pair, Nat.xor_zero]⟩

private lemma rc_surj : ∀ a b, ∃ n, rowKey n = a ∧ colKey n = b :=
  fun a b => ⟨Nat.pair a b, rowKey_pair a b, colKey_pair a b⟩

private lemma rl_surj : ∀ a c, ∃ n, rowKey n = a ∧ latKey n = c := fun a c =>
  ⟨Nat.pair a (a ^^^ c), rowKey_pair a (a ^^^ c), by
    rw [latKey_pair, ← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]⟩

private lemma cl_surj : ∀ b c, ∃ n, colKey n = b ∧ latKey n = c := fun b c =>
  ⟨Nat.pair (b ^^^ c) b, colKey_pair _ b, by
    rw [latKey_pair, Nat.xor_comm, ← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]⟩

private lemma rc_inj : ∀ m n, rowKey m = rowKey n → colKey m = colKey n → m = n := by
  intro m n h1 h2
  calc m = Nat.pair (rowKey m) (colKey m) := (Nat.pair_unpair m).symm
    _ = Nat.pair (rowKey n) (colKey n) := by rw [h1, h2]
    _ = n := Nat.pair_unpair n

private lemma rl_inj : ∀ m n, rowKey m = rowKey n → latKey m = latKey n → m = n := by
  intro m n h1 h2
  apply rc_inj m n h1
  rw [latKey_xor m, latKey_xor n, h1, h2]

private lemma cl_inj : ∀ m n, colKey m = colKey n → latKey m = latKey n → m = n := by
  intro m n h1 h2
  refine rc_inj m n ?_ h1
  rw [rowKey_xor m, rowKey_xor n, h1, h2]

/-- Halbeisen 12.S.partition_no_complements, existential form. There are three infinite partitions of `ω`
whose pairwise joins are the partition into singletons and whose pairwise meets are the trivial partition
`{ω}`. The witnesses are the fibre partitions of the row, the column and the exclusive or of a point under
the pairing of `ω` with `ω × ω`; the named triple of the book does not serve (see the meet theorems). -/
theorem exists_partitions_no_complements :
    ∃ X Y Z : Set (Set ℕ),
      X ∈ omegaInfPartitions ∧ Y ∈ omegaInfPartitions ∧ Z ∈ omegaInfPartitions ∧
      IsPartitionJoin X Y singletonPartition ∧ IsPartitionJoin X Z singletonPartition ∧
      IsPartitionJoin Y Z singletonPartition ∧
      IsPartitionMeet X Y wholePartition ∧ IsPartitionMeet X Z wholePartition ∧
      IsPartitionMeet Y Z wholePartition :=
  ⟨fibrePartition rowKey, fibrePartition colKey, fibrePartition latKey,
    fibrePartition_mem rowKey_surj, fibrePartition_mem colKey_surj, fibrePartition_mem latKey_surj,
    fibre_join rowKey_surj colKey_surj rc_inj, fibre_join rowKey_surj latKey_surj rl_inj,
    fibre_join colKey_surj latKey_surj cl_inj,
    fibre_meet_whole rc_surj, fibre_meet_whole rl_surj, fibre_meet_whole cl_surj⟩

end Halbeisen
