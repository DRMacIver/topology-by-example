/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.three_infinite_blocks_exercise: three infinite partitions of ω with infinite blocks

The item is an exercise, stated in the text after the example of three partitions of ω whose pairwise joins
are the partition into singletons and whose pairwise meets are the one-block partition `{ω}`. The reader is
asked to build three infinite partitions of ω with the same pattern of joins and meets, in which every block
of each partition is infinite. The Lean statement is the existence claim: it asserts that such a triple of
members of `omegaInfPartitions` exists. The book gives no particular triple, so no specific object is named.
The pattern is expressed with the glossary's `IsPartitionJoin` and `IsPartitionMeet`, which state that the
named partition is the join or the meet, so the pairwise joins and meets are exactly the singletons and `{ω}`.
The two named partitions of ω and the pattern predicate are local definitions used only by this item.

No hypothesis is added. The witnesses are read off a grid: the natural numbers are coded as pairs by `Nat.pair`,
and the three partitions cut the grid into rows, into columns, and into the classes where the two coordinates have
a fixed exclusive-or. Each row or column meets each class in at most one point, which gives the singleton joins,
and the classes are connected to the rows and columns, which gives the one-block meets.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 12.S.three_infinite_blocks_exercise (the partition into singletons). The family of singletons
`{n}`, for `n` in ω, as a partition of ω. -/
def singletonPartitionOmega : Set (Set ℕ) :=
  Set.range fun n : ℕ => ({n} : Set ℕ)

-- LOCAL DEF

/-- Halbeisen 12.S.three_infinite_blocks_exercise (the one-block partition). The partition of ω whose only
block is ω itself. -/
def wholePartitionOmega : Set (Set ℕ) :=
  {Set.univ}

-- LOCAL DEF

/-- Halbeisen 12.S.three_infinite_blocks_exercise (the pattern of the example). Three partitions `X`, `Y`, `Z`
of ω have the pattern when the join of each pair is the partition into singletons and the meet of each pair is
the one-block partition. -/
def HasSingletonJoinWholeMeetPattern (X Y Z : Set (Set ℕ)) : Prop :=
  IsPartitionJoin X Y singletonPartitionOmega ∧ IsPartitionJoin X Z singletonPartitionOmega ∧
    IsPartitionJoin Y Z singletonPartitionOmega ∧
    IsPartitionMeet X Y wholePartitionOmega ∧ IsPartitionMeet X Z wholePartitionOmega ∧
    IsPartitionMeet Y Z wholePartitionOmega

-- The grid partitions of ω, read through the pairing `Nat.pair`.

private abbrev rowsP : Set (Set ℕ) := Set.range fun k : ℕ => {p : ℕ | (Nat.unpair p).1 = k}

private abbrev colsP : Set (Set ℕ) := Set.range fun k : ℕ => {p : ℕ | (Nat.unpair p).2 = k}

private abbrev xorP : Set (Set ℕ) :=
  Set.range fun k : ℕ => {p : ℕ | (Nat.unpair p).1 ^^^ (Nat.unpair p).2 = k}

private theorem fst_surj : Function.Surjective fun p : ℕ => (Nat.unpair p).1 :=
  fun k => ⟨Nat.pair k 0, by simp [Nat.unpair_pair]⟩

private theorem snd_surj : Function.Surjective fun p : ℕ => (Nat.unpair p).2 :=
  fun k => ⟨Nat.pair 0 k, by simp [Nat.unpair_pair]⟩

private theorem xor_surj : Function.Surjective fun p : ℕ => (Nat.unpair p).1 ^^^ (Nat.unpair p).2 :=
  fun k => ⟨Nat.pair k 0, by simp [Nat.unpair_pair]⟩

-- The fibres of a surjection `g : ℕ → ℕ` form a partition of ω.
private theorem isPartitionOf_univ_fiber (g : ℕ → ℕ) (hg : Function.Surjective g) :
    IsPartitionOf Set.univ (Set.range fun k : ℕ => {p : ℕ | g p = k}) := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rintro ⟨k, hk⟩
    obtain ⟨p, hp⟩ := hg k
    have hpk : p ∈ (fun k : ℕ => {p : ℕ | g p = k}) k := hp
    rw [hk] at hpk
    simp at hpk
  · rintro _ ⟨k, rfl⟩ _ ⟨k', rfl⟩ hne
    rw [Set.disjoint_left]
    intro x hx hx'
    apply hne
    have h1 : g x = k := hx
    have h2 : g x = k' := hx'
    have hkk : k = k' := h1.symm.trans h2
    subst hkk
    rfl
  · ext x
    simp only [Set.mem_sUnion, Set.mem_range, Set.mem_univ, iff_true]
    exact ⟨{p : ℕ | g p = g x}, ⟨g x, rfl⟩, rfl⟩

private theorem fiber_injective (g : ℕ → ℕ) (hg : Function.Surjective g) :
    Function.Injective fun k : ℕ => {p : ℕ | g p = k} := by
  intro k k' h
  obtain ⟨p, hp⟩ := hg k
  have h' : ({p : ℕ | g p = k} : Set ℕ) = {p : ℕ | g p = k'} := h
  have hp' : p ∈ ({p : ℕ | g p = k} : Set ℕ) := hp
  have hp2 : p ∈ ({p : ℕ | g p = k'} : Set ℕ) := by rw [← h']; exact hp'
  have hk' : g p = k' := hp2
  exact hp.symm.trans hk'

private theorem fiber_infinite (g : ℕ → ℕ) (k : ℕ) (f : ℕ → ℕ) (hf : Function.Injective f)
    (hfk : ∀ m, g (f m) = k) : ({p : ℕ | g p = k} : Set ℕ).Infinite :=
  Set.infinite_of_injective_forall_mem hf fun m => hfk m

private theorem xor_cancel_left {a b c : ℕ} (h : c ^^^ a = c ^^^ b) : a = b := by
  calc a = 0 ^^^ a := (Nat.zero_xor a).symm
    _ = (c ^^^ c) ^^^ a := by rw [Nat.xor_self]
    _ = c ^^^ (c ^^^ a) := by rw [Nat.xor_assoc]
    _ = c ^^^ (c ^^^ b) := by rw [h]
    _ = (c ^^^ c) ^^^ b := by rw [Nat.xor_assoc]
    _ = 0 ^^^ b := by rw [Nat.xor_self]
    _ = b := Nat.zero_xor b

private theorem xor_cancel_right {a b c : ℕ} (h : a ^^^ c = b ^^^ c) : a = b :=
  xor_cancel_left (c := c) (by rw [Nat.xor_comm c a, Nat.xor_comm c b]; exact h)

private theorem pair_unpair_eq {x y : ℕ} (h1 : (Nat.unpair x).1 = (Nat.unpair y).1)
    (h2 : (Nat.unpair x).2 = (Nat.unpair y).2) : x = y :=
  calc x = Nat.pair (Nat.unpair x).1 (Nat.unpair x).2 := (Nat.pair_unpair x).symm
    _ = Nat.pair (Nat.unpair y).1 (Nat.unpair y).2 := by rw [h1, h2]
    _ = y := Nat.pair_unpair y

private theorem singletons_dom : partitionDom singletonPartitionOmega = Set.univ := by
  ext x
  simp [partitionDom, singletonPartitionOmega]

private theorem whole_dom : partitionDom wholePartitionOmega = Set.univ := by
  simp [partitionDom, wholePartitionOmega]

-- A block of a coarser partition that meets a block of a finer partition contains that block, when the
-- coarser partition covers the whole type.
private theorem block_subset_of_coarser {A B : Set (Set ℕ)} {a b : Set ℕ} {n : ℕ} (hB : IsPartition B)
    (hA : partitionDom A = Set.univ) (h : IsCoarserThan A B) (ha : a ∈ A) (hb : b ∈ B) (hna : n ∈ a)
    (hnb : n ∈ b) : b ⊆ a := by
  obtain ⟨S, hSB, hS⟩ := h a ha
  have hn : n ∈ a ∩ partitionDom B := ⟨hna, Set.mem_sUnion_of_mem hnb hb⟩
  rw [hS] at hn
  obtain ⟨t, ⟨q, hqS, rfl⟩, hnq⟩ := Set.mem_sUnion.mp hn
  have hqb : q = b := by
    by_contra hne
    exact Set.disjoint_left.mp (hB.2 q (hSB hqS) b hb hne) hnq.1 hnb
  rw [hqb] at hqS
  intro x hx
  have hxA : x ∈ partitionDom A := by rw [hA]; exact Set.mem_univ x
  have hxS : x ∈ a ∩ partitionDom B := by
    rw [hS]
    exact Set.mem_sUnion.mpr ⟨b ∩ partitionDom A, ⟨b, hqS, rfl⟩, ⟨hx, hxA⟩⟩
  exact hxS.1

private theorem coarser_singletons {P : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P) :
    IsCoarserThan P singletonPartitionOmega := by
  intro p hp
  refine ⟨(fun x : ℕ => ({x} : Set ℕ)) '' p, ?_, ?_⟩
  · rintro _ ⟨x, -, rfl⟩
    exact ⟨x, rfl⟩
  · have hdP : partitionDom P = Set.univ := hP.2
    rw [singletons_dom, hdP]
    ext y
    constructor
    · intro hy
      exact Set.mem_sUnion.mpr ⟨{y} ∩ Set.univ, ⟨{y}, ⟨y, hy.1, rfl⟩, rfl⟩, ⟨Set.mem_singleton y, Set.mem_univ y⟩⟩
    · intro hy
      obtain ⟨s, ⟨t, ⟨x, hx, rfl⟩, rfl⟩, hys⟩ := Set.mem_sUnion.mp hy
      have hyx : y = x := hys.1
      refine ⟨?_, Set.mem_univ y⟩
      rw [hyx]
      exact hx

private theorem coarser_whole {P : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P) :
    IsCoarserThan wholePartitionOmega P := by
  intro p hp
  have hp' : p = Set.univ := hp
  subst hp'
  refine ⟨P, Set.Subset.refl _, ?_⟩
  have hdP : partitionDom P = Set.univ := hP.2
  rw [whole_dom, hdP]
  ext y
  constructor
  · intro _
    have hy : y ∈ ⋃₀ P := by rw [hP.2]; exact Set.mem_univ y
    obtain ⟨q, hq, hyq⟩ := Set.mem_sUnion.mp hy
    exact Set.mem_sUnion.mpr ⟨q ∩ Set.univ, ⟨q, hq, rfl⟩, hyq, Set.mem_univ y⟩
  · intro _
    exact ⟨Set.mem_univ y, Set.mem_univ y⟩

private theorem join_singletons {P Q : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P)
    (hQ : IsPartitionOf Set.univ Q)
    (hcap : ∀ p ∈ P, ∀ q ∈ Q, ∀ x ∈ p, ∀ y ∈ p, x ∈ q → y ∈ q → x = y) :
    IsPartitionJoin P Q singletonPartitionOmega := by
  have hdP : partitionDom P = Set.univ := hP.2
  have hdQ : partitionDom Q = Set.univ := hQ.2
  have hS : IsPartition singletonPartitionOmega := by
    refine ⟨?_, ?_⟩
    · rintro ⟨n, hn⟩
      exact (Set.singleton_nonempty n).ne_empty hn
    · rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩ hne
      rw [Set.disjoint_left]
      intro x hx hx'
      apply hne
      have h1 : x = n := hx
      have h2 : x = m := hx'
      have hnm : n = m := h1.symm.trans h2
      subst hnm
      rfl
  refine ⟨hS, by rw [singletons_dom, hdP, hdQ, Set.union_self], coarser_singletons hP,
    coarser_singletons hQ, ?_⟩
  intro R' hR' hdR' hPR' hQR'
  have hdomR : partitionDom R' = Set.univ := by rw [hdR', hdP, hdQ, Set.union_self]
  rintro _ ⟨n, rfl⟩
  have hn1 : n ∈ partitionDom P := by rw [hdP]; exact Set.mem_univ n
  have hn2 : n ∈ partitionDom Q := by rw [hdQ]; exact Set.mem_univ n
  have hn3 : n ∈ partitionDom R' := by rw [hdomR]; exact Set.mem_univ n
  obtain ⟨p, hpP, hnp⟩ := Set.mem_sUnion.mp hn1
  obtain ⟨p', hpQ, hnp'⟩ := Set.mem_sUnion.mp hn2
  obtain ⟨q, hqR, hnq⟩ := Set.mem_sUnion.mp hn3
  have hqp : q ⊆ p := block_subset_of_coarser hR' hdP hPR' hpP hqR hnp hnq
  have hqp' : q ⊆ p' := block_subset_of_coarser hR' hdQ hQR' hpQ hqR hnp' hnq
  have hq_eq : q = {n} := by
    refine Set.eq_singleton_iff_unique_mem.mpr ⟨hnq, fun x hx => ?_⟩
    exact hcap p hpP p' hpQ x (hqp hx) n hnp (hqp' hx) hnp'
  refine ⟨{q}, Set.singleton_subset_iff.mpr hqR, ?_⟩
  subst hq_eq
  rw [hdomR, singletons_dom]
  simp

private theorem meet_univ {P Q : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P)
    (hQ : IsPartitionOf Set.univ Q)
    (hconn : ∀ a : Set ℕ, a.Nonempty → (∀ x ∈ a, ∀ p ∈ P, x ∈ p → p ⊆ a) →
      (∀ x ∈ a, ∀ q ∈ Q, x ∈ q → q ⊆ a) → a = Set.univ) :
    IsPartitionMeet P Q wholePartitionOmega := by
  have hdP : partitionDom P = Set.univ := hP.2
  have hdQ : partitionDom Q = Set.univ := hQ.2
  have hW : IsPartition wholePartitionOmega := by
    refine ⟨?_, ?_⟩
    · intro h
      have h' : (∅ : Set ℕ) = Set.univ := h
      exact Set.empty_ne_univ h'
    · intro p hp q hq hpq
      have hp' : p = Set.univ := hp
      have hq' : q = Set.univ := hq
      exact absurd (hp'.trans hq'.symm) hpq
  refine ⟨hW, by rw [whole_dom, hdP, hdQ, Set.union_self], coarser_whole hP, coarser_whole hQ, ?_⟩
  intro R' hR' hdR' hPR' hQR' a ha
  have hdomR : partitionDom R' = Set.univ := by rw [hdR', hdP, hdQ, Set.union_self]
  have hane : a ≠ ∅ := fun h => hR'.1 (h ▸ ha)
  have hau : a = Set.univ := hconn a (Set.ne_empty_iff_nonempty.mp hane)
    (fun x hx p hp hxp => block_subset_of_coarser hP.1 hdomR hPR' ha hp hx hxp)
    (fun x hx q hq hxq => block_subset_of_coarser hQ.1 hdomR hQR' ha hq hx hxq)
  refine ⟨{Set.univ}, Set.Subset.refl _, ?_⟩
  rw [hau, whole_dom, hdomR]
  simp

/-- Halbeisen 12.S.three_infinite_blocks_exercise. There are three infinite partitions of ω, each in
`omegaInfPartitions`, with the pattern of the example and with every block of each of them infinite. -/
theorem exists_three_infinite_partitions_with_infinite_blocks :
    ∃ X Y Z : Set (Set ℕ), X ∈ omegaInfPartitions ∧ Y ∈ omegaInfPartitions ∧ Z ∈ omegaInfPartitions ∧
      HasSingletonJoinWholeMeetPattern X Y Z ∧
      (∀ b ∈ X, b.Infinite) ∧ (∀ b ∈ Y, b.Infinite) ∧ (∀ b ∈ Z, b.Infinite) := by
  have hR : IsPartitionOf Set.univ rowsP := isPartitionOf_univ_fiber _ fst_surj
  have hC : IsPartitionOf Set.univ colsP := isPartitionOf_univ_fiber _ snd_surj
  have hX : IsPartitionOf Set.univ xorP := isPartitionOf_univ_fiber _ xor_surj
  have hRi : rowsP.Infinite := Set.infinite_range_of_injective (fiber_injective _ fst_surj)
  have hCi : colsP.Infinite := Set.infinite_range_of_injective (fiber_injective _ snd_surj)
  have hXi : xorP.Infinite := Set.infinite_range_of_injective (fiber_injective _ xor_surj)
  have hRb : ∀ b ∈ rowsP, b.Infinite := by
    rintro _ ⟨k, rfl⟩
    exact fiber_infinite (fun p => (Nat.unpair p).1) k (fun m => Nat.pair k m)
      (fun a b h => (Nat.pair_eq_pair.mp h).2) (fun m => by simp [Nat.unpair_pair])
  have hCb : ∀ b ∈ colsP, b.Infinite := by
    rintro _ ⟨k, rfl⟩
    exact fiber_infinite (fun p => (Nat.unpair p).2) k (fun m => Nat.pair m k)
      (fun a b h => (Nat.pair_eq_pair.mp h).1) (fun m => by simp [Nat.unpair_pair])
  have hXb : ∀ b ∈ xorP, b.Infinite := by
    rintro _ ⟨k, rfl⟩
    exact fiber_infinite (fun p => (Nat.unpair p).1 ^^^ (Nat.unpair p).2) k
      (fun m => Nat.pair m (m ^^^ k)) (fun a b h => (Nat.pair_eq_pair.mp h).1)
      (fun m => by simp [Nat.unpair_pair])
  -- rows and columns meet in at most one point
  have hcRC : ∀ p ∈ rowsP, ∀ q ∈ colsP, ∀ x ∈ p, ∀ y ∈ p, x ∈ q → y ∈ q → x = y := by
    rintro _ ⟨k, rfl⟩ _ ⟨m, rfl⟩ x hx y hy hxq hyq
    have hx1 : (Nat.unpair x).1 = k := hx
    have hy1 : (Nat.unpair y).1 = k := hy
    have hx2 : (Nat.unpair x).2 = m := hxq
    have hy2 : (Nat.unpair y).2 = m := hyq
    exact pair_unpair_eq (hx1.trans hy1.symm) (hx2.trans hy2.symm)
  -- rows and classes meet in at most one point
  have hcRX : ∀ p ∈ rowsP, ∀ q ∈ xorP, ∀ x ∈ p, ∀ y ∈ p, x ∈ q → y ∈ q → x = y := by
    rintro _ ⟨k, rfl⟩ _ ⟨j, rfl⟩ x hx y hy hxq hyq
    have hx1 : (Nat.unpair x).1 = k := hx
    have hy1 : (Nat.unpair y).1 = k := hy
    have hxq' : (Nat.unpair x).1 ^^^ (Nat.unpair x).2 = j := hxq
    have hyq' : (Nat.unpair y).1 ^^^ (Nat.unpair y).2 = j := hyq
    rw [hx1] at hxq'
    rw [hy1] at hyq'
    exact pair_unpair_eq (hx1.trans hy1.symm) (xor_cancel_left (hxq'.trans hyq'.symm))
  -- columns and classes meet in at most one point
  have hcCX : ∀ p ∈ colsP, ∀ q ∈ xorP, ∀ x ∈ p, ∀ y ∈ p, x ∈ q → y ∈ q → x = y := by
    rintro _ ⟨m, rfl⟩ _ ⟨j, rfl⟩ x hx y hy hxq hyq
    have hx2 : (Nat.unpair x).2 = m := hx
    have hy2 : (Nat.unpair y).2 = m := hy
    have hxq' : (Nat.unpair x).1 ^^^ (Nat.unpair x).2 = j := hxq
    have hyq' : (Nat.unpair y).1 ^^^ (Nat.unpair y).2 = j := hyq
    rw [hx2] at hxq'
    rw [hy2] at hyq'
    exact pair_unpair_eq (xor_cancel_right (hxq'.trans hyq'.symm)) (hx2.trans hy2.symm)
  -- every point of a closed set containing a point of a row, column or class is reached
  have hdiagOf : ∀ a : Set ℕ, ∀ u, (∀ x ∈ a, ∀ q ∈ xorP, x ∈ q → q ⊆ a) → Nat.pair u u ∈ a →
      ∀ v, Nat.pair v v ∈ a := by
    intro a u hxor hu v
    have hq0 : ({p : ℕ | (Nat.unpair p).1 ^^^ (Nat.unpair p).2 = 0} : Set ℕ) ⊆ a :=
      hxor (Nat.pair u u) hu _ ⟨0, rfl⟩ (by simp [Nat.unpair_pair])
    exact hq0 (by simp [Nat.unpair_pair])
  have hconnRC : ∀ a : Set ℕ, a.Nonempty → (∀ x ∈ a, ∀ p ∈ rowsP, x ∈ p → p ⊆ a) →
      (∀ x ∈ a, ∀ q ∈ colsP, x ∈ q → q ⊆ a) → a = Set.univ := by
    rintro a ⟨x0, hx0⟩ hrow hcol
    refine Set.eq_univ_of_forall fun t => ?_
    have hQ : ({p : ℕ | (Nat.unpair p).2 = (Nat.unpair x0).2} : Set ℕ) ⊆ a :=
      hcol x0 hx0 _ ⟨(Nat.unpair x0).2, rfl⟩ rfl
    have hcolA : ∀ u, Nat.pair u (Nat.unpair x0).2 ∈ a := fun u =>
      hQ (by simp [Nat.unpair_pair])
    have hR' : ({p : ℕ | (Nat.unpair p).1 = (Nat.unpair t).1} : Set ℕ) ⊆ a :=
      hrow (Nat.pair (Nat.unpair t).1 (Nat.unpair x0).2) (hcolA _) _ ⟨(Nat.unpair t).1, rfl⟩
        (by simp [Nat.unpair_pair])
    exact hR' rfl
  have hconnRX : ∀ a : Set ℕ, a.Nonempty → (∀ x ∈ a, ∀ p ∈ rowsP, x ∈ p → p ⊆ a) →
      (∀ x ∈ a, ∀ q ∈ xorP, x ∈ q → q ⊆ a) → a = Set.univ := by
    rintro a ⟨x0, hx0⟩ hrow hxor
    refine Set.eq_univ_of_forall fun t => ?_
    have hRow : ({p : ℕ | (Nat.unpair p).1 = (Nat.unpair x0).1} : Set ℕ) ⊆ a :=
      hrow x0 hx0 _ ⟨(Nat.unpair x0).1, rfl⟩ rfl
    have hdiag : Nat.pair (Nat.unpair x0).1 (Nat.unpair x0).1 ∈ a :=
      hRow (by simp [Nat.unpair_pair])
    have hall := hdiagOf a _ hxor hdiag
    have hRt : ({p : ℕ | (Nat.unpair p).1 = (Nat.unpair t).1} : Set ℕ) ⊆ a :=
      hrow (Nat.pair (Nat.unpair t).1 (Nat.unpair t).1) (hall _) _ ⟨(Nat.unpair t).1, rfl⟩
        (by simp [Nat.unpair_pair])
    exact hRt rfl
  have hconnCX : ∀ a : Set ℕ, a.Nonempty → (∀ x ∈ a, ∀ p ∈ colsP, x ∈ p → p ⊆ a) →
      (∀ x ∈ a, ∀ q ∈ xorP, x ∈ q → q ⊆ a) → a = Set.univ := by
    rintro a ⟨x0, hx0⟩ hcol hxor
    refine Set.eq_univ_of_forall fun t => ?_
    have hCol : ({p : ℕ | (Nat.unpair p).2 = (Nat.unpair x0).2} : Set ℕ) ⊆ a :=
      hcol x0 hx0 _ ⟨(Nat.unpair x0).2, rfl⟩ rfl
    have hdiag : Nat.pair (Nat.unpair x0).2 (Nat.unpair x0).2 ∈ a :=
      hCol (by simp [Nat.unpair_pair])
    have hall := hdiagOf a _ hxor hdiag
    have hCt : ({p : ℕ | (Nat.unpair p).2 = (Nat.unpair t).2} : Set ℕ) ⊆ a :=
      hcol (Nat.pair (Nat.unpair t).2 (Nat.unpair t).2) (hall _) _ ⟨(Nat.unpair t).2, rfl⟩
        (by simp [Nat.unpair_pair])
    exact hCt rfl
  have hmem1 : rowsP ∈ omegaInfPartitions := show IsPartitionOf Set.univ rowsP ∧ rowsP.Infinite from ⟨hR, hRi⟩
  have hmem2 : colsP ∈ omegaInfPartitions := show IsPartitionOf Set.univ colsP ∧ colsP.Infinite from ⟨hC, hCi⟩
  have hmem3 : xorP ∈ omegaInfPartitions := show IsPartitionOf Set.univ xorP ∧ xorP.Infinite from ⟨hX, hXi⟩
  have hpat : IsPartitionJoin rowsP colsP singletonPartitionOmega ∧
      IsPartitionJoin rowsP xorP singletonPartitionOmega ∧
      IsPartitionJoin colsP xorP singletonPartitionOmega ∧
      IsPartitionMeet rowsP colsP wholePartitionOmega ∧
      IsPartitionMeet rowsP xorP wholePartitionOmega ∧
      IsPartitionMeet colsP xorP wholePartitionOmega :=
    ⟨join_singletons hR hC hcRC, join_singletons hR hX hcRX, join_singletons hC hX hcCX,
      meet_univ hR hC hconnRC, meet_univ hR hX hconnRX, meet_univ hC hX hconnCX⟩
  refine ⟨rowsP, colsP, xorP, hmem1, hmem2, hmem3, hpat, hRb, hCb, hXb⟩

end Halbeisen
