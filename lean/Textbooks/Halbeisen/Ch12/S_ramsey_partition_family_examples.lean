/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.ramsey_partition_family_examples: the family of infinite partitions is a Ramsey partition-family

The item records as an obvious example that the family `(ω)^ω` of infinite partitions of `ω` is a Ramsey
partition-family. The statement applies the glossary predicate `IsRamseyPartitionFamily` to `omegaInfPartitions`.
That predicate contains the book's requirement that the family be complete, which the glossary keeps in the
predicate itself, and the requirement that the Maiden has no winning strategy in the partition game. No hypothesis
is added. The item's remaining text, about the families `(X)^ω` for an infinite partition `X` and about a
non-trivial example built from a Ramsey ultrafilter, is a separate item and is not stated in this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Elementary facts about partitions of `ω` -/

/-- Two numbers are in the same block of `P`. -/
private abbrev Blk (P : Set (Set ℕ)) (a b : ℕ) : Prop := ∃ p ∈ P, a ∈ p ∧ b ∈ p

private lemma cov_of {P : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P) (a : ℕ) : ∃ p ∈ P, a ∈ p := by
  have ha : a ∈ ⋃₀ P := by rw [hP.2]; exact Set.mem_univ a
  exact Set.mem_sUnion.mp ha

private lemma eq_of_mem {P : Set (Set ℕ)} (hP : IsPartition P) {p q : Set ℕ} (hp : p ∈ P) (hq : q ∈ P)
    {a : ℕ} (hap : a ∈ p) (haq : a ∈ q) : p = q := by
  by_contra h
  exact Set.disjoint_left.mp (hP.2 p hp q hq h) hap haq

private lemma dom_univ {P : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P) : partitionDom P = Set.univ := hP.2

private lemma partition_of_uniq {Y : Set (Set ℕ)} (hne : ∀ q ∈ Y, q.Nonempty)
    (huniq : ∀ q₁ ∈ Y, ∀ q₂ ∈ Y, ∀ t, t ∈ q₁ → t ∈ q₂ → q₁ = q₂) (hcov : ∀ t, ∃ q ∈ Y, t ∈ q) :
    IsPartitionOf Set.univ Y := by
  refine ⟨⟨?_, ?_⟩, Set.eq_univ_of_forall fun t => ?_⟩
  · intro h
    obtain ⟨t, ht⟩ := hne ∅ h
    simp at ht
  · intro p hp q hq hpq
    rw [Set.disjoint_left]
    intro t htp htq
    exact hpq (huniq p hp q hq t htp htq)
  · obtain ⟨q, hq, htq⟩ := hcov t
    exact Set.mem_sUnion.mpr ⟨q, hq, htq⟩

private lemma blk_of_coarser {P Q : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P)
    (hQ : IsPartitionOf Set.univ Q) (h : IsCoarserThan P Q) {a b : ℕ} (hab : Blk Q a b) : Blk P a b := by
  obtain ⟨q0, hq0, haq0, hbq0⟩ := hab
  obtain ⟨p, hp, hap⟩ := cov_of hP a
  obtain ⟨R, hRQ, hpR⟩ := h p hp
  have hpR' : p = ⋃₀ R := by
    simpa only [dom_univ hQ, dom_univ hP, Set.inter_univ, Set.image_id'] using hpR
  have haR : a ∈ ⋃₀ R := by rw [← hpR']; exact hap
  obtain ⟨q, hqR, haq⟩ := Set.mem_sUnion.mp haR
  have hqq0 : q = q0 := eq_of_mem hQ.1 (hRQ hqR) hq0 haq haq0
  refine ⟨p, hp, hap, ?_⟩
  rw [hpR']
  exact Set.mem_sUnion.mpr ⟨q, hqR, by rw [hqq0]; exact hbq0⟩

private lemma coarser_of_blk {P Q : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P)
    (hQ : IsPartitionOf Set.univ Q) (h : ∀ a b, Blk Q a b → Blk P a b) : IsCoarserThan P Q := by
  intro p hp
  have key : p = ⋃₀ {q | q ∈ Q ∧ ∃ t ∈ q, t ∈ p} := by
    ext t
    constructor
    · intro ht
      obtain ⟨q, hq, htq⟩ := cov_of hQ t
      exact Set.mem_sUnion.mpr ⟨q, ⟨hq, t, htq, ht⟩, htq⟩
    · intro ht
      obtain ⟨q, ⟨hqQ, s, hsq, hsp⟩, htq⟩ := Set.mem_sUnion.mp ht
      obtain ⟨p', hp', hsp', htp'⟩ := h s t ⟨q, hqQ, hsq, htq⟩
      rw [eq_of_mem hP.1 hp' hp hsp' hsp] at htp'
      exact htp'
  refine ⟨{q | q ∈ Q ∧ ∃ t ∈ q, t ∈ p}, fun q hq => hq.1, ?_⟩
  simp only [dom_univ hP, dom_univ hQ, Set.inter_univ, Set.image_id']
  exact key

private lemma coarser_of_prec {P X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X)
    (h : PrecEqPartition P X) : IsCoarserThan P X := by
  intro p hp
  obtain ⟨x, hx, hxp⟩ := h p hp
  refine ⟨{x}, Set.singleton_subset_iff.mpr hx, ?_⟩
  simp only [dom_univ hX, Set.inter_univ, Set.image_singleton, Set.sUnion_singleton]
  exact hxp.symm

private lemma coarser_of_union {Y X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X)
    (hY : partitionDom Y = Set.univ) (h : ∀ q ∈ Y, ∃ R ⊆ X, q = ⋃₀ R) : IsCoarserThan Y X := by
  intro q hq
  obtain ⟨R, hRX, hqR⟩ := h q hq
  refine ⟨R, hRX, ?_⟩
  simp only [dom_univ hX, hY, Set.inter_univ, Set.image_id']
  exact hqR

private lemma key_trace {P X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X) (hC : IsCoarserThan P X)
    {p x : Set ℕ} (hp : p ∈ P) (hx : x ∈ X) (hxp : (x ∩ p).Nonempty) :
    x ∩ partitionDom P ⊆ p := by
  obtain ⟨R, hRX, hpR⟩ := hC p hp
  rw [dom_univ hX, Set.inter_univ] at hpR
  obtain ⟨t, htx, htp⟩ := hxp
  rw [hpR] at htp
  obtain ⟨s, ⟨q, hqR, rfl⟩, hts⟩ := Set.mem_sUnion.mp htp
  have hxq : q = x := eq_of_mem hX.1 (hRX hqR) hx hts.1 htx
  have hxR : x ∈ R := by rw [← hxq]; exact hqR
  intro s hs
  rw [hpR]
  exact Set.mem_sUnion.mpr ⟨x ∩ partitionDom P, ⟨x, hxR, rfl⟩, hs⟩

/-- The sets of an infinite partition that avoid a finite set `D` form an infinite family. -/
private lemma infinite_outside {X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X) (hXi : X.Infinite)
    {D : Set ℕ} (hD : D.Finite) : {x | x ∈ X ∧ x ∩ D = ∅}.Infinite := by
  have hfin : {x | x ∈ X ∧ (x ∩ D).Nonempty}.Finite := by
    have hsub : {x | x ∈ X ∧ (x ∩ D).Nonempty} ⊆ ⋃ t ∈ D, {x | x ∈ X ∧ t ∈ x} := by
      rintro x ⟨hxX, t, htx, htD⟩
      exact Set.mem_biUnion htD ⟨hxX, htx⟩
    refine Set.Finite.subset (hD.biUnion fun t _ => ?_) hsub
    exact Set.Subsingleton.finite (fun x hx y hy => eq_of_mem hX.1 hx.1 hy.1 hx.2 hy.2)
  have heq : {x | x ∈ X ∧ x ∩ D = ∅} = X \ {x | x ∈ X ∧ (x ∩ D).Nonempty} := by
    ext x
    constructor
    · rintro ⟨hx, hxD⟩
      refine ⟨hx, fun hh => ?_⟩
      obtain ⟨t, ht⟩ := hh.2
      simp [hxD] at ht
    · rintro ⟨hx, hh⟩
      refine ⟨hx, ?_⟩
      by_contra hne
      exact hh ⟨hx, Set.ne_empty_iff_nonempty.mp hne⟩
  rw [heq]
  exact hXi.sdiff hfin

/-! ### The Death move in the partition game -/

/-- The Death move built from a partition `P` and an infinite partition `X`: the unions of the `X`-blocks meeting a
block of `P`, together with the blocks of `X` that avoid the domain of `P`. -/
private def deathMoveOf (P X : Set (Set ℕ)) : Set (Set ℕ) :=
  (fun p => ⋃₀ {x | x ∈ X ∧ (x ∩ p).Nonempty}) '' P ∪ {x | x ∈ X ∧ x ∩ partitionDom P = ∅}

private lemma mem_deathOf_iff {P X : Set (Set ℕ)} {q : Set ℕ} :
    q ∈ deathMoveOf P X ↔ (∃ p ∈ P, ⋃₀ {x | x ∈ X ∧ (x ∩ p).Nonempty} = q) ∨
      (q ∈ X ∧ q ∩ partitionDom P = ∅) := Iff.rfl

private lemma deathOf_mem {P X : Set (Set ℕ)} (hPp : IsPartition P) (hPf : (partitionDom P).Finite)
    (hX : X ∈ omegaInfPartitions) (hC : IsCoarserThan P X) :
    deathMoveOf P X ∈ omegaInfPartitions ∧ PrecEqPartition P (deathMoveOf P X) ∧
      IsCoarserThan (deathMoveOf P X) X := by
  obtain ⟨hXp, hXi⟩ := hX
  have hpD : ∀ p ∈ P, p ⊆ partitionDom P := fun p hp t ht => Set.mem_sUnion_of_mem ht hp
  have hA_sup : ∀ p ∈ P, ∀ t ∈ p, t ∈ ⋃₀ {x | x ∈ X ∧ (x ∩ p).Nonempty} := by
    intro p hp t htp
    obtain ⟨x, hxX, htx⟩ := cov_of hXp t
    exact Set.mem_sUnion.mpr ⟨x, ⟨hxX, t, htx, htp⟩, htx⟩
  have hA_D : ∀ p ∈ P, ⋃₀ {x | x ∈ X ∧ (x ∩ p).Nonempty} ∩ partitionDom P = p := by
    intro p hp
    ext t
    constructor
    · rintro ⟨ht, htD⟩
      obtain ⟨x, ⟨hxX, s, hsx, hsp⟩, htx⟩ := Set.mem_sUnion.mp ht
      exact (key_trace hXp hC hp hxX ⟨s, hsx, hsp⟩ : x ∩ partitionDom P ⊆ p) ⟨htx, htD⟩
    · intro ht
      exact ⟨hA_sup p hp t ht, hpD p hp ht⟩
  have hA_hit : ∀ p ∈ P, ∀ t ∈ ⋃₀ {x | x ∈ X ∧ (x ∩ p).Nonempty},
      ∃ x ∈ X, t ∈ x ∧ (x ∩ partitionDom P).Nonempty := by
    intro p hp t ht
    obtain ⟨x, ⟨hxX, s, hsx, hsp⟩, htx⟩ := Set.mem_sUnion.mp ht
    exact ⟨x, hxX, htx, s, hsx, hpD p hp hsp⟩
  have hA_uniq : ∀ p1 ∈ P, ∀ p2 ∈ P, ∀ t, t ∈ ⋃₀ {x | x ∈ X ∧ (x ∩ p1).Nonempty} →
      t ∈ ⋃₀ {x | x ∈ X ∧ (x ∩ p2).Nonempty} → p1 = p2 := by
    intro p1 hp1 p2 hp2 t h1 h2
    obtain ⟨x1, ⟨hx1, s1, hs1x, hs1p⟩, htx1⟩ := Set.mem_sUnion.mp h1
    obtain ⟨x2, ⟨hx2, s2, hs2x, hs2p⟩, htx2⟩ := Set.mem_sUnion.mp h2
    have hx : x1 = x2 := eq_of_mem hXp.1 hx1 hx2 htx1 htx2
    have hs1x2 : s1 ∈ x2 := by rw [← hx]; exact hs1x
    have hs1in : s1 ∈ p2 :=
      key_trace hXp hC hp2 hx2 ⟨s2, hs2x, hs2p⟩ (show s1 ∈ x2 ∩ partitionDom P from
        ⟨hs1x2, hpD p1 hp1 hs1p⟩)
    exact eq_of_mem hPp hp1 hp2 hs1p hs1in
  have hY_uniq : ∀ q1 ∈ deathMoveOf P X, ∀ q2 ∈ deathMoveOf P X, ∀ t, t ∈ q1 → t ∈ q2 → q1 = q2 := by
    intro q1 hq1 q2 hq2 t ht1 ht2
    rw [mem_deathOf_iff] at hq1 hq2
    rcases hq1 with ⟨p1, hp1, rfl⟩ | ⟨hq1X, hq1D⟩ <;> rcases hq2 with ⟨p2, hp2, rfl⟩ | ⟨hq2X, hq2D⟩
    · rw [hA_uniq p1 hp1 p2 hp2 t ht1 ht2]
    · exfalso
      obtain ⟨x1, hx1X, htx1, s, hs1, hsD⟩ := hA_hit p1 hp1 t ht1
      have hx : x1 = q2 := eq_of_mem hXp.1 hx1X hq2X htx1 ht2
      have hs' : s ∈ q2 ∩ partitionDom P := ⟨by rw [← hx]; exact hs1, hsD⟩
      rw [hq2D] at hs'
      simp at hs'
    · exfalso
      obtain ⟨x2, hx2X, htx2, s, hs2, hsD⟩ := hA_hit p2 hp2 t ht2
      have hx : q1 = x2 := eq_of_mem hXp.1 hq1X hx2X ht1 htx2
      have hs' : s ∈ q1 ∩ partitionDom P := ⟨by rw [hx]; exact hs2, hsD⟩
      rw [hq1D] at hs'
      simp at hs'
    · exact eq_of_mem hXp.1 hq1X hq2X ht1 ht2
  have hY_part : IsPartitionOf Set.univ (deathMoveOf P X) := by
    apply partition_of_uniq
    · intro q hq
      rw [mem_deathOf_iff] at hq
      rcases hq with ⟨p, hp, rfl⟩ | ⟨hqX, _⟩
      · obtain ⟨t, ht⟩ := Set.ne_empty_iff_nonempty.mp (fun h => hPp.1 (h ▸ hp))
        exact ⟨t, hA_sup p hp t ht⟩
      · exact Set.ne_empty_iff_nonempty.mp (fun h => hXp.1.1 (h ▸ hqX))
    · exact hY_uniq
    · intro t
      obtain ⟨x, hxX, htx⟩ := cov_of hXp t
      by_cases hxD : (x ∩ partitionDom P).Nonempty
      · obtain ⟨s, hsx, hsD⟩ := hxD
        obtain ⟨p, hp, hsp⟩ := Set.mem_sUnion.mp hsD
        exact ⟨⋃₀ {x | x ∈ X ∧ (x ∩ p).Nonempty}, mem_deathOf_iff.mpr (Or.inl ⟨p, hp, rfl⟩),
          Set.mem_sUnion.mpr ⟨x, ⟨hxX, s, hsx, hsp⟩, htx⟩⟩
      · exact ⟨x, mem_deathOf_iff.mpr (Or.inr ⟨hxX, Set.not_nonempty_iff_eq_empty.mp hxD⟩), htx⟩
  have hY_inf : (deathMoveOf P X).Infinite :=
    Set.Infinite.mono (fun x hx => mem_deathOf_iff.mpr (Or.inr hx)) (infinite_outside hXp hXi hPf)
  refine ⟨show IsPartitionOf Set.univ (deathMoveOf P X) ∧ (deathMoveOf P X).Infinite from
    ⟨hY_part, hY_inf⟩, ?_, ?_⟩
  · intro p hp
    exact ⟨⋃₀ {x | x ∈ X ∧ (x ∩ p).Nonempty}, mem_deathOf_iff.mpr (Or.inl ⟨p, hp, rfl⟩), hA_D p hp⟩
  · apply coarser_of_union hXp (dom_univ hY_part)
    intro q hq
    rw [mem_deathOf_iff] at hq
    rcases hq with ⟨p, _, rfl⟩ | ⟨hqX, _⟩
    · exact ⟨{x | x ∈ X ∧ (x ∩ p).Nonempty}, fun x hx => hx.1, rfl⟩
    · exact ⟨{q}, Set.singleton_subset_iff.mpr hqX, (Set.sUnion_singleton q).symm⟩

/-! ### The star operation and the partition `P` of the Maiden's finite move -/

private lemma star_facts {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    ∃ n, partitionDom S = Set.Iio n ∧ partitionStar S = insert {n} S ∧
      IsPartition (partitionStar S) ∧ partitionDom (partitionStar S) = Set.Iio (n + 1) := by
  obtain ⟨hSp, n, hn⟩ := hS
  have hcard : (partitionDom S).ncard = n := by rw [hn, Set.ncard_Iio_nat]
  have hstar : partitionStar S = insert {n} S := by
    unfold partitionStar
    rw [hcard]
  have hsub : ∀ q ∈ S, q ⊆ Set.Iio n := fun q hq t ht => by
    have h : t ∈ partitionDom S := Set.mem_sUnion_of_mem ht hq
    rw [hn] at h
    exact h
  have hPart : IsPartition (insert {n} S) := by
    refine ⟨?_, ?_⟩
    · rintro (h | h)
      · exact (Set.singleton_nonempty n).ne_empty h.symm
      · exact hSp.1 h
    · intro p hp q hq hpq
      rcases hp with rfl | hp <;> rcases hq with rfl | hq
      · exact absurd rfl hpq
      · exact Set.disjoint_singleton_left.mpr (fun h => lt_irrefl n (hsub q hq h))
      · exact Set.disjoint_singleton_right.mpr (fun h => lt_irrefl n (hsub p hp h))
      · exact hSp.2 p hp q hq hpq
  have hdom : partitionDom (partitionStar S) = Set.Iio (n + 1) := by
    rw [hstar]
    show ⋃₀ (insert {n} S) = Set.Iio (n + 1)
    rw [Set.sUnion_insert]
    show {n} ∪ partitionDom S = Set.Iio (n + 1)
    rw [hn]
    ext t
    simp only [Set.mem_union, Set.mem_singleton_iff, Set.mem_Iio]
    omega
  refine ⟨n, hn, hstar, ?_, hdom⟩
  rw [hstar]
  exact hPart


/-! ### The family `(ω)^ω` is complete -/

/-- The blocks of the pairing family: the unions of the pairs `f (2i), f (2i+1)` of blocks, and the blocks of `X`
outside the sequence `f`. -/
private def pairY (f : ℕ → Set ℕ) (X : Set (Set ℕ)) : Set (Set ℕ) :=
  Set.range (fun i => f (2 * i) ∪ f (2 * i + 1)) ∪ {x | x ∈ X ∧ ∀ k, x ≠ f k}

private lemma pairY_part {X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X) {f : ℕ → Set ℕ}
    (hfX : ∀ k, f k ∈ X) (hfi : Function.Injective f) : IsPartitionOf Set.univ (pairY f X) := by
  have hne : ∀ k, f k ≠ ∅ := fun k h => hX.1.1 (h ▸ hfX k)
  have huX : ∀ a b, ∀ t, t ∈ f a → t ∈ f b → a = b := fun a b t ha hb =>
    hfi (eq_of_mem hX.1 (hfX a) (hfX b) ha hb)
  refine partition_of_uniq ?_ ?_ ?_
  · rintro q (⟨i, rfl⟩ | ⟨hqX, _⟩)
    · obtain ⟨t, ht⟩ := Set.ne_empty_iff_nonempty.mp (hne (2 * i))
      exact ⟨t, Set.mem_union_left _ ht⟩
    · exact Set.ne_empty_iff_nonempty.mp (fun h => hX.1.1 (h ▸ hqX))
  · intro q1 hq1 q2 hq2 t ht1 ht2
    rcases hq1 with ⟨i, rfl⟩ | ⟨hq1X, hq1W⟩ <;> rcases hq2 with ⟨j, rfl⟩ | ⟨hq2X, hq2W⟩
    · have hij : i = j := by
        rcases ht1 with h1 | h1 <;> rcases ht2 with h2 | h2
        · have := huX _ _ t h1 h2; omega
        · have := huX _ _ t h1 h2; omega
        · have := huX _ _ t h1 h2; omega
        · have := huX _ _ t h1 h2; omega
      rw [hij]
    · exfalso
      rcases ht1 with h1 | h1
      · exact hq2W (2 * i) (eq_of_mem hX.1 hq2X (hfX _) ht2 h1)
      · exact hq2W (2 * i + 1) (eq_of_mem hX.1 hq2X (hfX _) ht2 h1)
    · exfalso
      rcases ht2 with h2 | h2
      · exact hq1W (2 * j) (eq_of_mem hX.1 hq1X (hfX _) ht1 h2)
      · exact hq1W (2 * j + 1) (eq_of_mem hX.1 hq1X (hfX _) ht1 h2)
    · exact eq_of_mem hX.1 hq1X hq2X ht1 ht2
  · intro t
    obtain ⟨x, hxX, htx⟩ := cov_of hX t
    by_cases hx : ∃ k, f k = x
    · obtain ⟨k, rfl⟩ := hx
      obtain ⟨i, hi⟩ : ∃ i, k = 2 * i ∨ k = 2 * i + 1 := ⟨k / 2, by omega⟩
      refine ⟨f (2 * i) ∪ f (2 * i + 1), Or.inl ⟨i, rfl⟩, ?_⟩
      rcases hi with rfl | rfl
      · exact Set.mem_union_left _ htx
      · exact Set.mem_union_right _ htx
    · exact ⟨x, Or.inr ⟨hxX, fun k hk => hx ⟨k, hk.symm⟩⟩, htx⟩

private lemma pairY_infinite {X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X) {f : ℕ → Set ℕ}
    (hfX : ∀ k, f k ∈ X) (hfi : Function.Injective f) : (pairY f X).Infinite := by
  have huX : ∀ a b, ∀ t, t ∈ f a → t ∈ f b → a = b := fun a b t ha hb =>
    hfi (eq_of_mem hX.1 (hfX a) (hfX b) ha hb)
  have hinj : Function.Injective (fun i => f (2 * i) ∪ f (2 * i + 1)) := by
    intro i j h
    dsimp only at h
    obtain ⟨t, ht⟩ := Set.ne_empty_iff_nonempty.mp (fun h0 => hX.1.1 (h0 ▸ hfX (2 * i)))
    have ht' : t ∈ f (2 * j) ∪ f (2 * j + 1) := h ▸ Set.mem_union_left _ ht
    rcases ht' with h2 | h2
    · have := huX _ _ t ht h2; omega
    · have := huX _ _ t ht h2; omega
  exact Set.Infinite.mono Set.subset_union_left (Set.infinite_range_of_injective hinj)

private lemma pairY_coarser {X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X) {f : ℕ → Set ℕ}
    (hfX : ∀ k, f k ∈ X) (hfi : Function.Injective f) : IsCoarserThan (pairY f X) X := by
  refine coarser_of_union hX (dom_univ (pairY_part hX hfX hfi)) ?_
  rintro q (⟨i, rfl⟩ | ⟨hqX, _⟩)
  · refine ⟨{f (2 * i), f (2 * i + 1)}, ?_, (Set.sUnion_pair _ _).symm⟩
    exact Set.insert_subset_iff.mpr ⟨hfX _, Set.singleton_subset_iff.mpr (hfX _)⟩
  · exact ⟨{q}, Set.singleton_subset_iff.mpr hqX, (Set.sUnion_singleton q).symm⟩

private lemma Iio_ne (n : ℕ) : (Set.Iio (n + 1)).Nonempty := ⟨0, Nat.succ_pos n⟩

/-- The blocks of the meet with `D`: the part `B` of `D` and the blocks of `X` meeting it, and the blocks avoiding it. -/
private def meetB (X : Set (Set ℕ)) (D : Set ℕ) : Set ℕ := D ∪ ⋃₀ {x | x ∈ X ∧ (x ∩ D).Nonempty}

private def meetO (X : Set (Set ℕ)) (D : Set ℕ) : Set (Set ℕ) := {x | x ∈ X ∧ x ∩ D = ∅}

private def meetT (X : Set (Set ℕ)) (D : Set ℕ) : Set (Set ℕ) := insert (meetB X D) (meetO X D)

private lemma mem_meetT {X : Set (Set ℕ)} {D : Set ℕ} {q : Set ℕ} :
    q ∈ meetT X D ↔ q = meetB X D ∨ q ∈ meetO X D := Iff.rfl

private lemma meetB_eq (X : Set (Set ℕ)) (D : Set ℕ) (hX : IsPartitionOf Set.univ X) :
    meetB X D = ⋃₀ {x | x ∈ X ∧ (x ∩ D).Nonempty} := by
  ext t
  constructor
  · rintro (htD | ⟨x, hx, htx⟩)
    · obtain ⟨x, hxX, htx⟩ := cov_of hX t
      exact Set.mem_sUnion.mpr ⟨x, ⟨hxX, t, htx, htD⟩, htx⟩
    · exact Set.mem_sUnion.mpr ⟨x, hx, htx⟩
  · intro ht
    obtain ⟨x, hx, htx⟩ := Set.mem_sUnion.mp ht
    exact Or.inr ⟨x, hx, htx⟩

private lemma meetT_part {X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X) {D : Set ℕ} (hD : D.Nonempty) :
    IsPartitionOf Set.univ (meetT X D) := by
  have hBne : (meetB X D).Nonempty := by
    obtain ⟨d, hd⟩ := hD
    exact ⟨d, Or.inl hd⟩
  have hBO : ∀ t, t ∈ meetB X D → ∀ x ∈ meetO X D, t ∈ x → False := by
    intro t ht x hx htx
    obtain ⟨hxX, hxD⟩ := hx
    rcases ht with htD | ⟨x', ⟨hx'X, s, hsx', hsD⟩, htx'⟩
    · have hmem : t ∈ x ∩ D := ⟨htx, htD⟩
      rw [hxD] at hmem
      simp at hmem
    · have hxx : x' = x := eq_of_mem hX.1 hx'X hxX htx' htx
      have hmem : s ∈ x ∩ D := ⟨by rw [← hxx]; exact hsx', hsD⟩
      rw [hxD] at hmem
      simp at hmem
  refine partition_of_uniq ?_ ?_ ?_
  · intro q hq
    rcases mem_meetT.mp hq with rfl | hqO
    · exact hBne
    · exact Set.ne_empty_iff_nonempty.mp (fun h => hX.1.1 (h ▸ hqO.1))
  · intro q1 hq1 q2 hq2 t ht1 ht2
    rcases mem_meetT.mp hq1 with rfl | hq1O <;> rcases mem_meetT.mp hq2 with rfl | hq2O
    · rfl
    · exact (hBO t ht1 q2 hq2O ht2).elim
    · exact (hBO t ht2 q1 hq1O ht1).elim
    · exact eq_of_mem hX.1 hq1O.1 hq2O.1 ht1 ht2
  · intro t
    by_cases htD : t ∈ D
    · exact ⟨meetB X D, mem_meetT.mpr (Or.inl rfl), Or.inl htD⟩
    · obtain ⟨x, hxX, htx⟩ := cov_of hX t
      by_cases hxD : (x ∩ D).Nonempty
      · exact ⟨meetB X D, mem_meetT.mpr (Or.inl rfl), Or.inr ⟨x, ⟨hxX, hxD⟩, htx⟩⟩
      · exact ⟨x, mem_meetT.mpr (Or.inr ⟨hxX, Set.not_nonempty_iff_eq_empty.mp hxD⟩), htx⟩

private lemma meetT_coarser_X {X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X) {D : Set ℕ}
    (hD : D.Nonempty) : IsCoarserThan (meetT X D) X := by
  refine coarser_of_union hX (dom_univ (meetT_part hX hD)) ?_
  intro q hq
  rcases mem_meetT.mp hq with rfl | hqO
  · exact ⟨{x | x ∈ X ∧ (x ∩ D).Nonempty}, fun x hx => hx.1, meetB_eq X D hX⟩
  · exact ⟨{q}, Set.singleton_subset_iff.mpr hqO.1, (Set.sUnion_singleton q).symm⟩

private lemma meetT_coarser_S {X S : Set (Set ℕ)} {n : ℕ} (hX : IsPartitionOf Set.univ X)
    (hn : partitionDom S = Set.Iio n) : IsCoarserThan (meetT X (Set.Iio (n + 1))) S := by
  have hTU := meetT_part hX (Iio_ne n)
  have hsubD : partitionDom S ⊆ Set.Iio (n + 1) := by
    rw [hn]
    exact Set.Iio_subset_Iio (by omega)
  intro p hp
  rcases mem_meetT.mp hp with rfl | hpO
  · refine ⟨S, subset_refl S, ?_⟩
    simp only [dom_univ hTU, Set.inter_univ, Set.image_id']
    exact Set.inter_eq_right.mpr (fun t ht => Or.inl (hsubD ht))
  · refine ⟨∅, Set.empty_subset _, ?_⟩
    simp only [Set.image_empty, Set.sUnion_empty]
    exact Set.eq_empty_of_subset_empty (fun t ht => by
      have hmem : t ∈ p ∩ Set.Iio (n + 1) := ⟨ht.1, hsubD ht.2⟩
      rw [hpO.2] at hmem
      exact hmem)

/-- The free witness: the pairing family `Y` of the blocks of `X`. -/
private lemma free_witness {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) :
    ∃ Y ∈ omegaInfPartitions, IsCoarserThan Y X ∧ ∀ S ∈ omegaFinPartitions, ∀ R,
      IsPartitionMeet S X R → ¬ IsCoarserThan R Y := by
  obtain ⟨hXp, hXi⟩ := hX
  obtain ⟨f, hfX, hfi⟩ : ∃ f : ℕ → Set ℕ, (∀ k, f k ∈ X) ∧ Function.Injective f :=
    ⟨fun k => (Set.Infinite.natEmbedding X hXi k : Set ℕ), fun k => (Set.Infinite.natEmbedding X hXi k).2,
      fun a b h => (Set.Infinite.natEmbedding X hXi).injective (Subtype.ext h)⟩
  have hY := pairY_part hXp hfX hfi
  refine ⟨pairY f X, ⟨hY, pairY_infinite hXp hfX hfi⟩, pairY_coarser hXp hfX hfi, ?_⟩
  intro S hS R hmeet hRY
  obtain ⟨_, n, hn⟩ := hS
  -- only finitely many blocks of `X` meet `Iio (n+1)`
  have hfin : {k | (f k ∩ Set.Iio (n + 1)).Nonempty}.Finite := by
    have hsub : {k | (f k ∩ Set.Iio (n + 1)).Nonempty} ⊆ ⋃ t ∈ Set.Iio (n + 1), {k | t ∈ f k} := by
      rintro k ⟨t, htk, htD⟩
      exact Set.mem_biUnion htD htk
    refine Set.Finite.subset ((Set.finite_Iio (n + 1)).biUnion fun t _ => ?_) hsub
    exact Set.Subsingleton.finite (fun a ha b hb => hfi (eq_of_mem hXp.1 (hfX a) (hfX b) ha hb))
  obtain ⟨M, hM⟩ := hfin.bddAbove
  have hout : ∀ k, M < k → f k ∩ Set.Iio (n + 1) = ∅ := by
    intro k hk
    by_contra hne
    have hkF : k ∈ {k | (f k ∩ Set.Iio (n + 1)).Nonempty} := Set.ne_empty_iff_nonempty.mp hne
    exact absurd (hM hkF) (by omega)
  have h1 := hout (2 * (M + 1)) (by omega)
  have h2 := hout (2 * (M + 1) + 1) (by omega)
  obtain ⟨a, ha⟩ := Set.ne_empty_iff_nonempty.mp (fun h => hXp.1.1 (h ▸ hfX (2 * (M + 1))))
  obtain ⟨b, hb⟩ := Set.ne_empty_iff_nonempty.mp (fun h => hXp.1.1 (h ▸ hfX (2 * (M + 1) + 1)))
  have hRdom : partitionDom R = Set.univ := by
    rw [hmeet.2.1, dom_univ hXp, Set.union_univ]
  have hRU : IsPartitionOf Set.univ R := ⟨hmeet.1, hRdom⟩
  obtain ⟨p, hpR, hap⟩ := cov_of hRU a
  obtain ⟨R', hR'Y, hpR'⟩ := hRY p hpR
  simp only [dom_univ hY, hRdom, Set.inter_univ, Set.image_id'] at hpR'
  have haR' : a ∈ ⋃₀ R' := by rw [← hpR']; exact hap
  obtain ⟨y, hyR', hay⟩ := Set.mem_sUnion.mp haR'
  have hy0Y : f (2 * (M + 1)) ∪ f (2 * (M + 1) + 1) ∈ pairY f X :=
    Set.mem_union_left _ (Set.mem_range_self (M + 1))
  have hyeq : y = f (2 * (M + 1)) ∪ f (2 * (M + 1) + 1) :=
    eq_of_mem hY.1 (hR'Y hyR') hy0Y hay (Set.mem_union_left _ ha)
  have hbp : b ∈ p := by
    rw [hpR']
    exact Set.mem_sUnion.mpr ⟨y, hyR', by rw [hyeq]; exact Set.mem_union_right _ hb⟩
  -- the common coarsening `T` of `S` and `X`
  have hTpart := meetT_part hXp (Iio_ne n)
  have hTR : IsCoarserThan (meetT X (Set.Iio (n + 1))) R := by
    refine hmeet.2.2.2.2 _ hTpart.1 ?_ (meetT_coarser_S hXp hn) (meetT_coarser_X hXp (Iio_ne n))
    rw [dom_univ hTpart, dom_univ hXp, Set.union_univ]
  obtain ⟨R'', hR''R, hfR⟩ := hTR (f (2 * (M + 1)))
    (mem_meetT.mpr (Or.inr ⟨hfX _, h1⟩))
  simp only [hRdom, dom_univ hTpart, Set.inter_univ, Set.image_id'] at hfR
  have haf : a ∈ ⋃₀ R'' := by rw [← hfR]; exact ha
  obtain ⟨r, hrR'', har⟩ := Set.mem_sUnion.mp haf
  have hrp : r = p := eq_of_mem hmeet.1 (hR''R hrR'') hpR har hap
  have hpR'' : p ∈ R'' := hrp ▸ hrR''
  have hb2 : b ∈ f (2 * (M + 1)) := by
    rw [hfR]
    exact Set.mem_sUnion.mpr ⟨p, hpR'', hbp⟩
  have := hfi (eq_of_mem hXp.1 (hfX (2 * (M + 1))) (hfX (2 * (M + 1) + 1)) hb2 hb)
  omega

/-- A meet with a finite partition of `ω` is infinite when `X` is infinite. -/
private lemma meet_infinite {X S Z : Set (Set ℕ)} {n : ℕ} (hX : X ∈ omegaInfPartitions)
    (hn : partitionDom S = Set.Iio n) (hmeet : IsPartitionMeet S X Z) : Z.Infinite := by
  obtain ⟨hXp, hXi⟩ := hX
  intro hfin
  have hZdom : partitionDom Z = Set.univ := by
    rw [hmeet.2.1, dom_univ hXp, Set.union_univ]
  have hTpart := meetT_part hXp (Iio_ne n)
  have hT : IsCoarserThan (meetT X (Set.Iio (n + 1))) Z := by
    refine hmeet.2.2.2.2 _ hTpart.1 ?_ (meetT_coarser_S hXp hn) (meetT_coarser_X hXp (Iio_ne n))
    rw [dom_univ hTpart, dom_univ hXp, Set.union_univ]
  have hcov : ∀ x ∈ meetO X (Set.Iio (n + 1)), ∃ z ∈ Z, z ⊆ x := by
    intro x hx
    obtain ⟨R'', hR''Z, hxR⟩ := hT x (mem_meetT.mpr (Or.inr hx))
    simp only [hZdom, dom_univ hTpart, Set.inter_univ, Set.image_id'] at hxR
    obtain ⟨t, ht⟩ := Set.ne_empty_iff_nonempty.mp (fun h => hXp.1.1 (h ▸ hx.1))
    have ht2 : t ∈ ⋃₀ R'' := by rw [← hxR]; exact ht
    obtain ⟨z, hzR'', htz⟩ := Set.mem_sUnion.mp ht2
    exact ⟨z, hR''Z hzR'', fun s hs => by rw [hxR]; exact Set.mem_sUnion_of_mem hs hzR''⟩
  have hO := infinite_outside hXp hXi (Set.finite_Iio (n + 1))
  have hsub : {x | x ∈ X ∧ x ∩ Set.Iio (n + 1) = ∅} ⊆
      ⋃ z ∈ Z, {x | x ∈ X ∧ x ∩ Set.Iio (n + 1) = ∅ ∧ z ⊆ x} := by
    intro x hx
    obtain ⟨z, hzZ, hzx⟩ := hcov x hx
    exact Set.mem_biUnion hzZ ⟨hx.1, hx.2, hzx⟩
  refine hO (Set.Finite.subset (hfin.biUnion fun z hz => ?_) hsub)
  apply Set.Subsingleton.finite
  rintro x ⟨hx, _, hzx⟩ y ⟨hy, _, hzy⟩
  obtain ⟨s, hs⟩ := Set.ne_empty_iff_nonempty.mp (fun h => hmeet.1.1 (h ▸ hz))
  exact eq_of_mem hXp.1 hx hy (hzx hs) (hzy hs)

/-- The family `(ω)^ω` of infinite partitions of `ω` is complete. -/
private lemma omegaInf_complete : IsCompletePartitionFamily omegaInfPartitions := by
  have hX0 : Set.range (fun k : ℕ => ({k} : Set ℕ)) ∈ omegaInfPartitions := by
    refine ⟨partition_of_uniq ?_ ?_ ?_, Set.infinite_range_of_injective fun a b h => Set.singleton_injective h⟩
    · rintro q ⟨k, rfl⟩
      exact Set.singleton_nonempty k
    · rintro q1 ⟨k1, rfl⟩ q2 ⟨k2, rfl⟩ t h1 h2
      rw [Set.mem_singleton_iff] at h1 h2
      show ({k1} : Set ℕ) = {k2}
      rw [h1.symm.trans h2]
    · intro t
      exact ⟨{t}, ⟨t, rfl⟩, Set.mem_singleton t⟩
  refine ⟨⟨⟨_, hX0⟩, fun X hX => hX, fun X hX => free_witness hX⟩,
    ⟨fun X hX => hX, fun X _ Y hY _ => hY⟩, ⟨fun X hX => hX, fun S hS X hX Z hZ => ?_⟩⟩
  obtain ⟨hXp, hXi⟩ := hX
  obtain ⟨_, n, hn⟩ := hS
  have hZdom : partitionDom Z = Set.univ := by
    rw [hZ.2.1, dom_univ hXp, Set.union_univ]
  exact show IsPartitionOf Set.univ Z ∧ Z.Infinite from
    ⟨⟨hZ.1, hZdom⟩, meet_infinite (X := X) (S := S) (Z := Z) ⟨hXp, hXi⟩ hn hZ⟩

/-! ### The Death win: the join of the Maiden's blocks -/

private lemma fin_of_omegaFin {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) : S.Finite := by
  obtain ⟨_, n, hn⟩ := hS
  refine Set.Finite.subset (Set.finite_Iio n).powerset (fun q hq => ?_)
  rw [Set.mem_powerset_iff]
  intro t ht
  have h : t ∈ partitionDom S := Set.mem_sUnion_of_mem ht hq
  rw [hn] at h
  exact h

private lemma blk_insert {B : Set (Set ℕ)} {e a b : ℕ} (ha : a ≠ e) (_hb : b ≠ e) :
    Blk (insert {e} B) a b ↔ Blk B a b := by
  constructor
  · rintro ⟨p, hp, hap, hbp⟩
    rcases hp with rfl | hpB
    · exact absurd (Set.mem_singleton_iff.mp hap) ha
    · exact ⟨p, hpB, hap, hbp⟩
  · rintro ⟨p, hpB, hap, hbp⟩
    exact ⟨p, Or.inr hpB, hap, hbp⟩

/-- A witness function for a precise trace: when `B` has no more blocks than `A`, every block of `B` is the
witness of a block of `A`. -/
private lemma trace_surj {A B : Set (Set ℕ)} (hA : A.Finite) (_hB : B.Finite) (hcard : B.encard ≤ A.encard)
    (hP : PrecEqPartition A B) {y : Set ℕ} (hy : y ∈ B) : ∃ a ∈ A, y ∩ partitionDom A = a := by
  unfold PrecEqPartition at hP
  choose! w hwB hwA using hP
  have hinj : Set.InjOn w A := by
    intro a ha a' ha' h
    calc a = w a ∩ partitionDom A := (hwA a ha).symm
      _ = w a' ∩ partitionDom A := by rw [h]
      _ = a' := hwA a' ha'
  have hsub : w '' A ⊆ B := by
    rintro _ ⟨a, ha, rfl⟩
    exact hwB a ha
  have henc : B.encard ≤ (w '' A).encard := by
    rw [hinj.encard_image]
    exact hcard
  have heq : w '' A = B := (hA.image w).eq_of_subset_of_encard_le hsub henc
  rw [← heq] at hy
  obtain ⟨a, ha, rfl⟩ := hy
  exact ⟨a, ha, hwA a ha⟩

private lemma blk_step {A B : Set (Set ℕ)} (hA : A.Finite) (hB : B.Finite) (hcard : B.encard ≤ A.encard)
    (hP : PrecEqPartition A B) {a b : ℕ} (ha : a ∈ partitionDom A) (hb : b ∈ partitionDom A) :
    Blk B a b ↔ Blk A a b := by
  constructor
  · rintro ⟨y, hyB, hay, hby⟩
    obtain ⟨p, hpA, hyp⟩ := trace_surj hA hB hcard hP hyB
    refine ⟨p, hpA, ?_, ?_⟩
    · have h : a ∈ y ∩ partitionDom A := ⟨hay, ha⟩
      rw [hyp] at h
      exact h
    · have h : b ∈ y ∩ partitionDom A := ⟨hby, hb⟩
      rw [hyp] at h
      exact h
  · rintro ⟨p, hpA, hap, hbp⟩
    obtain ⟨y, hyB, hyp⟩ := hP p hpA
    refine ⟨y, hyB, ?_, ?_⟩
    · have h : a ∈ y ∩ partitionDom A := by rw [hyp]; exact hap
      exact h.1
    · have h : b ∈ y ∩ partitionDom A := by rw [hyp]; exact hbp
      exact h.1

private lemma blk_of_prec {A X : Set (Set ℕ)} (_hA : IsPartition A) (hX : IsPartitionOf Set.univ X)
    (hP : PrecEqPartition A X) {a b : ℕ} (ha : a ∈ partitionDom A) (hb : b ∈ partitionDom A) :
    Blk X a b ↔ Blk A a b := by
  constructor
  · rintro ⟨x, hxX, hax, hbx⟩
    obtain ⟨p, hpA, hap⟩ := Set.mem_sUnion.mp ha
    obtain ⟨x', hx'X, hx'p⟩ := hP p hpA
    have hax' : a ∈ x' ∩ partitionDom A := by rw [hx'p]; exact hap
    have hxx' : x = x' := eq_of_mem hX.1 hxX hx'X hax hax'.1
    refine ⟨p, hpA, hap, ?_⟩
    have hb' : b ∈ x' ∩ partitionDom A := ⟨by rw [← hxx']; exact hbx, hb⟩
    rw [hx'p] at hb'
    exact hb'
  · rintro ⟨p, hpA, hap, hbp⟩
    obtain ⟨x, hxX, hxp⟩ := hP p hpA
    refine ⟨x, hxX, ?_, ?_⟩
    · have h : a ∈ x ∩ partitionDom A := by rw [hxp]; exact hap
      exact h.1
    · have h : b ∈ x ∩ partitionDom A := by rw [hxp]; exact hbp
      exact h.1

private lemma blk_trans {P : Set (Set ℕ)} (hP : IsPartition P) {a b c : ℕ} (h1 : Blk P a b)
    (h2 : Blk P b c) : Blk P a c := by
  obtain ⟨p, hp, hap, hbp⟩ := h1
  obtain ⟨p', hp', hbp', hcp'⟩ := h2
  have hpp : p = p' := eq_of_mem hP hp hp' hbp hbp'
  exact ⟨p, hp, hap, by rw [hpp]; exact hcp'⟩

private lemma blk_chain {X : ℕ → Set (Set ℕ)} (hmono : ∀ m a b, Blk (X m) a b → Blk (X (m + 1)) a b)
    {m M : ℕ} (h : m ≤ M) {a b : ℕ} (hab : Blk (X m) a b) : Blk (X M) a b := by
  induction M, h using Nat.le_induction with
  | base => exact hab
  | succ k _ ih => exact hmono k a b ih

/-- The relation of lying in a common block of some `X m`. -/
private def Jrel (X : ℕ → Set (Set ℕ)) (a b : ℕ) : Prop := ∃ m, Blk (X m) a b

private def Jclass (X : ℕ → Set (Set ℕ)) (a : ℕ) : Set ℕ := {b | Jrel X a b}

private def Zs (X : ℕ → Set (Set ℕ)) : Set (Set ℕ) := {c | ∃ a, c = Jclass X a}

/-- The core of the Death win: the Maiden's moves, under the chain of coarsenings, determine an infinite
partition `Z` that is a common coarsening of all the `X m` and that is precise on each `S m`. -/
private lemma core_game {S X : ℕ → Set (Set ℕ)}
    (hS : ∀ m, S m ∈ omegaFinPartitions)
    (hcnt : ∀ m, (S (m + 1)).encard = (S m).encard + 1)
    (hSS : ∀ m, PrecEqPartition (partitionStar (S m)) (S (m + 1)))
    (hX : ∀ m, X m ∈ omegaInfPartitions)
    (hXS : ∀ m, 0 < m → PrecEqPartition (partitionStar (S m)) (X m))
    (hmono : ∀ m a b, Blk (X m) a b → Blk (X (m + 1)) a b) :
    ∃ Z, IsPartitionOf Set.univ Z ∧ Z.Infinite ∧ (∀ m, PrecEqPartition (S m) Z) ∧
      ∀ m, IsCoarserThan Z (X m) := by
  have hXU : ∀ m, IsPartitionOf Set.univ (X m) := fun m => by
    obtain ⟨h, _⟩ := hX m
    exact h
  have hSp : ∀ m, IsPartition (S m) := fun m => by
    obtain ⟨h, _⟩ := hS m
    exact h
  choose d hd using fun m => star_facts (hS m)
  have hdS : ∀ m, partitionDom (S m) = Set.Iio (d m) := fun m => (hd m).1
  have hst : ∀ m, partitionStar (S m) = insert {d m} (S m) := fun m => (hd m).2.1
  have hpst : ∀ m, IsPartition (partitionStar (S m)) := fun m => (hd m).2.2.1
  have hdst : ∀ m, partitionDom (partitionStar (S m)) = Set.Iio (d m + 1) := fun m => (hd m).2.2.2
  have hfinS : ∀ m, (S m).Finite := fun m => fin_of_omegaFin (hS m)
  have hfinst : ∀ m, (partitionStar (S m)).Finite := fun m => by
    rw [hst m]
    exact (hfinS m).insert _
  have hencst : ∀ m, (partitionStar (S m)).encard = (S m).encard + 1 :=
    fun m => encard_partitionStar (hS m)
  have hmem : ∀ m t, t < d m + 1 → t ∈ partitionDom (partitionStar (S m)) := fun m t ht => by
    rw [hdst m]
    exact ht
  have hsub : ∀ m, ∀ q ∈ S m, q ⊆ Set.Iio (d m) := fun m q hq t ht => by
    rw [← hdS m]
    exact Set.mem_sUnion_of_mem ht hq
  have hF1 : ∀ m, d m < d (m + 1) := by
    intro m
    obtain ⟨z, hz, hzeq⟩ := hSS m {d m} (by rw [hst m]; exact Set.mem_insert _ _)
    have h1 : d m ∈ z ∩ partitionDom (partitionStar (S m)) := by
      rw [hzeq]
      exact Set.mem_singleton _
    have h2 : d m ∈ partitionDom (S (m + 1)) := Set.mem_sUnion_of_mem h1.1 hz
    rw [hdS (m + 1)] at h2
    exact Set.mem_Iio.mp h2
  have hdmono : Monotone d := (strictMono_nat_of_lt_succ hF1).monotone
  have hstep : ∀ m a b, a < d m + 1 → b < d m + 1 →
      (Blk (partitionStar (S (m + 1))) a b ↔ Blk (partitionStar (S m)) a b) := by
    intro m a b ha hb
    have hne : ∀ t, t < d m + 1 → t ≠ d (m + 1) := fun t ht heq => by
      have := hF1 m
      omega
    have hcard : (S (m + 1)).encard ≤ (partitionStar (S m)).encard :=
      le_of_eq ((hcnt m).trans (hencst m).symm)
    rw [hst (m + 1), blk_insert (hne a ha) (hne b hb)]
    exact blk_step (hfinst m) (hfinS (m + 1)) hcard (hSS m) (hmem m a ha) (hmem m b hb)
  have hchain : ∀ n M, n ≤ M → ∀ a b, a < d n + 1 → b < d n + 1 →
      (Blk (partitionStar (S M)) a b ↔ Blk (partitionStar (S n)) a b) := by
    intro n M hnM
    induction M, hnM using Nat.le_induction with
    | base => intro a b _ _; exact Iff.rfl
    | succ k hnk ih =>
      intro a b ha hb
      have hk : d n ≤ d k := hdmono hnk
      rw [hstep k a b (by omega) (by omega)]
      exact ih a b ha hb
  have hXblk : ∀ m, 0 < m → ∀ a b, a < d m + 1 → b < d m + 1 →
      (Blk (X m) a b ↔ Blk (partitionStar (S m)) a b) := by
    intro m hm a b ha hb
    exact blk_of_prec (hpst m) (hXU m) (hXS m hm) (hmem m a ha) (hmem m b hb)
  have hmonoC : ∀ m M, m ≤ M → ∀ a b, Blk (X m) a b → Blk (X M) a b :=
    fun m M h a b hab => blk_chain hmono h hab
  have hJ : ∀ n a b, a < d n + 1 → b < d n + 1 →
      (Jrel X a b ↔ Blk (partitionStar (S n)) a b) := by
    intro n a b ha hb
    constructor
    · rintro ⟨m, hm⟩
      have hnM : n ≤ max m (n + 1) := le_trans (Nat.le_succ n) (le_max_right _ _)
      have hM0 : 0 < max m (n + 1) := lt_of_lt_of_le (Nat.succ_pos n) (le_max_right _ _)
      have haM : a < d (max m (n + 1)) + 1 := by
        have := hdmono hnM
        omega
      have hbM : b < d (max m (n + 1)) + 1 := by
        have := hdmono hnM
        omega
      exact (hchain n (max m (n + 1)) hnM a b ha hb).mp
        ((hXblk (max m (n + 1)) hM0 a b haM hbM).mp (hmonoC m (max m (n + 1)) (le_max_left _ _) a b hm))
    · intro h
      have h1 : Blk (partitionStar (S (n + 1))) a b := (hstep n a b ha hb).mpr h
      have hd1 : d n < d (n + 1) := hF1 n
      have h2 : Blk (X (n + 1)) a b :=
        (hXblk (n + 1) (Nat.succ_pos n) a b (by omega) (by omega)).mpr h1
      exact ⟨n + 1, h2⟩
  have hJrefl : ∀ a, Jrel X a a := fun a => by
    obtain ⟨p, hp, hap⟩ := cov_of (hXU 0) a
    exact ⟨0, p, hp, hap, hap⟩
  have hJsymm : ∀ a b, Jrel X a b → Jrel X b a := by
    rintro a b ⟨m, p, hp, h1, h2⟩
    exact ⟨m, p, hp, h2, h1⟩
  have hJtrans : ∀ a b c, Jrel X a b → Jrel X b c → Jrel X a c := by
    rintro a b c ⟨m1, h1⟩ ⟨m2, h2⟩
    have hM := blk_trans (hXU (max m1 m2)).1 (hmonoC m1 (max m1 m2) (le_max_left _ _) a b h1)
      (hmonoC m2 (max m1 m2) (le_max_right _ _) b c h2)
    exact ⟨max m1 m2, hM⟩
  have hZpart : IsPartitionOf Set.univ (Zs X) := by
    refine partition_of_uniq ?_ ?_ ?_
    · rintro q ⟨a, rfl⟩
      exact ⟨a, hJrefl a⟩
    · rintro q1 ⟨a1, rfl⟩ q2 ⟨a2, rfl⟩ t h1 h2
      refine Set.ext fun b => ⟨fun hb => ?_, fun hb => ?_⟩
      · exact hJtrans a2 a1 b (hJtrans a2 t a1 h2 (hJsymm a1 t h1)) hb
      · exact hJtrans a1 a2 b (hJtrans a1 t a2 h1 (hJsymm a2 t h2)) hb
    · intro t
      exact ⟨Jclass X t, ⟨t, rfl⟩, hJrefl t⟩
  have hlow : ∀ m : ℕ, ((m : ℕ) : ENat) ≤ (S m).encard := by
    intro m
    induction m with
    | zero => simp
    | succ k ih =>
      rw [hcnt k]
      push_cast
      exact add_le_add_left ih 1
  have hZinf : (Zs X).Infinite := by
    intro hfin
    obtain ⟨n, hn⟩ : ∃ n, n = (Zs X).ncard := ⟨_, rfl⟩
    have hptex : ∀ p ∈ partitionStar (S n), ∃ t, t ∈ p := fun p hp =>
      Set.ne_empty_iff_nonempty.mp (fun h => (hpst n).1 (h ▸ hp))
    choose! pt hpt using hptex
    have hinj : Set.InjOn (fun p => Jclass X (pt p)) (partitionStar (S n)) := by
      intro p hp p' hp' hf
      simp only at hf
      have hmem1 : pt p ∈ Jclass X (pt p') := by
        rw [← hf]
        exact hJrefl (pt p)
      have hlt : ∀ q ∈ partitionStar (S n), pt q < d n + 1 := by
        intro q hq
        have h : pt q ∈ partitionDom (partitionStar (S n)) := Set.mem_sUnion_of_mem (hpt q hq) hq
        rw [hdst n] at h
        exact Set.mem_Iio.mp h
      obtain ⟨q, hq, h1, h2⟩ := (hJ n _ _ (hlt p' hp') (hlt p hp)).mp hmem1
      have e1 : p = q := eq_of_mem (hpst n) hp hq (hpt p hp) h2
      have e2 : p' = q := eq_of_mem (hpst n) hp' hq (hpt p' hp') h1
      exact e1.trans e2.symm
    have hle : (partitionStar (S n)).encard ≤ (Zs X).encard :=
      Set.encard_le_encard_of_injOn (f := fun p => Jclass X (pt p)) (fun p _ => ⟨pt p, rfl⟩) hinj
    have hZe : (Zs X).encard = (n : ENat) := by
      rw [hn]
      exact hfin.cast_ncard_eq.symm
    rw [hZe, hencst n] at hle
    have h3 : (n : ENat) + 1 ≤ (n : ENat) := le_trans (add_le_add_left (hlow n) 1) hle
    have h4 : n + 1 ≤ n := by exact_mod_cast h3
    omega
  have hPrec : ∀ m, PrecEqPartition (S m) (Zs X) := by
    intro m s hs
    obtain ⟨a, has⟩ := Set.ne_empty_iff_nonempty.mp (fun h => (hSp m).1 (h ▸ hs))
    refine ⟨Jclass X a, ⟨a, rfl⟩, ?_⟩
    have haD : a < d m := Set.mem_Iio.mp (hsub m s hs has)
    have hsS : s ∈ partitionStar (S m) := by
      rw [hst m]
      exact Set.mem_insert_of_mem _ hs
    rw [hdS m]
    ext b
    constructor
    · rintro ⟨hb1, hb2⟩
      have hbD : b < d m := Set.mem_Iio.mp hb2
      obtain ⟨p, hp, hap, hbp⟩ := (hJ m a b (by omega) (by omega)).mp hb1
      have hps : p = s := eq_of_mem (hpst m) hp hsS hap has
      rw [hps] at hbp
      exact hbp
    · intro hbs
      have hbD : b < d m := Set.mem_Iio.mp (hsub m s hs hbs)
      exact ⟨(hJ m a b (by omega) (by omega)).mpr ⟨s, hsS, has, hbs⟩, Set.mem_Iio.mpr hbD⟩
  have hCo : ∀ m, IsCoarserThan (Zs X) (X m) := by
    intro m
    refine coarser_of_blk hZpart (hXU m) ?_
    intro a b hab
    obtain ⟨p, hp, hap, hbp⟩ := hab
    exact ⟨Jclass X a, ⟨a, rfl⟩, hJrefl a, ⟨m, p, hp, hap, hbp⟩⟩
  exact ⟨Zs X, hZpart, hZinf, hPrec, hCo⟩

/-! ### The Maiden's strategies lose -/

/-- One round of the play against the strategy `σ`: the Maiden's move, then Death's answer. -/
private noncomputable def gameHistStep (σ : MaidenStrategy PartitionGameMove (Set (Set ℕ)))
    (h : List (PartitionGameMove × Set (Set ℕ))) : List (PartitionGameMove × Set (Set ℕ)) :=
  h ++ [(σ h, deathMoveOf (partitionStar (σ h).1) (σ h).2)]

/-- The history of the play against `σ` after `n` rounds. -/
private noncomputable def gameHist (σ : MaidenStrategy PartitionGameMove (Set (Set ℕ))) :
    ℕ → List (PartitionGameMove × Set (Set ℕ))
  | 0 => []
  | n + 1 => gameHistStep σ (gameHist σ n)

/-- The play against `σ` in which Death answers with the uniform Death move. -/
private noncomputable def gameRun (σ : MaidenStrategy PartitionGameMove (Set (Set ℕ))) :
    Run PartitionGameMove (Set (Set ℕ)) :=
  fun n => (σ (gameHist σ n), deathMoveOf (partitionStar (σ (gameHist σ n)).1) (σ (gameHist σ n)).2)

private lemma runHistory_succ' {α β : Type} (r : Run α β) (k : ℕ) :
    runHistory r (k + 1) = runHistory r k ++ [r k] := by
  unfold runHistory
  rw [List.range_succ, List.map_append]
  rfl

private lemma runHistory_gameRun (σ : MaidenStrategy PartitionGameMove (Set (Set ℕ))) (n : ℕ) :
    runHistory (gameRun σ) n = gameHist σ n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [runHistory_succ', ih]
    rfl

private lemma death_legal_of_maiden {r : Run PartitionGameMove (Set (Set ℕ))}
    (hD : ∀ n, (r n).2 = deathMoveOf (partitionStar (r n).1.1) (r n).1.2) (n : ℕ)
    (hM : partitionGameMaidenMoveLegal omegaInfPartitions r n) :
    partitionGameDeathMoveLegal omegaInfPartitions r n := by
  have key : (r n).1.1 ∈ omegaFinPartitions ∧ (r n).1.2 ∈ omegaInfPartitions ∧
      IsCoarserThan (partitionStar (r n).1.1) (r n).1.2 := by
    cases n with
    | zero =>
      obtain ⟨h1, h2, h3⟩ := hM
      exact ⟨h1, h2, h3.2.2⟩
    | succ k =>
      obtain ⟨h1, _, _, _, h5, h6⟩ := hM
      obtain ⟨_, hprec, _⟩ := h5
      obtain ⟨hXp, _⟩ := id h6
      exact ⟨h1, h6, coarser_of_prec hXp hprec⟩
  obtain ⟨hS, hX, hC⟩ := key
  obtain ⟨_, _, _, hPp, hdom⟩ := star_facts hS
  have hPf : (partitionDom (partitionStar (r n).1.1)).Finite := by
    rw [hdom]
    exact Set.finite_Iio _
  obtain ⟨hom, hprec, hco⟩ := deathOf_mem hPp hPf hX hC
  unfold partitionGameDeathMoveLegal
  rw [hD n]
  exact ⟨show deathMoveOf (partitionStar (r n).1.1) (r n).1.2 ∈ dualEllentuckNbhd (partitionStar (r n).1.1) (r n).1.2
      from ⟨hom, hprec, hco⟩, hom⟩

private lemma maiden_fin {r : Run PartitionGameMove (Set (Set ℕ))} {m : ℕ}
    (h : partitionGameMaidenMoveLegal omegaInfPartitions r m) : (r m).1.1 ∈ omegaFinPartitions := by
  cases m with
  | zero => exact h.1
  | succ k => exact h.1

private lemma maiden_inf {r : Run PartitionGameMove (Set (Set ℕ))} {m : ℕ}
    (h : partitionGameMaidenMoveLegal omegaInfPartitions r m) : (r m).1.2 ∈ omegaInfPartitions := by
  cases m with
  | zero => exact h.2.1
  | succ k => exact h.2.2.2.2.2

private lemma step_mono {r : Run PartitionGameMove (Set (Set ℕ))} (m : ℕ)
    (hDm : partitionGameDeathMoveLegal omegaInfPartitions r m)
    (hM1 : partitionGameMaidenMoveLegal omegaInfPartitions r (m + 1))
    (hXm : IsPartitionOf Set.univ (r m).1.2) (hXm1 : IsPartitionOf Set.univ (r (m + 1)).1.2)
    (a b : ℕ) (hab : Blk (r m).1.2 a b) : Blk (r (m + 1)).1.2 a b := by
  obtain ⟨hnb, _⟩ := hDm
  obtain ⟨hYomega, _, hYcoarse⟩ := hnb
  obtain ⟨_, _, _, _, h5, _⟩ := hM1
  obtain ⟨_, _, hXY⟩ := h5
  obtain ⟨hYp, _⟩ := hYomega
  exact blk_of_coarser hXm1 hYp hXY (blk_of_coarser hYp hXm hYcoarse hab)

/-- Halbeisen 12.S.ramsey_partition_family_examples. The family `(ω)^ω` of infinite partitions of `ω` is a
Ramsey partition-family. -/
theorem omegaInfPartitions_isRamseyPartitionFamily : IsRamseyPartitionFamily omegaInfPartitions := by
  unfold IsRamseyPartitionFamily
  refine ⟨omegaInf_complete, ?_⟩
  rintro ⟨σ, hσ⟩
  unfold IsWinningStrategy at hσ
  have hfollow : FollowsStrategy σ (gameRun σ) := fun n => by
    rw [runHistory_gameRun]
    rfl
  have hD : ∀ n, (gameRun σ n).2 = deathMoveOf (partitionStar (gameRun σ n).1.1) (gameRun σ n).1.2 :=
    fun n => rfl
  have hDL : partitionGameDeathLegal omegaInfPartitions (gameRun σ) :=
    fun n hn => death_legal_of_maiden hD n (hn n le_rfl)
  obtain ⟨hLeg, hNot⟩ := hσ (gameRun σ) hfollow hDL
  apply hNot
  have hM : ∀ n, partitionGameMaidenMoveLegal omegaInfPartitions (gameRun σ) n := fun n => (hLeg n).1
  have hDn : ∀ n, partitionGameDeathMoveLegal omegaInfPartitions (gameRun σ) n := fun n => (hLeg n).2
  have hXp : ∀ m, IsPartitionOf Set.univ (gameRun σ m).1.2 := fun m => by
    obtain ⟨h, _⟩ := maiden_inf (hM m)
    exact h
  obtain ⟨Z, hZp, hZi, hPrec, hCo⟩ :=
    core_game (S := fun n => (gameRun σ n).1.1) (X := fun n => (gameRun σ n).1.2)
      (fun m => maiden_fin (hM m))
      (fun m => (hM (m + 1)).2.2.1)
      (fun m => (hM (m + 1)).2.1)
      (fun m => maiden_inf (hM m))
      (fun m hm => by
        obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
        exact (hM (k + 1)).2.2.2.2.1.2.1)
      (fun m a b hab => step_mono m (hDn m) (hM (m + 1)) (hXp m) (hXp (m + 1)) a b hab)
  refine ⟨Z, ?_, show Z ∈ omegaInfPartitions from ⟨hZp, hZi⟩⟩
  exact Set.mem_iInter.mpr fun m =>
    show Z ∈ omegaInfPartitions ∧ PrecEqPartition (gameRun σ m).1.1 Z ∧
      IsCoarserThan Z (gameRun σ m).1.2 from ⟨show Z ∈ omegaInfPartitions from ⟨hZp, hZi⟩, hPrec m, hCo m⟩

end Halbeisen
