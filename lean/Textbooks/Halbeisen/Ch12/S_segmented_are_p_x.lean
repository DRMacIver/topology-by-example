/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.segmented_are_p_x: the segmented partitions of ω as the partitions P_x

The item records that the set of segmented partitions of ω is exactly the family of partitions `P_x`, where
`x` ranges over the infinite subsets of the positive naturals. The statement is rendered with the glossary
notions `segmentedPartitions`, `segmentPartition`, `omegaDot` and `infSubsets`: the book's `[ω̇]^ω` is
`infSubsets omegaDot`, and the family `{P_x : x ∈ [ω̇]^ω}` is the image of that set under `segmentPartition`.
The standing hypotheses of `P_x` (that `x` is a subset of `ω̇` and is infinite) are carried by the domain
`infSubsets omegaDot`, so no hypothesis on `x` is added.

The book defines `⟨ω⟩^ω` as the set of all segmented partitions of ω; read literally the equation is then
false, since the one-block partition `{ω}` and the two-block partition `{[0, 5), [5, ω)}` are segmented
partitions of ω while every `P_x` has infinitely many blocks. The book's statement omits the condition carried
by the superscript ω (as in `(ω)^ω`) and by its remark that the blocks of a member of `⟨ω⟩^ω` are finite; we
assume it, taking the left-hand side to be the segmented partitions of ω with infinitely many blocks. Requiring
instead that every block be finite gives the same set: an infinite block has no maximum, so every other block
lies below its minimum and there are only finitely many blocks; conversely, finitely many finite blocks cannot
cover ω.

The proof has two directions. For an infinite `x` of positive numbers, the blocks of `P_x` are pairwise
distinct and nonempty, so there are infinitely many of them. Conversely, given a segmented partition with
infinitely many blocks, the least elements of its blocks form an infinite set `M` containing `0`; the blocks
are exactly the intervals between consecutive elements of `M`, and `M` minus `0` is the set `x` we need.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Two distinct blocks of a segmented family are ordered: every element of one lies below every element
of the other. -/
private lemma seg_block_order {P : Set (Set ℕ)} (hP : IsSegmentedPartition P) {p q : Set ℕ}
    (hp : p ∈ P) (hq : q ∈ P) (hpq : p ≠ q) :
    (∀ x ∈ p, ∀ y ∈ q, x < y) ∨ (∀ x ∈ q, ∀ y ∈ p, x < y) := by
  rcases hP p hp q hq hpq with ⟨a, ha, b, hb, hab⟩ | ⟨a, ha, b, hb, hab⟩
  · exact Or.inl fun x hx y hy => lt_of_le_of_lt (ha.2 hx) (lt_of_lt_of_le hab (hb.2 hy))
  · exact Or.inr fun x hx y hy => lt_of_le_of_lt (ha.2 hx) (lt_of_lt_of_le hab (hb.2 hy))

/-- The least element of a block of a partition lies in the block. -/
private lemma sInf_mem_block {P : Set (Set ℕ)} (hpart : IsPartition P) {B : Set ℕ} (hB : B ∈ P) :
    sInf B ∈ B :=
  Nat.sInf_mem (Set.ne_empty_iff_nonempty.1 fun h => hpart.1 (by rw [← h]; exact hB))

/-- Two blocks of a partition with the same least element are equal. -/
private lemma block_eq_of_sInf_eq {P : Set (Set ℕ)} (hpart : IsPartition P) {B C : Set ℕ}
    (hB : B ∈ P) (hC : C ∈ P) (h : sInf B = sInf C) : B = C := by
  by_contra hne
  refine Set.disjoint_left.1 (hpart.2 B hB C hC hne) (sInf_mem_block hpart hB) ?_
  rw [h]
  exact sInf_mem_block hpart hC

/-- In a segmented partition whose least elements are `e i` (for a strictly increasing enumeration `e` of
all of them), each block is the interval from its least element up to the next one. -/
private lemma block_eq_Ico {P : Set (Set ℕ)} (hpart : IsPartition P) (hseg : IsSegmentedPartition P)
    (hcov : ⋃₀ P = Set.univ) {e : ℕ → ℕ} (he : StrictMono e)
    (hmin : ∀ C ∈ P, ∃ j, sInf C = e j) (hsurj : ∀ j, ∃ C ∈ P, sInf C = e j)
    {B : Set ℕ} (hB : B ∈ P) {i : ℕ} (hi : sInf B = e i) :
    B = Set.Ico (e i) (e (i + 1)) := by
  ext n
  constructor
  · intro hn
    refine ⟨by rw [← hi]; exact Nat.sInf_le hn, ?_⟩
    by_contra hcon
    have hcon' : e (i + 1) ≤ n := not_lt.1 hcon
    obtain ⟨C, hC, hCi⟩ := hsurj (i + 1)
    have hBC : B ≠ C := by
      rintro rfl
      have := he.injective (hi.symm.trans hCi)
      omega
    rcases seg_block_order hseg hB hC hBC with h | h
    · have h1 := h n hn (sInf C) (sInf_mem_block hpart hC)
      rw [hCi] at h1
      omega
    · have h1 := h (sInf C) (sInf_mem_block hpart hC) (sInf B) (sInf_mem_block hpart hB)
      rw [hi, hCi] at h1
      have := he.lt_iff_lt.1 h1
      omega
  · rintro ⟨hle, hlt⟩
    have hn : n ∈ ⋃₀ P := by
      rw [hcov]
      exact Set.mem_univ n
    obtain ⟨D, hD, hnD⟩ := Set.mem_sUnion.1 hn
    obtain ⟨j, hj⟩ := hmin D hD
    have hjn : sInf D ≤ n := Nat.sInf_le hnD
    have hjle : j < i + 1 := by
      by_contra hc
      have := he.monotone (not_lt.1 hc)
      omega
    have hji : j = i := by
      rcases lt_trichotomy j i with h | h | h
      · exfalso
        have hne : sInf D ≠ sInf B := by
          rw [hj, hi]
          intro h'
          have := he.injective h'
          omega
        have hDB : D ≠ B := fun h' => hne (by rw [h'])
        rcases seg_block_order hseg hD hB hDB with h1 | h1
        · have := h1 n hnD (sInf B) (sInf_mem_block hpart hB)
          omega
        · have := h1 (sInf B) (sInf_mem_block hpart hB) (sInf D) (sInf_mem_block hpart hD)
          have hej := he h
          omega
      · exact h
      · omega
    have hDB : D = B := block_eq_of_sInf_eq hpart hD hB (by rw [hj, hi, hji])
    rw [← hDB]
    exact hnD

private lemma segmentK_zero' (x : Set ℕ) : segmentK x 0 = 0 := by
  simp [segmentK]

private lemma segmentK_succ' (x : Set ℕ) (i : ℕ) :
    segmentK x (i + 1) = Nat.nth (fun n => n ∈ x) i := by
  simp [segmentK]

/-- For an infinite set of positive numbers, the index sequence `segmentK x` is strictly increasing. -/
private lemma segmentK_strictMono' {x : Set ℕ} (hx : x ⊆ omegaDot) (hinf : x.Infinite) :
    StrictMono (segmentK x) := by
  have hn : (Set.ofPred fun n => n ∈ x).Infinite := hinf
  apply strictMono_nat_of_lt_succ
  intro i
  cases i with
  | zero =>
    rw [segmentK_zero', segmentK_succ']
    have hpos : Nat.nth (fun n => n ∈ x) 0 ≠ 0 := hx (Nat.nth_mem_of_infinite hn 0)
    exact Nat.pos_of_ne_zero hpos
  | succ i =>
    rw [segmentK_succ', segmentK_succ']
    exact Nat.nth_strictMono hn (Nat.lt_succ_self i)

/-- The family `P_x` of an infinite set of positive numbers has infinitely many blocks. -/
private lemma segmentPartition_infinite {x : Set ℕ} (hx : x ⊆ omegaDot) (hinf : x.Infinite) :
    (segmentPartition x).Infinite := by
  have hmono := segmentK_strictMono' hx hinf
  have hPx : segmentPartition x =
      (fun i => Set.Ico (segmentK x i) (segmentK x (i + 1))) '' Set.univ := rfl
  have hmem : ∀ i, Set.Ico (segmentK x i) (segmentK x (i + 1)) ∈ segmentPartition x := by
    intro i
    rw [hPx]
    exact Set.mem_image_of_mem _ (Set.mem_univ i)
  have hinj : Function.Injective (fun i => Set.Ico (segmentK x i) (segmentK x (i + 1))) := by
    intro i j hij
    by_contra hne
    have hiv := (Set.ext_iff.1 hij) (segmentK x i)
    have hi1 : segmentK x i < segmentK x (i + 1) := hmono (Nat.lt_succ_self i)
    have hj1 : segmentK x j < segmentK x (j + 1) := hmono (Nat.lt_succ_self j)
    rcases lt_or_gt_of_ne hne with h | h
    · have h1 : segmentK x (i + 1) ≤ segmentK x j := hmono.monotone (by omega)
      obtain ⟨h2, h3⟩ := Set.mem_Ico.1 (hiv.1 (Set.mem_Ico.2 ⟨le_rfl, hi1⟩))
      omega
    · have hjv := (Set.ext_iff.1 hij) (segmentK x j)
      have h1 : segmentK x (j + 1) ≤ segmentK x i := hmono.monotone (by omega)
      obtain ⟨h2, h3⟩ := Set.mem_Ico.1 (hjv.2 (Set.mem_Ico.2 ⟨le_rfl, hj1⟩))
      omega
  exact Set.infinite_of_injective_forall_mem hinj hmem

/-- Halbeisen 12.S.segmented_are_p_x. The segmented partitions of ω with infinitely many blocks are exactly
the partitions `P_x`, for infinite sets `x` of positive naturals. The condition `P.Infinite`
restores the superscript ω of `⟨ω⟩^ω`; see the module docstring. -/
theorem segmentedPartitions_eq_image_segmentPartition :
    {P ∈ segmentedPartitions | P.Infinite} = segmentPartition '' infSubsets omegaDot := by
  ext P
  constructor
  · rintro ⟨hP, hinf⟩
    obtain ⟨⟨hpart, hcov⟩, hseg⟩ : IsPartitionOf Set.univ P ∧ IsSegmentedPartition P := hP
    obtain ⟨M, hM⟩ : ∃ M : Set ℕ, M = (fun C : Set ℕ => sInf C) '' P := ⟨_, rfl⟩
    have hinjP : Set.InjOn (fun C : Set ℕ => sInf C) P := fun C hC D hD h =>
      block_eq_of_sInf_eq hpart hC hD h
    have hMinf : M.Infinite := by
      rw [hM]
      exact (Set.infinite_image_iff hinjP).2 hinf
    obtain ⟨e, he⟩ : ∃ e : ℕ → ℕ, e = Nat.nth (fun n => n ∈ M) := ⟨_, rfl⟩
    have hMinf' : (Set.ofPred fun n => n ∈ M).Infinite := hMinf
    have he_mono : StrictMono e := by
      rw [he]
      exact Nat.nth_strictMono hMinf'
    have he_range : Set.range e = M := by
      rw [he]
      exact Nat.range_nth_of_infinite hMinf'
    have h0M : (0 : ℕ) ∈ M := by
      have h0 : (0 : ℕ) ∈ ⋃₀ P := by
        rw [hcov]
        exact Set.mem_univ 0
      obtain ⟨B, hB, h0B⟩ := Set.mem_sUnion.1 h0
      have hBz : sInf B = 0 := Nat.eq_zero_of_le_zero (Nat.sInf_le h0B)
      rw [hM]
      exact ⟨B, hB, hBz⟩
    have he_zero : e 0 = 0 := by
      rw [he, Nat.nth_zero]
      exact Nat.sInf_eq_zero.2 (Or.inl h0M)
    have hmin : ∀ C ∈ P, ∃ j, sInf C = e j := by
      intro C hC
      have hmem : sInf C ∈ M := by
        rw [hM]
        exact ⟨C, hC, rfl⟩
      rw [← he_range] at hmem
      obtain ⟨j, hj⟩ := hmem
      exact ⟨j, hj.symm⟩
    have hsurj : ∀ j, ∃ C ∈ P, sInf C = e j := by
      intro j
      have hmem : e j ∈ M := by
        rw [← he_range]
        exact ⟨j, rfl⟩
      rw [hM] at hmem
      obtain ⟨C, hC, hCe⟩ := hmem
      exact ⟨C, hC, hCe⟩
    obtain ⟨x, hx⟩ : ∃ x : Set ℕ, x = M \ {0} := ⟨_, rfl⟩
    have hxmem : ∀ n, n ∈ x ↔ n ∈ M ∧ n ≠ 0 := by
      intro n
      rw [hx]
      simp
    have hxinf : x.Infinite := by
      rw [hx]
      exact Set.Infinite.sdiff hMinf (Set.finite_singleton 0)
    have hxsub : x ⊆ omegaDot := by
      intro n hn
      rw [hxmem] at hn
      exact hn.2
    have hk : ∀ i, segmentK x i = e i := by
      intro i
      cases i with
      | zero => rw [segmentK_zero', he_zero]
      | succ i =>
        rw [segmentK_succ']
        have hrange2 : Set.range (fun i => e (i + 1)) = x := by
          ext n
          constructor
          · rintro ⟨j, rfl⟩
            rw [hxmem]
            show e (j + 1) ∈ M ∧ e (j + 1) ≠ 0
            have hmem : e (j + 1) ∈ Set.range e := ⟨j + 1, rfl⟩
            rw [he_range] at hmem
            refine ⟨hmem, fun h0 => ?_⟩
            have hlt : e 0 < e (j + 1) := he_mono (Nat.succ_pos j)
            rw [he_zero] at hlt
            omega
          · intro hn
            rw [hxmem] at hn
            have hmem : n ∈ Set.range e := by
              rw [he_range]
              exact hn.1
            obtain ⟨k, hke⟩ := hmem
            cases k with
            | zero => exact absurd (hke.symm.trans he_zero) hn.2
            | succ k' => exact ⟨k', hke⟩
        have hnthrange : Set.range (Nat.nth fun n => n ∈ x) = x := Nat.range_nth_of_infinite hxinf
        have hmono1 : StrictMono (Nat.nth fun n => n ∈ x) := Nat.nth_strictMono hxinf
        have hmono2 : StrictMono (fun i => e (i + 1)) := by
          intro a b hab
          show e (a + 1) < e (b + 1)
          exact he_mono (by omega)
        have hrangeEq : Set.range (Nat.nth fun n => n ∈ x) = Set.range (fun i => e (i + 1)) := by
          rw [hnthrange, hrange2]
        have hEq := (StrictMono.range_inj_of_wellFoundedLT hmono1 hmono2).1 hrangeEq
        exact congrFun hEq i
    have hPx : segmentPartition x = P := by
      ext B
      constructor
      · intro hB
        have hB' : B ∈ (fun i => Set.Ico (segmentK x i) (segmentK x (i + 1))) '' Set.univ := hB
        obtain ⟨i, -, hi⟩ := hB'
        obtain ⟨C, hC, hCi⟩ := hsurj i
        have hCeq := block_eq_Ico hpart hseg hcov he_mono hmin hsurj hC hCi
        rw [← hi]
        show Set.Ico (segmentK x i) (segmentK x (i + 1)) ∈ P
        rw [hk i, hk (i + 1), ← hCeq]
        exact hC
      · intro hB
        obtain ⟨i, hi⟩ := hmin B hB
        have hBeq := block_eq_Ico hpart hseg hcov he_mono hmin hsurj hB hi
        show B ∈ (fun i => Set.Ico (segmentK x i) (segmentK x (i + 1))) '' Set.univ
        refine ⟨i, Set.mem_univ i, ?_⟩
        show Set.Ico (segmentK x i) (segmentK x (i + 1)) = B
        rw [hk i, hk (i + 1)]
        exact hBeq.symm
    exact ⟨x, (mem_infSubsets_nat _ _).2 ⟨hxsub, hxinf⟩, hPx⟩
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨hxsub, hxinf⟩ := (mem_infSubsets_nat _ _).1 hx
    exact Set.mem_sep (segmentPartition_mem_segmentedPartitions hxsub hxinf)
      (segmentPartition_infinite hxsub hxinf)

end Halbeisen
