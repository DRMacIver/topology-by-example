/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.generalisation_1_fails: a two-colouring of two-block partitions

The item states that the partition form of Ramsey's theorem (Generalisation 1) fails, and that a
counterexample already exists for two blocks. The statement here is the case `n = 2` only: there is a
two-colouring of the two-block partitions of `ω` such that, for every infinite partition `X`, the
two-block partitions coarser than `X` realise both colours. The two-block partitions are `omegaNBlocks 2`,
the sets `(X)^2` are `xNBlocks X 2`, and the colours are `Fin 2`. A colouring is a total function on
`Set (Set ℕ)`, and only its values on `omegaNBlocks 2` matter. The item gives no explicit colouring (its
construction is by transfinite recursion), so the statement is existential. The general failure of
Generalisation 1 (item 12.S.generalisation_1, which has no formal content of its own) is not stated.
Dichromatic is unfolded as "both colours occur"; the glossary has no entry for it.

Proof. The infinite partitions form a set of cardinality at most the continuum, so they can be listed
along a well-order in which each partition has fewer than continuum-many predecessors. Along that order a
pair of distinct two-block coarsenings is chosen for each partition, avoiding all pairs chosen so far;
this is possible because a partition has continuum-many two-block coarsenings, obtained from subsets of a
countably infinite family of its blocks. The colouring gives colour `0` to the first member of each pair
and colour `1` to the second, which the choice makes consistent.

Not formalized: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set Cardinal

/-! ### Partitions and blocks -/

private lemma ne_empty_of_mem_partition {X : Set (Set ℕ)} (hX : IsPartition X) {b : Set ℕ} (hb : b ∈ X) :
    b.Nonempty := by
  rcases Set.eq_empty_or_nonempty b with h | h
  · rw [h] at hb
    exact absurd hb hX.1
  · exact h

private lemma eq_of_mem_of_mem {X : Set (Set ℕ)} (hX : IsPartition X) {b c : Set ℕ} (hb : b ∈ X)
    (hc : c ∈ X) {x : ℕ} (hxb : x ∈ b) (hxc : x ∈ c) : b = c := by
  by_contra hne
  exact Set.disjoint_left.mp (hX.2 b hb c hc hne) hxb hxc

private lemma exists_block {X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X) (m : ℕ) :
    ∃ b ∈ X, m ∈ b := by
  have hm : m ∈ ⋃₀ X := by
    rw [hX.2]
    exact Set.mem_univ m
  exact Set.mem_sUnion.mp hm

/-- The relation on `ℕ` of lying in a common block. -/
private def relOf (X : Set (Set ℕ)) : Set (ℕ × ℕ) :=
  {p | ∃ b ∈ X, p.1 ∈ b ∧ p.2 ∈ b}

private lemma relOf_row {X : Set (Set ℕ)} (hX : IsPartition X) {b : Set ℕ} (hb : b ∈ X) {m : ℕ}
    (hm : m ∈ b) : {n | (m, n) ∈ relOf X} = b := by
  ext n
  constructor
  · rintro ⟨c, hc, hmc, hnc⟩
    have hcb : c = b := eq_of_mem_of_mem hX hc hb hmc hm
    exact hcb ▸ hnc
  · intro hn
    exact ⟨b, hb, hm, hn⟩

private lemma relOf_subset {X X' : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X)
    (hX' : IsPartitionOf Set.univ X') (h : relOf X = relOf X') : X ⊆ X' := by
  intro b hb
  obtain ⟨m, hm⟩ := ne_empty_of_mem_partition hX.1 hb
  have e := relOf_row hX.1 hb hm
  have hrow : {n | (m, n) ∈ relOf X'} ∈ X' := by
    obtain ⟨c, hc, hmc⟩ := exists_block hX' m
    rw [relOf_row hX'.1 hc hmc]
    exact hc
  rw [← h] at hrow
  rw [← e]
  exact hrow

/-- The infinite partitions of `ω`, as a type. -/
private abbrev Tpart : Type := {X : Set (Set ℕ) // X ∈ omegaInfPartitions}

private lemma relOf_injective : Function.Injective (fun X : Tpart => relOf X.1) := by
  intro X Y h
  apply Subtype.ext
  apply Set.Subset.antisymm
  · exact relOf_subset X.2.1 Y.2.1 h
  · exact relOf_subset Y.2.1 X.2.1 h.symm

private lemma card_setNatPairs : #(Set (ℕ × ℕ)) = 𝔠 := by
  rw [Cardinal.mk_set, Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_id]
  rw [Cardinal.aleph0_mul_aleph0, Cardinal.two_power_aleph0]

private lemma card_setNat : #(Set ℕ) = 𝔠 := by
  rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]

private lemma card_Tpart_le : #Tpart ≤ 𝔠 := by
  have h : #Tpart ≤ #(Set (ℕ × ℕ)) := Cardinal.mk_le_of_injective relOf_injective
  rwa [card_setNatPairs] at h

/-! ### Enumerating the infinite partitions along a well-order of length continuum -/

/-- An ordinal of cardinality continuum, as a type. -/
private abbrev Alpha : Type := (Cardinal.continuum.{0}).ord.ToType

private lemma card_Alpha : #Alpha = 𝔠 := Cardinal.mk_ord_toType _

/-- An injection of the infinite partitions into `Alpha`. -/
private noncomputable def emb : Tpart ↪ Alpha :=
  Classical.choice ((Cardinal.le_def _ _).mp (by rw [card_Alpha]; exact card_Tpart_le))

private lemma card_below (x : Tpart) : #{y : Tpart // emb y < emb x} < 𝔠 := by
  have hinj : Function.Injective
      (fun y : {y : Tpart // emb y < emb x} => (⟨emb y.1, y.2⟩ : Set.Iio (emb x))) := by
    intro a b hab
    exact Subtype.ext (emb.injective (congrArg Subtype.val hab))
  have h1 : #{y : Tpart // emb y < emb x} ≤ #(Set.Iio (emb x)) :=
    Cardinal.mk_le_of_injective hinj
  have h2 : #(Set.Iio (emb x)) < #Alpha :=
    Cardinal.mk_Iio_lt (emb x) (by rw [card_Alpha, Ordinal.type_toType])
  rw [card_Alpha] at h2
  exact lt_of_le_of_lt h1 h2

/-! ### Two-block coarsenings of an infinite partition -/

private lemma two_outside (S : Set (Set ℕ)) (hS : #S < 𝔠) :
    ∃ t1 t2 : Set ℕ, t1 ∉ S ∧ t2 ∉ S ∧ t1 ≠ t2 := by
  by_contra hcon
  have hsub : (Sᶜ : Set (Set ℕ)).Subsingleton := fun a ha b hb => by
    by_contra hne
    exact hcon ⟨a, b, ha, hb, hne⟩
  have h1 : #(Sᶜ : Set (Set ℕ)) ≤ 1 := Cardinal.mk_le_one_iff_set_subsingleton.mpr hsub
  have hcov : (Set.univ : Set (Set ℕ)) ⊆ S ∪ (Sᶜ : Set (Set ℕ)) := by
    intro t _
    by_cases h : t ∈ S
    · exact Or.inl h
    · exact Or.inr h
  have hU : #(Set.univ : Set (Set ℕ)) ≤ #(S ∪ (Sᶜ : Set (Set ℕ)) : Set (Set ℕ)) := Cardinal.mk_le_mk_of_subset hcov
  rw [Cardinal.mk_univ, card_setNat] at hU
  have hA := Cardinal.mk_union_le S (Sᶜ : Set (Set ℕ))
  have h1c : (1 : Cardinal) < 𝔠 := lt_of_lt_of_le Cardinal.one_lt_aleph0 Cardinal.aleph0_le_continuum
  have hlt : #S + #(Sᶜ : Set (Set ℕ)) < 𝔠 :=
    Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hS (lt_of_le_of_lt h1 h1c)
  exact absurd (hU.trans hA) (not_le.mpr hlt)

/-- The blocks of `X` in a fixed enumeration, for an infinite `X`. -/
private noncomputable def blk (X : Set (Set ℕ)) (hXi : X.Infinite) (n : ℕ) : Set ℕ :=
  ((Set.Infinite.natEmbedding X hXi n : X) : Set ℕ)

private lemma blk_mem (X : Set (Set ℕ)) (hXi : X.Infinite) (n : ℕ) : blk X hXi n ∈ X :=
  (Set.Infinite.natEmbedding X hXi n).2

private lemma blk_inj (X : Set (Set ℕ)) (hXi : X.Infinite) : Function.Injective (blk X hXi) := by
  intro a b h
  exact (Set.Infinite.natEmbedding X hXi).injective (Subtype.ext h)

/-- The blocks of `X` that are taken into `R`: the block `blk 1` and the blocks `blk (n+2)` for `n ∈ t`. -/
private def Rfam (X : Set (Set ℕ)) (hXi : X.Infinite) (t : Set ℕ) : Set (Set ℕ) :=
  {c | c ∈ X ∧ (c = blk X hXi 1 ∨ ∃ n ∈ t, c = blk X hXi (n + 2))}

/-- The two-block partition attached to `t`. -/
private def Yfam (X : Set (Set ℕ)) (hXi : X.Infinite) (t : Set ℕ) : Set (Set ℕ) :=
  {⋃₀ Rfam X hXi t, ⋃₀ (X \ Rfam X hXi t)}

private lemma Rfam_sub (X : Set (Set ℕ)) (hXi : X.Infinite) (t : Set ℕ) : Rfam X hXi t ⊆ X :=
  fun _ hc => hc.1

private lemma mem_Rfam_blk (X : Set (Set ℕ)) (hXi : X.Infinite) (t : Set ℕ) (n : ℕ) :
    blk X hXi (n + 2) ∈ Rfam X hXi t ↔ n ∈ t := by
  unfold Rfam
  constructor
  · rintro ⟨-, h | ⟨m, hm, h⟩⟩
    · have := blk_inj X hXi h
      omega
    · have hnm : n = m := by
        have := blk_inj X hXi h
        omega
      rw [hnm]
      exact hm
  · intro hn
    exact ⟨blk_mem X hXi _, Or.inr ⟨n, hn, rfl⟩⟩

private lemma blk_not_mem_Rfam_zero (X : Set (Set ℕ)) (hXi : X.Infinite) (t : Set ℕ) :
    blk X hXi 0 ∉ Rfam X hXi t := by
  unfold Rfam
  rintro ⟨-, h | ⟨m, hm, h⟩⟩
  · have := blk_inj X hXi h
    omega
  · have := blk_inj X hXi h
    omega

private lemma blk_mem_Rfam_one (X : Set (Set ℕ)) (hXi : X.Infinite) (t : Set ℕ) :
    blk X hXi 1 ∈ Rfam X hXi t := by
  unfold Rfam
  exact ⟨blk_mem X hXi 1, Or.inl rfl⟩

private lemma sUnion_Rfam_union (X : Set (Set ℕ)) (hX : IsPartitionOf Set.univ X) (hXi : X.Infinite)
    (t : Set ℕ) : (⋃₀ Rfam X hXi t) ∪ ⋃₀ (X \ Rfam X hXi t) = Set.univ := by
  rw [← Set.sUnion_union, Set.union_sdiff_cancel (Rfam_sub X hXi t), hX.2]

private lemma disj_Rfam (X : Set (Set ℕ)) (hX : IsPartitionOf Set.univ X) (hXi : X.Infinite)
    (t : Set ℕ) {x : ℕ} (h1 : x ∈ ⋃₀ Rfam X hXi t) (h2 : x ∈ ⋃₀ (X \ Rfam X hXi t)) : False := by
  obtain ⟨b, hbR, hxb⟩ := Set.mem_sUnion.mp h1
  obtain ⟨c, ⟨hcX, hcR⟩, hxc⟩ := Set.mem_sUnion.mp h2
  have hne : b ≠ c := fun h => hcR (h ▸ hbR)
  exact Set.disjoint_left.mp (hX.1.2 b hbR.1 c hcX hne) hxb hxc

private lemma mem_Rfam_of_sub (X : Set (Set ℕ)) (hX : IsPartition X) (hXi : X.Infinite) (t : Set ℕ)
    {c : Set ℕ} (hcX : c ∈ X) (hcne : c.Nonempty) (hsub : c ⊆ ⋃₀ Rfam X hXi t) :
    c ∈ Rfam X hXi t := by
  obtain ⟨x, hx⟩ := hcne
  obtain ⟨b, hbR, hxb⟩ := Set.mem_sUnion.mp (hsub hx)
  have hbc : b = c := eq_of_mem_of_mem hX (Rfam_sub X hXi t hbR) hcX hxb hx
  exact hbc ▸ hbR

private lemma mem_iff_sub_Rfam (X : Set (Set ℕ)) (hX : IsPartitionOf Set.univ X) (hXi : X.Infinite)
    (t : Set ℕ) (n : ℕ) : n ∈ t ↔ blk X hXi (n + 2) ⊆ ⋃₀ Rfam X hXi t := by
  constructor
  · intro hn
    exact Set.subset_sUnion_of_mem ((mem_Rfam_blk X hXi t n).mpr hn)
  · intro hsub
    exact (mem_Rfam_blk X hXi t n).mp
      (mem_Rfam_of_sub X hX.1 hXi t (blk_mem X hXi _)
        (ne_empty_of_mem_partition hX.1 (blk_mem X hXi _)) hsub)

private lemma Yfam_mem (X : Set (Set ℕ)) (hX : IsPartitionOf Set.univ X) (hXi : X.Infinite) (t : Set ℕ) :
    Yfam X hXi t ∈ xNBlocks X 2 := by
  have hB1 : blk X hXi 1 ⊆ ⋃₀ Rfam X hXi t := Set.subset_sUnion_of_mem (blk_mem_Rfam_one X hXi t)
  have hB0 : blk X hXi 0 ⊆ ⋃₀ (X \ Rfam X hXi t) :=
    Set.subset_sUnion_of_mem ⟨blk_mem X hXi 0, blk_not_mem_Rfam_zero X hXi t⟩
  obtain ⟨x1, hx1⟩ := ne_empty_of_mem_partition hX.1 (blk_mem X hXi 1)
  obtain ⟨x0, hx0⟩ := ne_empty_of_mem_partition hX.1 (blk_mem X hXi 0)
  have hne1 : (⋃₀ Rfam X hXi t) ≠ ∅ := fun h => by
    have := hB1 hx1
    rw [h] at this
    simp at this
  have hne0 : (⋃₀ (X \ Rfam X hXi t)) ≠ ∅ := fun h => by
    have := hB0 hx0
    rw [h] at this
    simp at this
  have hdisj : Disjoint (⋃₀ Rfam X hXi t) (⋃₀ (X \ Rfam X hXi t)) :=
    Set.disjoint_left.mpr fun x h1 h2 => disj_Rfam X hX hXi t h1 h2
  have hpart : IsPartition (Yfam X hXi t) := by
    refine ⟨?_, ?_⟩
    · rintro (h | h)
      · exact hne1 h.symm
      · exact hne0 h.symm
    · intro p hp q hq hpq
      unfold Yfam at hp hq
      rcases hp with rfl | rfl <;> rcases hq with rfl | rfl
      · exact absurd rfl hpq
      · exact hdisj
      · exact hdisj.symm
      · exact absurd rfl hpq
  have hcover : ⋃₀ Yfam X hXi t = Set.univ := by
    unfold Yfam
    rw [Set.sUnion_pair]
    exact sUnion_Rfam_union X hX hXi t
  have hdomX : partitionDom X = Set.univ := hX.2
  have hdomY : partitionDom (Yfam X hXi t) = Set.univ := hcover
  have hne : (⋃₀ Rfam X hXi t) ≠ (⋃₀ (X \ Rfam X hXi t)) := by
    intro h
    have h1 : x1 ∈ ⋃₀ Rfam X hXi t := hB1 hx1
    have h2 : x1 ∈ ⋃₀ (X \ Rfam X hXi t) := by
      rw [← h]
      exact h1
    exact disj_Rfam X hX hXi t h1 h2
  refine ⟨⟨⟨hpart, hcover⟩, ?_⟩, ?_⟩
  · unfold Yfam
    rw [Set.encard_pair hne]
    rfl
  · unfold IsCoarserThan
    intro p hp
    unfold Yfam at hp
    rcases hp with rfl | rfl
    · refine ⟨Rfam X hXi t, Rfam_sub X hXi t, ?_⟩
      rw [hdomX, hdomY]
      simp
    · refine ⟨X \ Rfam X hXi t, Set.sdiff_subset, ?_⟩
      rw [hdomX, hdomY]
      simp

private lemma Yfam_injective (X : Set (Set ℕ)) (hX : IsPartitionOf Set.univ X) (hXi : X.Infinite)
    {t s : Set ℕ} (h : Yfam X hXi t = Yfam X hXi s) : t = s := by
  have hB1s : blk X hXi 1 ⊆ ⋃₀ Rfam X hXi s := Set.subset_sUnion_of_mem (blk_mem_Rfam_one X hXi s)
  have hB1t : blk X hXi 1 ⊆ ⋃₀ Rfam X hXi t := Set.subset_sUnion_of_mem (blk_mem_Rfam_one X hXi t)
  have hmem : ⋃₀ Rfam X hXi t ∈ Yfam X hXi s := h ▸ Set.mem_insert _ _
  obtain ⟨x1, hx1⟩ := ne_empty_of_mem_partition hX.1 (blk_mem X hXi 1)
  have hA : ⋃₀ Rfam X hXi t = ⋃₀ Rfam X hXi s := by
    rcases hmem with h1 | h1
    · exact h1
    · exfalso
      have hxt : x1 ∈ ⋃₀ Rfam X hXi t := hB1t hx1
      rw [h1] at hxt
      exact disj_Rfam X hX hXi s (hB1s hx1) hxt
  ext n
  rw [mem_iff_sub_Rfam X hX hXi t n, mem_iff_sub_Rfam X hX hXi s n, hA]

/-! ### Choosing the pairs along the well-order -/

/-- A pair of two-block partitions. -/
private abbrev Pair : Type := Set (Set ℕ) × Set (Set ℕ)

private lemma pair_exists {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) (F : Set (Set (Set ℕ)))
    (hF : #F < 𝔠) :
    ∃ p : Pair, p.1 ∈ xNBlocks X 2 ∧ p.2 ∈ xNBlocks X 2 ∧ p.1 ≠ p.2 ∧ p.1 ∉ F ∧ p.2 ∉ F := by
  obtain ⟨hX1, hXi⟩ := hX
  have hS : #({t : Set ℕ | Yfam X hXi t ∈ F}) < 𝔠 := by
    have hle : #({t : Set ℕ | Yfam X hXi t ∈ F}) ≤ #F := by
      refine Cardinal.mk_le_of_injective
        (f := fun t : {t : Set ℕ | Yfam X hXi t ∈ F} => (⟨Yfam X hXi t.1, t.2⟩ : F)) ?_
      intro a b hab
      exact Subtype.ext (Yfam_injective X hX1 hXi (t := a.1) (s := b.1) (congrArg Subtype.val hab))
    exact lt_of_le_of_lt hle hF
  obtain ⟨t1, t2, h1, h2, hne⟩ := two_outside {t : Set ℕ | Yfam X hXi t ∈ F} hS
  refine ⟨(Yfam X hXi t1, Yfam X hXi t2), Yfam_mem X hX1 hXi t1, Yfam_mem X hX1 hXi t2, ?_, h1, h2⟩
  intro h
  exact hne (Yfam_injective X hX1 hXi (t := t1) (s := t2) h)

/-- The earlier pairs that a partition `x` must avoid: the pairs chosen for the partitions below `x`. -/
private def predSet (x : Tpart) (rec : ∀ y : Tpart, emb y < emb x → Pair) : Set (Set (Set ℕ)) :=
  {p | ∃ (y : Tpart) (h : emb y < emb x), p = (rec y h).1 ∨ p = (rec y h).2}

private lemma predSet_card (x : Tpart) (rec : ∀ y : Tpart, emb y < emb x → Pair) :
    #(predSet x rec) < 𝔠 := by
  let φ : {y : Tpart // emb y < emb x} × Bool → Set (Set ℕ) :=
    fun q => cond q.2 (rec q.1.1 q.1.2).2 (rec q.1.1 q.1.2).1
  have hsub : predSet x rec ⊆ Set.range φ := by
    rintro p ⟨y, h, hp | hp⟩
    · exact ⟨(⟨y, h⟩, false), hp.symm⟩
    · exact ⟨(⟨y, h⟩, true), hp.symm⟩
  have hdom : #({y : Tpart // emb y < emb x} × Bool) < 𝔠 := by
    have h2 : (2 : Cardinal) < 𝔠 :=
      lt_of_lt_of_le (by exact_mod_cast Cardinal.natCast_lt_aleph0 (n := 2))
        Cardinal.aleph0_le_continuum
    have e : #({y : Tpart // emb y < emb x} × Bool) = #{y : Tpart // emb y < emb x} * 2 := by
      rw [Cardinal.mk_prod, Cardinal.mk_bool]
      simp
    rw [e]
    exact Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum (card_below x) h2
  exact lt_of_le_of_lt (le_trans (Cardinal.mk_le_mk_of_subset hsub) Cardinal.mk_range_le) hdom

private noncomputable def stepPair (x : Tpart) (rec : ∀ y : Tpart, emb y < emb x → Pair) : Pair :=
  Classical.choose (pair_exists x.2 (predSet x rec) (predSet_card x rec))

private lemma stepPair_spec (x : Tpart) (rec : ∀ y : Tpart, emb y < emb x → Pair) :
    (stepPair x rec).1 ∈ xNBlocks x.1 2 ∧ (stepPair x rec).2 ∈ xNBlocks x.1 2 ∧
      (stepPair x rec).1 ≠ (stepPair x rec).2 ∧ (stepPair x rec).1 ∉ predSet x rec ∧
      (stepPair x rec).2 ∉ predSet x rec :=
  Classical.choose_spec (pair_exists x.2 (predSet x rec) (predSet_card x rec))

/-- The pairs, defined by transfinite recursion along the well-order of the infinite partitions. -/
private noncomputable def chosen : Tpart → Pair :=
  WellFounded.fix (InvImage.wf emb wellFounded_lt) (fun x rec => stepPair x rec)

private lemma chosen_eq (x : Tpart) : chosen x = stepPair x (fun y _ => chosen y) :=
  WellFounded.fix_eq _ _ _

private lemma chosen_spec (x : Tpart) :
    (chosen x).1 ∈ xNBlocks x.1 2 ∧ (chosen x).2 ∈ xNBlocks x.1 2 ∧
      (chosen x).1 ≠ (chosen x).2 ∧ (chosen x).1 ∉ predSet x (fun y _ => chosen y) ∧
      (chosen x).2 ∉ predSet x (fun y _ => chosen y) := by
  rw [chosen_eq x]
  exact stepPair_spec x (fun y _ => chosen y)

open Classical in
/-- The colouring: colour `0` on the first pairs, colour `1` elsewhere. -/private noncomputable def colour (Y : Set (Set ℕ)) : Fin 2 :=
  if ∃ x : Tpart, Y = (chosen x).1 then 0 else 1

/-- Halbeisen 12.S.generalisation_1_fails. There is a two-colouring of the two-block partitions of `ω` such
that every infinite partition `X` has two-block coarsenings of both colours. -/
theorem exists_two_colouring_both_colours_in_xNBlocks :
    ∃ π : Set (Set ℕ) → Fin 2, ∀ X ∈ omegaInfPartitions,
      ∃ Y0 ∈ xNBlocks X 2, ∃ Y1 ∈ xNBlocks X 2, π Y0 = 0 ∧ π Y1 = 1 := by
  refine ⟨colour, fun X hX => ?_⟩
  obtain ⟨h1, h2, h3, -, h5⟩ := chosen_spec ⟨X, hX⟩
  refine ⟨(chosen ⟨X, hX⟩).1, h1, (chosen ⟨X, hX⟩).2, h2, ?_, ?_⟩
  · unfold colour
    split_ifs with h
    · rfl
    · exact absurd ⟨⟨X, hX⟩, rfl⟩ h
  · have hnot : ¬ ∃ y : Tpart, (chosen ⟨X, hX⟩).2 = (chosen y).1 := by
      rintro ⟨y, hy⟩
      by_cases hyx : y = ⟨X, hX⟩
      · subst hyx
        exact h3 hy.symm
      · have hne : emb y ≠ emb ⟨X, hX⟩ := fun h => hyx (emb.injective h)
        rcases lt_or_gt_of_ne hne with hlt | hlt
        · exact h5 ⟨y, hlt, Or.inl hy⟩
        · obtain ⟨-, -, -, hy1, -⟩ := chosen_spec y
          exact hy1 ⟨⟨X, hX⟩, hlt, Or.inr hy.symm⟩
    simp [colour, hnot]

end Halbeisen
