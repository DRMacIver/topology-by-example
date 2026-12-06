/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.angle_p_x_n_star: star-neighbourhoods of segmented partitions built from sets

The item records how the star of a finite segmented partition `Q_s` is formed: for a finite set `s` of
positive numbers the star adds the block consisting of `Dom(Q_s)`, and that number is the largest element of
`s`. It then describes, for an infinite set `x` of positive numbers, the star-neighbourhood `⟨P_x⟩^(n)*`
through the `n`-element subsets `s` of `x`. The statements use the glossary notions `partitionStar`,
`segmentFinitePartition`, `segmentPartition`, `segmentedStar`, `infSubsets` and `omegaDot`; the number
`Dom(Q_s)` is read as `ncard` of the domain, as the glossary does. The hypothesis `s.Nonempty` is added
where `max(s)` occurs, as the glossary entry for `Q_s` prescribes.

The book's statement puts a star on the right-hand side only: it writes `⟨P_x⟩^(n)*` as the family of the
stars `Q_s^*`. By the book's definition the members of `⟨P_x⟩^(n)*` are unstarred partitions `Q` with `n`
blocks (those whose star is coarser than `P_x`), while each `Q_s^*` has `n + 1` blocks, so read literally the
identity fails (for `n = 1` and `k ∈ x`, the star of `Q_{k}` has two blocks). We assume the intended
identity `⟨P_x⟩^(n)* = {Q_s : s ∈ [x]^n}`. The other natural reading, that the stars of the members of
`⟨P_x⟩^(n)*` are exactly the `Q_s^*`, is equivalent to it because the star is injective on these partitions;
it is stated as a second theorem, so that the book's printed right-hand side also appears.

The proofs work with the increasing enumeration of the finite or infinite set: the blocks of `Q_s` are the
intervals between consecutive elements of `s`, starting from `0`, so their union is the initial segment
below the largest element of `s`. For the star-neighbourhood, a block of `Q_s^*` is a union of traces of
blocks of `P_x` exactly when every element of `s` is a breakpoint of `P_x`, which is the condition `s ⊆ x`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Helpers: the increasing enumeration of a set and the blocks built from it -/

private lemma segmentK_zero' (x : Set ℕ) : segmentK x 0 = 0 := by
  simp [segmentK]

private lemma segmentK_succ' (x : Set ℕ) (i : ℕ) :
    segmentK x (i + 1) = Nat.nth (fun n => n ∈ x) i := by
  simp [segmentK]

private lemma fin_hf (s : Finset ℕ) : (Set.ofPred (fun n : ℕ => n ∈ (s : Set ℕ))).Finite :=
  s.finite_toSet

private lemma fin_toFinset (s : Finset ℕ) : (fin_hf s).toFinset = s := by
  ext a
  simp

private lemma fin_card (s : Finset ℕ) : (fin_hf s).toFinset.card = s.card := by
  rw [fin_toFinset]

private lemma segmentK_zero_or_mem_inf {x : Set ℕ} (hinf : x.Infinite) (j : ℕ) :
    segmentK x j = 0 ∨ segmentK x j ∈ x := by
  have hn : (Set.ofPred (fun n => n ∈ x)).Infinite := hinf
  cases j with
  | zero => exact Or.inl (segmentK_zero' x)
  | succ j =>
    refine Or.inr ?_
    rw [segmentK_succ']
    exact Nat.nth_mem_of_infinite hn j

private lemma segmentK_mem_inf {x : Set ℕ} (hinf : x.Infinite) {a : ℕ} (ha : a ∈ x) :
    ∃ j, segmentK x j = a := by
  have hn : (Set.ofPred (fun n => n ∈ x)).Infinite := hinf
  have hr : Set.range (Nat.nth (fun n => n ∈ x)) = Set.ofPred (fun n => n ∈ x) :=
    Nat.range_nth_of_infinite hn
  have ha' : a ∈ Set.range (Nat.nth (fun n => n ∈ x)) := by
    rw [hr]
    exact ha
  obtain ⟨i, hi⟩ := ha'
  exact ⟨i + 1, by rw [segmentK_succ', hi]⟩

private lemma segmentK_strictMono_inf {x : Set ℕ} (hx : x ⊆ omegaDot) (hinf : x.Infinite) :
    StrictMono (segmentK x) := by
  have hn : (Set.ofPred (fun n => n ∈ x)).Infinite := hinf
  apply strictMono_nat_of_lt_succ
  intro i
  cases i with
  | zero =>
    rw [segmentK_zero', segmentK_succ']
    have hmem : Nat.nth (fun n => n ∈ x) 0 ∈ x := Nat.nth_mem_of_infinite hn 0
    exact Nat.pos_of_ne_zero (hx hmem)
  | succ i =>
    rw [segmentK_succ', segmentK_succ']
    exact Nat.nth_strictMono hn (Nat.lt_succ_self i)

private lemma iUnion_Ico_aux (f : ℕ → ℕ) (N : ℕ) (hf : MonotoneOn f (Set.Iic N)) (j1 : ℕ) :
    ∀ d : ℕ, j1 + d ≤ N →
      (⋃ j ∈ Set.Ico j1 (j1 + d), Set.Ico (f j) (f (j + 1))) = Set.Ico (f j1) (f (j1 + d)) := by
  intro d
  induction d with
  | zero =>
    intro _
    ext y
    simp
  | succ d ih =>
    intro hd
    have ih' := ih (by omega)
    have hA : f j1 ≤ f (j1 + d) :=
      hf (Set.mem_Iic.2 (by omega)) (Set.mem_Iic.2 (by omega)) (by omega)
    have hB : f (j1 + d) ≤ f (j1 + d + 1) :=
      hf (Set.mem_Iic.2 (by omega)) (Set.mem_Iic.2 (by omega)) (by omega)
    have hsplit : (⋃ j ∈ Set.Ico j1 (j1 + d + 1), Set.Ico (f j) (f (j + 1))) =
        (⋃ j ∈ Set.Ico j1 (j1 + d), Set.Ico (f j) (f (j + 1))) ∪
          Set.Ico (f (j1 + d)) (f (j1 + d + 1)) := by
      ext y
      simp only [Set.mem_iUnion, Set.mem_union, Set.mem_Ico, exists_prop]
      constructor
      · rintro ⟨j, ⟨h1, h2⟩, hy⟩
        by_cases hj : j < j1 + d
        · exact Or.inl ⟨j, ⟨h1, hj⟩, hy⟩
        · have hjeq : j = j1 + d := by omega
          subst hjeq
          exact Or.inr hy
      · rintro (⟨j, ⟨h1, h2⟩, hy⟩ | hy)
        · exact ⟨j, ⟨h1, by omega⟩, hy⟩
        · exact ⟨j1 + d, ⟨by omega, by omega⟩, hy⟩
    show (⋃ j ∈ Set.Ico j1 (j1 + d + 1), Set.Ico (f j) (f (j + 1))) =
      Set.Ico (f j1) (f (j1 + d + 1))
    rw [hsplit, ih', Set.Ico_union_Ico_eq_Ico hA hB]

private lemma iUnion_Ico_blocks (f : ℕ → ℕ) (N : ℕ) (hf : MonotoneOn f (Set.Iic N)) (j1 j2 : ℕ)
    (h12 : j1 ≤ j2) (hN : j2 ≤ N) :
    (⋃ j ∈ Set.Ico j1 j2, Set.Ico (f j) (f (j + 1))) = Set.Ico (f j1) (f j2) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h12
  exact iUnion_Ico_aux f N hf j1 d (by omega)

private lemma ncard_Iio_nat (m : ℕ) : (Set.Iio m).ncard = m := by
  rw [← Finset.coe_range, Set.ncard_coe_finset, Finset.card_range]

private lemma sUnion_image_inter_eq {α : Type*} (R : Set (Set α)) (D : Set α) :
    ⋃₀ ((fun q => q ∩ D) '' R) = (⋃₀ R) ∩ D := by
  ext y
  constructor
  · rintro ⟨_, ⟨q, hq, rfl⟩, hy⟩
    exact ⟨⟨q, hq, hy.1⟩, hy.2⟩
  · rintro ⟨⟨q, hq, hy⟩, hD⟩
    exact ⟨q ∩ D, ⟨q, hq, rfl⟩, hy, hD⟩

private lemma mem_segmentPartition_iff (x q : Set ℕ) :
    q ∈ segmentPartition x ↔ ∃ j, Set.Ico (segmentK x j) (segmentK x (j + 1)) = q := by
  unfold segmentPartition segmentBlocks
  simp

private lemma segmentK_fin_zero_or_mem (s : Finset ℕ) (i : ℕ) (hi : i ≤ s.card) :
    segmentK (s : Set ℕ) i = 0 ∨ segmentK (s : Set ℕ) i ∈ s := by
  cases i with
  | zero => exact Or.inl (segmentK_zero' _)
  | succ i =>
    refine Or.inr ?_
    rw [segmentK_succ']
    exact Finset.mem_coe.1 (Nat.nth_mem_of_lt_card (fin_hf s) (by rw [fin_card]; omega))

private lemma segmentK_fin_strictMonoOn (s : Finset ℕ) (hs : (s : Set ℕ) ⊆ omegaDot) :
    StrictMonoOn (segmentK (s : Set ℕ)) (Set.Iic s.card) := by
  intro i hi j hj hij
  have hi' : i ≤ s.card := hi
  have hj' : j ≤ s.card := hj
  obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
  rw [segmentK_succ']
  rcases Nat.eq_zero_or_pos i with rfl | hipos
  · rw [segmentK_zero']
    have hmem : Nat.nth (fun n => n ∈ (s : Set ℕ)) j' ∈ s :=
      Finset.mem_coe.1 (Nat.nth_mem_of_lt_card (fin_hf s) (by rw [fin_card]; omega))
    exact Nat.pos_of_ne_zero (hs (Finset.mem_coe.2 hmem))
  · obtain ⟨i', rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
    rw [segmentK_succ']
    exact Nat.nth_lt_nth_of_lt_card (fin_hf s) (by omega) (by rw [fin_card]; omega)

private lemma partitionDom_Qs (s : Finset ℕ) (hs : (s : Set ℕ) ⊆ omegaDot) :
    partitionDom (segmentFinitePartition s) = Set.Iio (segmentK (s : Set ℕ) s.card) := by
  have hmono : MonotoneOn (segmentK (s : Set ℕ)) (Set.Iic s.card) :=
    (segmentK_fin_strictMonoOn s hs).monotoneOn
  have hI : Set.Iio s.card = Set.Ico 0 s.card := by
    ext y
    simp
  have hU := iUnion_Ico_blocks (segmentK (s : Set ℕ)) s.card hmono 0 s.card (Nat.zero_le _) le_rfl
  have hfin : partitionDom (segmentFinitePartition s) =
      Set.Ico (segmentK (s : Set ℕ) 0) (segmentK (s : Set ℕ) s.card) := by
    unfold partitionDom segmentFinitePartition segmentBlocks
    rw [Set.sUnion_image, hI]
    exact hU
  rw [hfin, segmentK_zero']
  ext y
  simp

private lemma partitionDom_star_Qs (s : Finset ℕ) (hs : (s : Set ℕ) ⊆ omegaDot) :
    partitionDom (partitionStar (segmentFinitePartition s)) =
      {segmentK (s : Set ℕ) s.card} ∪ Set.Iio (segmentK (s : Set ℕ) s.card) := by
  have h := partitionDom_Qs s hs
  unfold partitionStar
  rw [partitionDom_Qs s hs, ncard_Iio_nat]
  unfold partitionDom
  rw [Set.sUnion_insert, ← partitionDom, h]

private lemma segmentK_fin_card (s : Finset ℕ) (hne : s.Nonempty) :
    segmentK (s : Set ℕ) s.card = s.max' hne := by
  have hpos : 0 < s.card := Finset.card_pos.2 hne
  obtain ⟨t, ht⟩ : ∃ t, s.card = t + 1 := ⟨s.card - 1, by omega⟩
  rw [ht, segmentK_succ']
  have hmem : Nat.nth (fun n => n ∈ (s : Set ℕ)) t ∈ s :=
    Finset.mem_coe.1 (Nat.nth_mem_of_lt_card (fin_hf s) (by rw [fin_card]; omega))
  refine le_antisymm (s.le_max' _ hmem) ?_
  apply Finset.max'_le
  intro y hy
  obtain ⟨j, hj, rfl⟩ := Nat.exists_lt_card_finite_nth_eq (fin_hf s) (Finset.mem_coe.2 hy)
  rw [fin_card] at hj
  exact Nat.nth_le_nth_of_lt_card (fin_hf s) (by omega) (by rw [fin_card]; omega)

/-- Halbeisen 12.S.angle_p_x_n_star. For every finite set `s` of positive numbers, the star of the
segmented partition `Q_s` is `Q_s` together with the block consisting of `Dom(Q_s)`. -/
theorem segmentFinitePartition_star_eq_insert_dom (s : Finset ℕ) (hs : (s : Set ℕ) ⊆ omegaDot) :
    partitionStar (segmentFinitePartition s) =
      insert {(partitionDom (segmentFinitePartition s)).ncard} (segmentFinitePartition s) := by
  have _hpos := hs
  rfl

/-- Halbeisen 12.S.angle_p_x_n_star. For a nonempty finite set `s` of positive numbers, the domain of
`Q_s` is the number `max(s)`. -/
theorem segmentFinitePartition_dom_card {s : Finset ℕ} (hs : (s : Set ℕ) ⊆ omegaDot) (hne : s.Nonempty) :
    (partitionDom (segmentFinitePartition s)).ncard = s.max' hne := by
  rw [partitionDom_Qs s hs, ncard_Iio_nat, segmentK_fin_card s hne]

/-- Halbeisen 12.S.angle_p_x_n_star. For a nonempty finite set `s` of positive numbers, the star of `Q_s`
is `Q_s` together with the block consisting of `max(s)`. -/
theorem segmentFinitePartition_star_eq_insert_max {s : Finset ℕ} (hs : (s : Set ℕ) ⊆ omegaDot)
    (hne : s.Nonempty) :
    partitionStar (segmentFinitePartition s) = insert {s.max' hne} (segmentFinitePartition s) := by
  rw [segmentFinitePartition_star_eq_insert_dom s hs, segmentFinitePartition_dom_card hs hne]

private lemma isCoarserThan_star_of_subset (x : Set ℕ) (hx : x ∈ infSubsets omegaDot) (s : Finset ℕ)
    (hsx : (s : Set ℕ) ⊆ x) :
    IsCoarserThan (partitionStar (segmentFinitePartition s)) (segmentPartition x) := by
  obtain ⟨hxsub, hinf⟩ := (mem_infSubsets_nat _ _).1 hx
  have hs : (s : Set ℕ) ⊆ omegaDot := hsx.trans hxsub
  have hmx : StrictMono (segmentK x) := segmentK_strictMono_inf hxsub hinf
  have hPdom : partitionDom (segmentPartition x) = Set.univ :=
    (segmentPartition_mem_segmentedPartitions hxsub hinf).1.2
  have hms : StrictMonoOn (segmentK (s : Set ℕ)) (Set.Iic s.card) :=
    segmentK_fin_strictMonoOn s hs
  have hD := partitionDom_star_Qs s hs
  have hran : ∀ i ≤ s.card, ∃ j, segmentK x j = segmentK (s : Set ℕ) i := by
    intro i hi
    rcases segmentK_fin_zero_or_mem s i hi with h0 | hmem
    · exact ⟨0, by rw [segmentK_zero', h0]⟩
    · exact segmentK_mem_inf hinf (hsx (Finset.mem_coe.2 hmem))
  unfold IsCoarserThan
  intro p hp
  rw [hPdom, Set.inter_univ]
  have hpD : p ⊆ partitionDom (partitionStar (segmentFinitePartition s)) :=
    Set.subset_sUnion_of_mem hp
  have key : ∃ R ⊆ segmentPartition x,
      (⋃₀ R) ∩ partitionDom (partitionStar (segmentFinitePartition s)) = p := by
    rcases Set.mem_insert_iff.1 hp with rfl | hp'
    · obtain ⟨j, hj⟩ := hran s.card le_rfl
      refine ⟨{Set.Ico (segmentK x j) (segmentK x (j + 1))}, ?_, ?_⟩
      · intro q hq
        rw [Set.mem_singleton_iff] at hq
        rw [hq]
        exact (mem_segmentPartition_iff x _).2 ⟨j, rfl⟩
      · rw [Set.sUnion_singleton, hD, hj, partitionDom_Qs s hs, ncard_Iio_nat]
        have hlt : segmentK x j < segmentK x (j + 1) := hmx (Nat.lt_succ_self j)
        rw [hj] at hlt
        ext y
        simp only [Set.mem_inter_iff, Set.mem_union, Set.mem_singleton_iff, Set.mem_Ico,
          Set.mem_Iio]
        omega
    · unfold segmentFinitePartition segmentBlocks at hp'
      obtain ⟨i, hi, hpi⟩ := hp'
      subst hpi
      have hi' : i < s.card := hi
      obtain ⟨j1, hj1⟩ := hran i (by omega)
      obtain ⟨j2, hj2⟩ := hran (i + 1) (by omega)
      have hlt : segmentK (s : Set ℕ) i < segmentK (s : Set ℕ) (i + 1) :=
        hms (Set.mem_Iic.2 (by omega)) (Set.mem_Iic.2 (by omega)) (Nat.lt_succ_self i)
      have hj12 : j1 < j2 := hmx.lt_iff_lt.1 (by rw [hj1, hj2]; exact hlt)
      have hU : (⋃₀ ((fun j => Set.Ico (segmentK x j) (segmentK x (j + 1))) '' Set.Ico j1 j2)) =
          Set.Ico (segmentK x j1) (segmentK x j2) := by
        rw [Set.sUnion_image]
        exact iUnion_Ico_blocks (segmentK x) j2 (hmx.monotone.monotoneOn _) j1 j2 hj12.le le_rfl
      refine ⟨(fun j => Set.Ico (segmentK x j) (segmentK x (j + 1))) '' Set.Ico j1 j2, ?_, ?_⟩
      · rintro q ⟨j, -, rfl⟩
        exact (mem_segmentPartition_iff x _).2 ⟨j, rfl⟩
      · rw [hU, hj1, hj2]
        exact Set.inter_eq_left.2 hpD
  obtain ⟨R, hR, hRp⟩ := key
  exact ⟨R, hR, by rw [sUnion_image_inter_eq, hRp]⟩

private lemma subset_of_isCoarserThan_star (x : Set ℕ) (hx : x ∈ infSubsets omegaDot) (s : Finset ℕ)
    (hs : (s : Set ℕ) ⊆ omegaDot)
    (hC : IsCoarserThan (partitionStar (segmentFinitePartition s)) (segmentPartition x)) :
    (s : Set ℕ) ⊆ x := by
  obtain ⟨hxsub, hinf⟩ := (mem_infSubsets_nat _ _).1 hx
  have hPdom : partitionDom (segmentPartition x) = Set.univ :=
    (segmentPartition_mem_segmentedPartitions hxsub hinf).1.2
  have hms : MonotoneOn (segmentK (s : Set ℕ)) (Set.Iic s.card) :=
    (segmentK_fin_strictMonoOn s hs).monotoneOn
  have hD := partitionDom_star_Qs s hs
  unfold IsCoarserThan at hC
  intro a ha
  by_contra hax
  have ha0 : a ≠ 0 := hs ha
  have ha' : a ∈ s := Finset.mem_coe.1 ha
  obtain ⟨u, hu, hnu⟩ := Nat.exists_lt_card_finite_nth_eq (fin_hf s) ha
  rw [fin_card] at hu
  have hk : segmentK (s : Set ℕ) (u + 1) = a := by
    rw [segmentK_succ', hnu]
  have ham : a ≤ segmentK (s : Set ℕ) s.card := by
    have := hms (Set.mem_Iic.2 (by omega : u + 1 ≤ s.card)) (Set.mem_Iic.2 le_rfl) (by omega)
    rwa [hk] at this
  have haD : a ∈ partitionDom (partitionStar (segmentFinitePartition s)) := by
    rw [hD, Set.mem_union, Set.mem_singleton_iff, Set.mem_Iio]
    omega
  obtain ⟨p, hp, hap⟩ := Set.mem_sUnion.1 haD
  have hap0 : a ∈ p := hap
  obtain ⟨R, hRsub, hRp⟩ := hC p hp
  rw [hPdom, Set.inter_univ, sUnion_image_inter_eq] at hRp
  rw [hRp] at hap
  obtain ⟨⟨q, hqR, haq⟩, -⟩ := hap
  obtain ⟨j, rfl⟩ := (mem_segmentPartition_iff x q).1 (hRsub hqR)
  have hne : segmentK x j ≠ a := by
    intro heq
    rcases segmentK_zero_or_mem_inf hinf j with h0 | hmem
    · exact ha0 (by rw [← heq]; exact h0)
    · exact hax (by rw [← heq]; exact hmem)
  have hlt : segmentK x j < a := lt_of_le_of_ne haq.1 hne
  have hA1 : a - 1 ∈ Set.Ico (segmentK x j) (segmentK x (j + 1)) :=
    ⟨by omega, by have := haq.2; omega⟩
  have hA1D : a - 1 ∈ partitionDom (partitionStar (segmentFinitePartition s)) := by
    rw [hD, Set.mem_union, Set.mem_Iio]
    right
    omega
  have hA1p : a - 1 ∈ p := by
    rw [hRp]
    exact ⟨⟨_, hqR, hA1⟩, hA1D⟩
  rcases Set.mem_insert_iff.1 hp with rfl | hp'
  · rw [Set.mem_singleton_iff] at hap0 hA1p
    omega
  · unfold segmentFinitePartition segmentBlocks at hp'
    obtain ⟨i, hi, hpi⟩ := hp'
    subst hpi
    have hi' : i < s.card := hi
    have hap' : segmentK (s : Set ℕ) i ≤ a ∧ a < segmentK (s : Set ℕ) (i + 1) := hap0
    have hA1p' : segmentK (s : Set ℕ) i ≤ a - 1 ∧ a - 1 < segmentK (s : Set ℕ) (i + 1) := hA1p
    have hi1 : i < u + 1 := by
      by_contra h
      have h' : u + 1 ≤ i := by omega
      have := hms (Set.mem_Iic.2 (by omega : u + 1 ≤ s.card)) (Set.mem_Iic.2 (by omega : i ≤ s.card))
        h'
      rw [hk] at this
      omega
    have hi2 : u + 1 < i + 1 := by
      by_contra h
      have h' : i + 1 ≤ u + 1 := by omega
      have := hms (Set.mem_Iic.2 (by omega : i + 1 ≤ s.card)) (Set.mem_Iic.2 (by omega : u + 1 ≤ s.card))
        h'
      rw [hk] at this
      omega
    omega

/-- Halbeisen 12.S.angle_p_x_n_star. For an infinite set `x` of positive numbers and every `n`, the
star-neighbourhood `⟨P_x⟩^(n)*` consists of the partitions `Q_s` for the `n`-element subsets `s` of `x`.
The book prints stars on the right-hand side; see the module docstring for the reading adopted. -/
theorem segmentedStar_segmentPartition (x : Set ℕ) (hx : x ∈ infSubsets omegaDot) (n : ℕ) :
    segmentedStar (segmentPartition x) n =
      segmentFinitePartition '' {s : Finset ℕ | (s : Set ℕ) ⊆ x ∧ s.card = n} := by
  have hxsub : x ⊆ omegaDot := ((mem_infSubsets_nat _ _).1 hx).1
  ext Q
  constructor
  · rintro ⟨hQ, hC⟩
    obtain ⟨s, hs, hcard, rfl⟩ := hQ
    exact ⟨s, ⟨subset_of_isCoarserThan_star x hx s hs hC, hcard⟩, rfl⟩
  · rintro ⟨s, ⟨hsx, hcard⟩, rfl⟩
    exact ⟨⟨s, hsx.trans hxsub, hcard, rfl⟩, isCoarserThan_star_of_subset x hx s hsx⟩

/-- Halbeisen 12.S.angle_p_x_n_star. For an infinite set `x` of positive numbers and every `n`, the stars
of the members of `⟨P_x⟩^(n)*` are exactly the stars `Q_s^*` for the `n`-element subsets `s` of `x`. -/
theorem image_partitionStar_segmentedStar_segmentPartition (x : Set ℕ) (hx : x ∈ infSubsets omegaDot)
    (n : ℕ) :
    partitionStar '' segmentedStar (segmentPartition x) n =
      (fun s : Finset ℕ => partitionStar (segmentFinitePartition s)) ''
        {s : Finset ℕ | (s : Set ℕ) ⊆ x ∧ s.card = n} := by
  rw [segmentedStar_segmentPartition x hx n, Set.image_image]

end Halbeisen
