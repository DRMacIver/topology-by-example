/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12
import Halbeisen.Ch04.I4_0

/-!
# Halbeisen 12.S.ramsey_segmented: Ramsey's theorem for segmented partitions

The item states a version of Ramsey's theorem in which the homogeneous objects are segmented partitions
of `ω`. Given any finite-colour assignment on the size-`n` segmented partitions, one may find an infinite
segmented partition `P` whose star-neighbourhood `⟨P⟩^(n)*` carries a single colour. The statement is
rendered with the glossary notions `segmentedPartitions`, `segmentedStar` and `segmentedFiniteBlocks`.
Colourings are total functions on the family of partitions of `ω` into sets of naturals, as the
standing conventions prescribe; only their values on `⟨ω⟩^(n)` enter the statement, since
`segmentedStar` is contained in `⟨ω⟩^(n)`.

Two points of the rendering are worth recording. First, the glossary notion `segmentedPartitions`
does not require the partition to be infinite, so the word "infinite" of the book is written out as the
explicit clause `P.Infinite`. Second, the book's "monochromatic" for a family of partitions is rendered
as the existence of one colour that every member of `⟨P⟩^(n)*` receives; the glossary predicate
`IsMonochromatic` is about finite subsets of a set and does not apply to this family. No hypothesis is
added.

The proof reduces the statement to Ramsey's theorem for `n`-element subsets of the positive numbers
(Halbeisen 4.0, in its form for infinite sets). A finite segmented partition `Q_s` determines the finite set
`s` of its cut points, and the star `Q_s^*` is coarser than the infinite segmented partition `P_H` exactly
when every cut point of `s` is a cut point of `P_H`, that is, when `s ⊆ H`. The colouring of `n`-element
sets `s` by the colour of `Q_s` is therefore constant on the `n`-element subsets of the homogeneous set `H`,
and `P_H` is the required partition. The auxiliary lemmas below record the index sequences of the
partitions, the blocks they generate, and the covering and cut-point facts used in that argument.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Index sequences of finite and infinite cut-point sets -/

/-- The index sequence of a set of naturals is zero at index zero. -/
private lemma rs_segK_zero (x : Set ℕ) : segmentK x 0 = 0 := by
  simp [segmentK]

/-- Each later index of the sequence of a set of naturals is the next element of the set in increasing order. -/
private lemma rs_segK_succ (x : Set ℕ) (i : ℕ) :
    segmentK x (i + 1) = Nat.nth (fun n => n ∈ x) i := by
  simp [segmentK]

/-- The predicate of a finite set of naturals has a finite support with the right number of elements. -/
private lemma rs_fin_set (s : Finset ℕ) : (Set.ofPred fun x => x ∈ (s : Set ℕ)).Finite :=
  s.finite_toSet

/-- The finite support of a finset is the finset itself. -/
private lemma rs_fin_toFinset (s : Finset ℕ) (hf : (Set.ofPred fun x => x ∈ (s : Set ℕ)).Finite) :
    hf.toFinset = s := by
  ext x
  simp

/-- The `j`-th element of a finite set, for `j` below its size, is a member of the set. -/
private lemma rs_nth_mem_fin (s : Finset ℕ) {j : ℕ} (hj : j < s.card) :
    Nat.nth (fun x => x ∈ (s : Set ℕ)) j ∈ s := by
  have hf := rs_fin_set s
  have hj' : j < hf.toFinset.card := by
    rw [rs_fin_toFinset]
    exact hj
  have h := Nat.nth_mem_of_lt_card hf hj'
  simpa using h

/-- The elements of a finite set are strictly increasing in their index. -/
private lemma rs_nth_lt_fin (s : Finset ℕ) {a b : ℕ} (hab : a < b) (hb : b < s.card) :
    Nat.nth (fun x => x ∈ (s : Set ℕ)) a < Nat.nth (fun x => x ∈ (s : Set ℕ)) b := by
  have hf := rs_fin_set s
  have hb' : b < hf.toFinset.card := by
    rw [rs_fin_toFinset]
    exact hb
  exact Nat.nth_lt_nth_of_lt_card hf hab hb'

/-- The elements of a finite set are weakly increasing in their index. -/
private lemma rs_nth_le_fin (s : Finset ℕ) {a b : ℕ} (hab : a ≤ b) (hb : b < s.card) :
    Nat.nth (fun x => x ∈ (s : Set ℕ)) a ≤ Nat.nth (fun x => x ∈ (s : Set ℕ)) b := by
  have hf := rs_fin_set s
  have hb' : b < hf.toFinset.card := by
    rw [rs_fin_toFinset]
    exact hb
  exact Nat.nth_le_nth_of_lt_card hf hab hb'

/-- Every element of a finite set has an index below its size that enumerates it. -/
private lemma rs_index_fin (s : Finset ℕ) {m : ℕ} (hm : m ∈ s) :
    ∃ j, j < s.card ∧ Nat.nth (fun x => x ∈ (s : Set ℕ)) j = m := by
  have hf := rs_fin_set s
  obtain ⟨j, hj, hjm⟩ := Nat.exists_lt_card_finite_nth_eq hf (x := m) (Finset.mem_coe.2 hm)
  refine ⟨j, ?_, hjm⟩
  rw [rs_fin_toFinset] at hj
  exact hj

/-- The last index of the sequence of a nonempty finite set is the largest element of the set. -/
private lemma rs_segK_card_succ (s : Finset ℕ) (c : ℕ) (hc : s.card = c + 1) :
    segmentK (s : Set ℕ) s.card = Nat.nth (fun x => x ∈ (s : Set ℕ)) c := by
  rw [hc, rs_segK_succ]

/-! ### The domain of a finite segmented partition -/

/-- The sequence `k` of a finite set `s` is bounded by its last value `k_n`, for indices up to `n`. -/
private lemma rs_segK_le_card (s : Finset ℕ) {a : ℕ} (ha : a ≤ s.card) :
    segmentK (s : Set ℕ) a ≤ segmentK (s : Set ℕ) s.card := by
  rcases Nat.eq_zero_or_pos a with h0 | hpos
  · subst h0
    rw [rs_segK_zero]
    exact Nat.zero_le _
  · obtain ⟨c, hc⟩ : ∃ c, s.card = c + 1 := ⟨s.card - 1, by omega⟩
    obtain ⟨a', rfl⟩ : ∃ a', a = a' + 1 := ⟨a - 1, by omega⟩
    rw [rs_segK_card_succ s c hc, rs_segK_succ]
    exact rs_nth_le_fin s (by omega) (by omega)

/-- The domain of the finite segmented partition `Q_s` is the set of naturals below `k_n`. -/
private lemma rs_dom_seg (s : Finset ℕ) :
    partitionDom (segmentFinitePartition s) = Set.Iio (segmentK (s : Set ℕ) s.card) := by
  ext x
  constructor
  · intro hx
    obtain ⟨B, hB, hxB⟩ := Set.mem_sUnion.1 hx
    obtain ⟨i, hi, rfl⟩ := hB
    have hi' : i < s.card := hi
    have h1 : segmentK (s : Set ℕ) (i + 1) ≤ segmentK (s : Set ℕ) s.card :=
      rs_segK_le_card s hi'
    exact lt_of_lt_of_le hxB.2 h1
  · intro hx
    have hx' : x < segmentK (s : Set ℕ) s.card := hx
    have hex : ∃ i, x < segmentK (s : Set ℕ) i := ⟨s.card, hx'⟩
    classical
    have hi : x < segmentK (s : Set ℕ) (Nat.find hex) := Nat.find_spec hex
    have hile : Nat.find hex ≤ s.card := Nat.find_min' hex hx'
    have hne : Nat.find hex ≠ 0 := by
      intro h0
      rw [h0, rs_segK_zero] at hi
      exact Nat.not_lt_zero _ hi
    obtain ⟨i, hieq⟩ : ∃ i, Nat.find hex = i + 1 := ⟨Nat.find hex - 1, by omega⟩
    rw [hieq] at hi hile
    have hlow : segmentK (s : Set ℕ) i ≤ x := by
      have := Nat.find_min hex (show i < Nat.find hex by omega)
      exact not_lt.1 this
    have hmemB : Set.Ico (segmentK (s : Set ℕ) i) (segmentK (s : Set ℕ) (i + 1)) ∈
        segmentFinitePartition s := by
      unfold segmentFinitePartition segmentBlocks
      exact ⟨i, by show i < s.card; omega, rfl⟩
    exact Set.mem_sUnion.2 ⟨_, hmemB, ⟨hlow, hi⟩⟩

/-! ### Infinite cut-point sets -/

/-- For an infinite set of positive numbers the index sequence is strictly increasing. -/
private lemma rs_segK_strictMono_inf (H : Set ℕ) (hH : H ⊆ omegaDot) (hHinf : H.Infinite) :
    StrictMono (segmentK H) := by
  apply strictMono_nat_of_lt_succ
  intro i
  cases i with
  | zero =>
    rw [rs_segK_zero H, rs_segK_succ H 0]
    have h : Nat.nth (fun n => n ∈ H) 0 ∈ H := Nat.nth_mem_of_infinite hHinf 0
    exact Nat.pos_of_ne_zero (hH h)
  | succ i =>
    rw [rs_segK_succ H i, rs_segK_succ H (i + 1)]
    exact (Nat.nth_lt_nth hHinf).2 (Nat.lt_succ_self i)

/-- The blocks of the infinite segmented partition `P_H` are pairwise distinct, so there are infinitely many. -/
private lemma rs_segmentPartition_infinite (H : Set ℕ) (hH : H ⊆ omegaDot) (hHinf : H.Infinite) :
    (segmentPartition H).Infinite := by
  have hmono := rs_segK_strictMono_inf H hH hHinf
  have hrange : segmentPartition H =
      Set.range (fun i => Set.Ico (segmentK H i) (segmentK H (i + 1))) := by
    simp [segmentPartition, segmentBlocks, Set.image_univ]
  rw [hrange]
  apply Set.infinite_range_of_injective
  intro a b hab
  have hab' : Set.Ico (segmentK H a) (segmentK H (a + 1)) =
      Set.Ico (segmentK H b) (segmentK H (b + 1)) := hab
  have ha : segmentK H a ∈ Set.Ico (segmentK H b) (segmentK H (b + 1)) := by
    rw [← hab']
    exact ⟨le_rfl, hmono (Nat.lt_succ_self a)⟩
  have hb : segmentK H b ∈ Set.Ico (segmentK H a) (segmentK H (a + 1)) := by
    rw [hab']
    exact ⟨le_rfl, hmono (Nat.lt_succ_self b)⟩
  have h1 : b ≤ a := hmono.le_iff_le.1 ha.1
  have h2 : a ≤ b := hmono.le_iff_le.1 hb.1
  omega

/-! ### The star condition forces the cut points into the homogeneous set -/

/-- If the star of the finite segmented partition `Q_s` is coarser than the infinite segmented partition
`P_H`, then every cut point of `s` lies in `H`. -/
private lemma rs_star_subset (H : Set ℕ) (hH : H ⊆ omegaDot) (hHinf : H.Infinite) (s : Finset ℕ)
    (hs : (s : Set ℕ) ⊆ omegaDot)
    (hcoar : IsCoarserThan (partitionStar (segmentFinitePartition s)) (segmentPartition H)) :
    (s : Set ℕ) ⊆ H := by
  intro m hmS
  have hm : m ∈ s := Finset.mem_coe.1 hmS
  have hm0 : m ≠ 0 := hs hmS
  by_contra hmH
  -- the partition `P_H` is a partition of `ω`
  have hPmem := segmentPartition_mem_segmentedPartitions hH hHinf
  obtain ⟨hPof, -⟩ := hPmem
  obtain ⟨⟨-, hdisj⟩, hcov⟩ := hPof
  -- the block `q` of `P_H` containing `m - 1`
  have hcov' : m - 1 ∈ ⋃₀ segmentPartition H := by
    rw [hcov]
    exact Set.mem_univ _
  obtain ⟨q, hqP, hmq1⟩ := Set.mem_sUnion.1 hcov'
  obtain ⟨i, hi⟩ : ∃ i, Set.Ico (segmentK H i) (segmentK H (i + 1)) = q := by
    simpa [segmentPartition, segmentBlocks] using hqP
  subst hi
  -- the right end of this block is a member of `H`, hence exceeds `m`
  have hnthH : segmentK H (i + 1) ∈ H := by
    rw [rs_segK_succ H i]
    exact Nat.nth_mem_of_infinite hHinf i
  have hmlt : m < segmentK H (i + 1) := by
    have h1 : m - 1 < segmentK H (i + 1) := hmq1.2
    have h2 : segmentK H (i + 1) ≠ m := fun h => hmH (h ▸ hnthH)
    omega
  have hmq : m ∈ Set.Ico (segmentK H i) (segmentK H (i + 1)) := ⟨by have := hmq1.1; omega, hmlt⟩
  -- the finite side: the block of `Q_s` ending at `m`
  obtain ⟨j, hjs, hjm⟩ := rs_index_fin s hm
  have hsucc : segmentK (s : Set ℕ) (j + 1) = m := by
    rw [rs_segK_succ]
    exact hjm
  have hBlock : Set.Ico (segmentK (s : Set ℕ) j) (segmentK (s : Set ℕ) (j + 1)) ∈
      segmentFinitePartition s := by
    unfold segmentFinitePartition segmentBlocks
    exact ⟨j, by show j < s.card; exact hjs, rfl⟩
  have hlow : segmentK (s : Set ℕ) j < m := by
    rcases Nat.eq_zero_or_pos j with h0 | hpos
    · subst h0
      rw [rs_segK_zero]
      omega
    · obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
      rw [rs_segK_succ, ← hjm]
      exact rs_nth_lt_fin s (Nat.lt_succ_self j') hjs
  -- the block of `Q_s^*` containing `m - 1`, namely the block of index `j`
  have hp1star : Set.Ico (segmentK (s : Set ℕ) j) (segmentK (s : Set ℕ) (j + 1)) ∈
      partitionStar (segmentFinitePartition s) := by
    unfold partitionStar
    exact Set.mem_insert_of_mem _ hBlock
  -- the domain of `Q_s^*` contains `m`
  have hmle : m ≤ segmentK (s : Set ℕ) s.card := by
    obtain ⟨c, hc⟩ : ∃ c, s.card = c + 1 := ⟨s.card - 1, by omega⟩
    rw [rs_segK_card_succ s c hc, ← hjm]
    exact rs_nth_le_fin s (by omega) (by omega)
  have hDomStar : m ∈ partitionDom (partitionStar (segmentFinitePartition s)) := by
    unfold partitionStar partitionDom
    rw [Set.sUnion_insert]
    rcases lt_or_eq_of_le hmle with hlt | heq
    · apply Set.mem_union_right
      have : m ∈ partitionDom (segmentFinitePartition s) := by
        rw [rs_dom_seg]
        exact hlt
      exact this
    · apply Set.mem_union_left
      show m ∈ ({(partitionDom (segmentFinitePartition s)).ncard} : Set ℕ)
      rw [rs_dom_seg, Set.mem_singleton_iff, heq, ← Finset.coe_range, Set.ncard_coe_finset,
        Finset.card_range]
  -- the coarseness condition applied to the block of index `j`
  have hm1p1 : m - 1 ∈ Set.Ico (segmentK (s : Set ℕ) j) (segmentK (s : Set ℕ) (j + 1)) := by
    rw [Set.mem_Ico, hsucc]
    constructor <;> omega
  obtain ⟨R, hR, hEq⟩ := hcoar _ hp1star
  have hdomP : partitionDom (segmentPartition H) = Set.univ := hcov
  have hmem : m - 1 ∈ Set.Ico (segmentK (s : Set ℕ) j) (segmentK (s : Set ℕ) (j + 1)) ∩
      partitionDom (segmentPartition H) :=
    ⟨hm1p1, by rw [hdomP]; exact Set.mem_univ _⟩
  rw [hEq] at hmem
  obtain ⟨t, ⟨q', hq'R, rfl⟩, hmt⟩ := Set.mem_sUnion.1 hmem
  have hq'P : q' ∈ segmentPartition H := hR hq'R
  -- the unique block of `P_H` through `m - 1` is `q`
  have hqq : q' = Set.Ico (segmentK H i) (segmentK H (i + 1)) := by
    by_contra hne
    exact (Set.disjoint_left.1 (hdisj q' hq'P _ hqP hne)) hmt.1 hmq1
  have hmq' : m ∈ q' := by
    rw [hqq]
    exact hmq
  have hmem2 : m ∈ ⋃₀ ((fun q => q ∩ partitionDom (partitionStar (segmentFinitePartition s))) '' R) :=
    Set.mem_sUnion.2 ⟨q' ∩ partitionDom (partitionStar (segmentFinitePartition s)),
      ⟨q', hq'R, rfl⟩, ⟨hmq', hDomStar⟩⟩
  rw [← hEq] at hmem2
  have hmp1 : m ∈ Set.Ico (segmentK (s : Set ℕ) j) (segmentK (s : Set ℕ) (j + 1)) := hmem2.1
  rw [hsucc] at hmp1
  exact lt_irrefl m hmp1.2

/-! ### The theorem -/

/-- Halbeisen 12.S.ramsey_segmented. For all numbers `n` and `r` and every colouring `c` of the
segmented partitions of `ω` of size `n` with `r` colours, there is an infinite segmented partition `P`
of `ω` and one colour `k` that every member of the star-neighbourhood `⟨P⟩^(n)*` receives. -/
theorem ramsey_segmented_partitions (n r : ℕ) (c : Set (Set ℕ) → Fin r) :
    ∃ P ∈ segmentedPartitions, P.Infinite ∧ ∃ k : Fin r, ∀ Q ∈ segmentedStar P n, c Q = k := by
  have hr : 0 < r := Fin.pos (c ∅)
  have hOmInf : omegaDot.Infinite :=
    Set.infinite_of_forall_exists_gt (fun a => ⟨a + 1, Nat.succ_ne_zero a, Nat.lt_succ_self a⟩)
  have hOmIn : omegaDot ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hOmInf⟩
  -- Ramsey's theorem for the `n`-element subsets of the positive numbers, for the colouring of `s`
  -- by the colour of `Q_s`
  obtain ⟨H, hH, hHom⟩ := exists_infSubset_homogeneous n r hr omegaDot hOmIn
    (fun s => c (segmentFinitePartition s))
  obtain ⟨hHsub, hHinf⟩ := (mem_infSubsets_nat _ _).1 hH
  obtain ⟨k, hk⟩ := hHom
  refine ⟨segmentPartition H, segmentPartition_mem_segmentedPartitions hHsub hHinf,
    rs_segmentPartition_infinite H hHsub hHinf, k, ?_⟩
  rintro Q ⟨hQ, hcoar⟩
  obtain ⟨s, hs, hcard, rfl⟩ := hQ
  have hsH : (s : Set ℕ) ⊆ H := rs_star_subset H hHsub hHinf s hs hcoar
  have hmem : s ∈ finSubsets H n := ⟨hsH, hcard⟩
  exact hk s hmem

end Halbeisen
