/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen, Related Result 102: The dual shattering number

This file states the three bounds that the Related Result attributes to the literature for the dual shattering
number `dualShatteringNumber` and the shattering number `shatteringNumber` of Chapter 9: the dual shattering number
is at least `ℵ₁`, at most the shattering number, and the shattering number is at most the continuum. The first bound
is stated under the hypothesis that a shattering family of mao families exists, which the book presupposes when it
takes the least cardinality of such a family; without it the glossary's junk value `0` would make the bound false.
The second bound takes the same hypothesis, so that `dualShatteringNumber` is a genuine minimum there too. The
shattering number needs no such hypothesis: shattering families exist (Chapter 9 constructs one of size `𝔠`).
The Related Result's definitions (almost orthogonality, compatibility, mao families, shattering and the dual
shattering number) are glossary notions and are not restated. The consistency statements that accompany the bounds
are metamathematical and are not stated here.

The file also proves that shattering families of mao families exist, so that `dualShatteringNumber` is a genuine
minimum, attained by some shattering family, and is positive; the existence hypotheses of the first two bounds are
therefore always satisfied. The witness is the family of all mao families. Given an infinite partition `X`, sort
infinitely many of its blocks into infinitely many infinite groups; for each group, keep its blocks and merge all
other blocks of `X` into one block. The resulting partitions are infinite and coarser than `X`, hence compatible
with `X`, and any two of them have the one-block partition as their meet, hence are almost orthogonal. By Zorn's
lemma they extend to a maximal almost orthogonal family, which is infinite and contains two partitions compatible
with `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen, Related Result 102. Whenever a shattering family of mao families exists, the dual shattering number
is at least `ℵ₁`. -/
def RelatedResult.aleph_one_le_dualShatteringNumber : Prop :=
  (∃ H : Set (Set (Set (Set ℕ))), IsDualShatteringFamily H) →
    Cardinal.aleph 1 ≤ dualShatteringNumber

/-- Halbeisen, Related Result 102. Whenever a shattering family of mao families exists, the dual shattering number
is at most the shattering number of Chapter 9. -/
def RelatedResult.dualShatteringNumber_le_shatteringNumber : Prop :=
  (∃ H : Set (Set (Set (Set ℕ))), IsDualShatteringFamily H) →
    dualShatteringNumber ≤ shatteringNumber

/-- Halbeisen, Related Result 102. The shattering number of Chapter 9 is at most the continuum. -/
def RelatedResult.shatteringNumber_le_continuum : Prop :=
  shatteringNumber ≤ Cardinal.continuum

/-! ### Existence of shattering families of mao families -/

namespace RR102

open Set

/-- Two blocks of a partition that share a point are equal. -/
private lemma block_eq {X : Set (Set ℕ)} (hX : IsPartition X) {b b' : Set ℕ} (hb : b ∈ X) (hb' : b' ∈ X)
    {a : ℕ} (ha : a ∈ b) (ha' : a ∈ b') : b = b' := by
  by_contra h
  exact Set.disjoint_left.1 (hX.2 b hb b' hb' h) ha ha'

/-- The blocks of a partition are non-empty. -/
private lemma block_nonempty {X : Set (Set ℕ)} (hX : IsPartition X) {b : Set ℕ} (hb : b ∈ X) : b.Nonempty :=
  Set.ne_empty_iff_nonempty.1 fun h => hX.1 (h ▸ hb)

/-- The `k`-th group of blocks `e ⟨k, i⟩`, `i ∈ ℕ`. -/
private def grp (e : ℕ → Set ℕ) (k : ℕ) : Set (Set ℕ) :=
  range fun i => e (Nat.pair k i)

/-- The union of the blocks of `X` outside the `k`-th group. -/
private def rest (X : Set (Set ℕ)) (e : ℕ → Set ℕ) (k : ℕ) : Set ℕ :=
  ⋃₀ (X \ grp e k)

/-- The partition keeping the blocks of the `k`-th group and merging all other blocks of `X`. -/
private def part (X : Set (Set ℕ)) (e : ℕ → Set ℕ) (k : ℕ) : Set (Set ℕ) :=
  insert (rest X e k) (grp e k)

private lemma grp_subset {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (he : ∀ n, e n ∈ X) (k : ℕ) :
    grp e k ⊆ X := by
  rintro _ ⟨i, rfl⟩
  exact he _

private lemma not_mem_grp {e : ℕ → Set ℕ} (hinj : Function.Injective e) {j k : ℕ} (hjk : j ≠ k) (i : ℕ) :
    e (Nat.pair j i) ∉ grp e k := by
  rintro ⟨i', h⟩
  exact hjk (Nat.pair_eq_pair.1 (hinj h)).1.symm

private lemma subset_rest {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (he : ∀ n, e n ∈ X)
    (hinj : Function.Injective e) {j k : ℕ} (hjk : j ≠ k) (i : ℕ) : e (Nat.pair j i) ⊆ rest X e k :=
  Set.subset_sUnion_of_mem ⟨he _, not_mem_grp hinj hjk i⟩

private lemma rest_union {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (hXU : ⋃₀ X = univ)
    (hinj : Function.Injective e) {j k : ℕ} (hjk : j ≠ k) : rest X e j ∪ rest X e k = univ := by
  refine Set.eq_univ_of_forall fun a => ?_
  obtain ⟨b, hb, hab⟩ : a ∈ ⋃₀ X := by rw [hXU]; trivial
  by_cases hj : b ∈ grp e j
  · by_cases hk : b ∈ grp e k
    · obtain ⟨i, rfl⟩ := hj
      exact absurd hk (not_mem_grp hinj hjk i)
    · exact Or.inr ⟨b, ⟨hb, hk⟩, hab⟩
  · exact Or.inl ⟨b, ⟨hb, hj⟩, hab⟩

private lemma rest_disjoint {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (hX : IsPartition X) {k : ℕ} {b : Set ℕ}
    (hb : b ∈ grp e k) (hbX : b ∈ X) : Disjoint (rest X e k) b := by
  refine Set.disjoint_sUnion_left.2 fun c hc => hX.2 c hc.1 b hbX ?_
  rintro rfl
  exact hc.2 hb

private lemma part_isPartitionOf {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (hX : IsPartitionOf univ X)
    (he : ∀ n, e n ∈ X) (hinj : Function.Injective e) (k : ℕ) : IsPartitionOf univ (part X e k) := by
  obtain ⟨hXp, hXU⟩ := hX
  have hrest : (rest X e k).Nonempty :=
    (block_nonempty hXp (he (Nat.pair (k + 1) 0))).mono (subset_rest he hinj (by omega) 0)
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rintro (h | h)
    · exact hrest.ne_empty h.symm
    · exact hXp.1 (grp_subset he k h)
  · rintro p (rfl | hp) q (rfl | hq) hpq
    · exact absurd rfl hpq
    · exact rest_disjoint hXp hq (grp_subset he k hq)
    · exact (rest_disjoint hXp hp (grp_subset he k hp)).symm
    · exact hXp.2 p (grp_subset he k hp) q (grp_subset he k hq) hpq
  · refine Set.eq_univ_of_forall fun a => ?_
    obtain ⟨b, hb, hab⟩ : a ∈ ⋃₀ X := by rw [hXU]; trivial
    by_cases hk : b ∈ grp e k
    · exact ⟨b, Or.inr hk, hab⟩
    · exact ⟨rest X e k, Or.inl rfl, b, ⟨hb, hk⟩, hab⟩

private lemma part_infinite {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (hinj : Function.Injective e) (k : ℕ) :
    (part X e k).Infinite :=
  (Set.infinite_range_of_injective fun _ _ h => (Nat.pair_eq_pair.1 (hinj h)).2).mono
    (Set.subset_insert _ _)

/-- For partitions of `ℕ`, coarseness says that each block of the coarser partition is a union of blocks of
the finer one. -/
private lemma coarser_of {P Q : Set (Set ℕ)} (hP : partitionDom P = univ) (hQ : partitionDom Q = univ)
    (h : ∀ p ∈ P, ∃ R ⊆ Q, p = ⋃₀ R) : IsCoarserThan P Q := by
  intro p hp
  obtain ⟨R, hR, rfl⟩ := h p hp
  refine ⟨R, hR, ?_⟩
  simp [hP, hQ]

private lemma of_coarser {P Q : Set (Set ℕ)} (hP : partitionDom P = univ) (hQ : partitionDom Q = univ)
    (h : IsCoarserThan P Q) : ∀ p ∈ P, ∃ R ⊆ Q, p = ⋃₀ R := by
  intro p hp
  obtain ⟨R, hR, h⟩ := h p hp
  exact ⟨R, hR, by simpa [hP, hQ] using h⟩

private lemma coarser_self (P : Set (Set ℕ)) : IsCoarserThan P P :=
  fun p hp => ⟨{p}, Set.singleton_subset_iff.2 hp, by simp⟩

private lemma part_coarser {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (hX : IsPartitionOf univ X)
    (he : ∀ n, e n ∈ X) (hinj : Function.Injective e) (k : ℕ) : IsCoarserThan (part X e k) X :=
  coarser_of (part_isPartitionOf hX he hinj k).2 hX.2 fun p hp => by
    rcases hp with rfl | hp
    · exact ⟨X \ grp e k, Set.sdiff_subset, rfl⟩
    · exact ⟨{p}, Set.singleton_subset_iff.2 (grp_subset he k hp), (Set.sUnion_singleton p).symm⟩

/-- A block of the finer partition that meets a block of the coarser one lies inside it. -/
private lemma block_subset {Y R' : Set (Set ℕ)} (hY : IsPartition Y) (h : ∀ p ∈ R', ∃ R ⊆ Y, p = ⋃₀ R)
    {p y : Set ℕ} (hp : p ∈ R') (hy : y ∈ Y) {a : ℕ} (ha : a ∈ p) (hay : a ∈ y) : y ⊆ p := by
  obtain ⟨R, hR, rfl⟩ := h p hp
  obtain ⟨r, hr, har⟩ := ha
  obtain rfl : r = y := block_eq hY (hR hr) hy har hay
  exact Set.subset_sUnion_of_mem hr

private lemma compatible {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (hX : X ∈ omegaInfPartitions)
    (he : ∀ n, e n ∈ X) (hinj : Function.Injective e) (k : ℕ) : IsCompatible X (part X e k) := by
  have hY := part_isPartitionOf hX.1 he hinj k
  have hYd : partitionDom (part X e k) = univ := hY.2
  have hXd : partitionDom X = univ := hX.1.2
  refine ⟨part X e k, ⟨hY.1, ?_, part_coarser hX.1 he hinj k, coarser_self _, fun _ _ _ _ h => h⟩,
    hY, part_infinite hinj k⟩
  rw [hYd, hXd, Set.univ_union]

private lemma meet_univ {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (hX : IsPartitionOf univ X)
    (he : ∀ n, e n ∈ X) (hinj : Function.Injective e) {j k : ℕ} (hjk : j ≠ k) :
    IsPartitionMeet (part X e j) (part X e k) {univ} := by
  have hYj := part_isPartitionOf hX he hinj j
  have hYk := part_isPartitionOf hX he hinj k
  have hj : partitionDom (part X e j) = univ := hYj.2
  have hk : partitionDom (part X e k) = univ := hYk.2
  have hU : partitionDom ({univ} : Set (Set ℕ)) = univ := Set.sUnion_singleton _
  refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro h
    exact Set.univ_nonempty.ne_empty (Set.mem_singleton_iff.1 h).symm
  · rintro p rfl q rfl h
    exact absurd rfl h
  · rw [hU, hj, hk, Set.union_self]
  · exact coarser_of hU hj fun p hp =>
      ⟨part X e j, subset_rfl, by rw [Set.mem_singleton_iff.1 hp]; exact hYj.2.symm⟩
  · exact coarser_of hU hk fun p hp =>
      ⟨part X e k, subset_rfl, by rw [Set.mem_singleton_iff.1 hp]; exact hYk.2.symm⟩
  · intro R' hR' hdom h1 h2
    rw [hj, hk, Set.union_self] at hdom
    refine coarser_of hdom hU fun p hp => ⟨{univ}, subset_rfl, ?_⟩
    rw [Set.sUnion_singleton]
    have h1' := of_coarser hdom hj h1
    have h2' := of_coarser hdom hk h2
    obtain ⟨a, ha⟩ := Set.ne_empty_iff_nonempty.1 fun h => hR'.1 (h ▸ hp)
    obtain ⟨c, hc⟩ := block_nonempty hX.1 (he (Nat.pair (j + k + 1) 0))
    have hcj : c ∈ rest X e j := subset_rest he hinj (by omega) 0 hc
    have hck : c ∈ rest X e k := subset_rest he hinj (by omega) 0 hc
    have hrj : rest X e j ∈ part X e j := Set.mem_insert _ _
    have hrk : rest X e k ∈ part X e k := Set.mem_insert _ _
    have ha' : a ∈ rest X e j ∪ rest X e k := by rw [rest_union hX.2 hinj hjk]; trivial
    have hsub : rest X e j ∪ rest X e k ⊆ p := by
      rcases ha' with ha' | ha'
      · have hjp := block_subset hYj.1 h1' hp hrj ha ha'
        exact Set.union_subset hjp (block_subset hYk.1 h2' hp hrk (hjp hcj) hck)
      · have hkp := block_subset hYk.1 h2' hp hrk ha ha'
        exact Set.union_subset (block_subset hYj.1 h1' hp hrj (hkp hck) hcj) hkp
    rw [rest_union hX.2 hinj hjk] at hsub
    exact Set.eq_univ_of_univ_subset hsub

private lemma almostOrthogonal {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (hX : IsPartitionOf univ X)
    (he : ∀ n, e n ∈ X) (hinj : Function.Injective e) {j k : ℕ} (hjk : j ≠ k) :
    IsAlmostOrthogonal (part X e j) (part X e k) :=
  ⟨{univ}, meet_univ hX he hinj hjk, fun h => h.2 (Set.finite_singleton _)⟩

private lemma part_injective {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (hX : IsPartitionOf univ X)
    (he : ∀ n, e n ∈ X) (hinj : Function.Injective e) : Function.Injective (part X e) := by
  intro j k hjk
  by_contra hne
  have hmem : e (Nat.pair j 0) ∈ part X e k := by
    rw [← hjk]
    exact Set.mem_insert_of_mem _ ⟨0, rfl⟩
  rcases hmem with h | h
  · obtain ⟨c, hc⟩ := block_nonempty hX.1 (he (Nat.pair (j + k + 1) 0))
    have hc' : c ∈ e (Nat.pair j 0) := by
      rw [h]
      exact subset_rest he hinj (by omega) 0 hc
    have := (Nat.pair_eq_pair.1 (hinj (block_eq hX.1 (he _) (he _) hc hc'))).1
    omega
  · exact not_mem_grp hinj hne 0 h

/-- Every infinite pairwise almost orthogonal family of infinite partitions extends to a mao family. -/
private lemma exists_mao {F : Set (Set (Set ℕ))} (hF : F ⊆ omegaInfPartitions)
    (hFp : IsPairwiseAlmostOrthogonal F) (hFi : F.Infinite) :
    ∃ A, F ⊆ A ∧ IsMaximalAlmostOrthogonal A := by
  have hS : ∀ c ⊆ {B | B ⊆ omegaInfPartitions ∧ IsPairwiseAlmostOrthogonal B}, IsChain (· ⊆ ·) c →
      c.Nonempty → ∃ ub ∈ {B | B ⊆ omegaInfPartitions ∧ IsPairwiseAlmostOrthogonal B},
        ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain _
    refine ⟨⋃₀ c, ⟨Set.sUnion_subset fun B hB => (hc hB).1, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    rintro P ⟨B, hB, hPB⟩ Q ⟨B', hB', hQB'⟩ hPQ
    rcases hchain.total hB hB' with h | h
    · exact (hc hB').2 P (h hPB) Q hQB' hPQ
    · exact (hc hB).2 P hPB Q (h hQB') hPQ
  obtain ⟨M, hFM, hM⟩ := zorn_subset_nonempty _ hS F ⟨hF, hFp⟩
  exact ⟨M, hFM, hFi.mono hFM, hM.prop.1, hM.prop.2, fun B hB hBp hMB =>
    Set.Subset.antisymm (hM.2 ⟨hB, hBp⟩ hMB) hMB⟩

/-- The partition of `ℕ` into singletons is an infinite partition. -/
private lemma singletons_mem : range (fun n : ℕ => ({n} : Set ℕ)) ∈ omegaInfPartitions := by
  refine ⟨⟨⟨?_, ?_⟩, ?_⟩, Set.infinite_range_of_injective Set.singleton_injective⟩
  · rintro ⟨n, hn⟩
    exact (Set.singleton_nonempty n).ne_empty hn
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ h
    exact Set.disjoint_singleton.2 fun hmn => h (hmn ▸ rfl)
  · ext a
    simp

end RR102

/-- Halbeisen, Related Result 102 (existence). A shattering family of mao families exists: the family of all mao
families shatters every infinite partition of `ω`. -/
theorem exists_isDualShatteringFamily : ∃ H : Set (Set (Set (Set ℕ))), IsDualShatteringFamily H := by
  refine ⟨{A | IsMaximalAlmostOrthogonal A}, fun A hA => hA, fun X hX => ?_⟩
  let e : ℕ → Set ℕ := fun n => (Set.Infinite.natEmbedding X hX.2 n : Set ℕ)
  have he : ∀ n, e n ∈ X := fun n => (Set.Infinite.natEmbedding X hX.2 n).2
  have hinj : Function.Injective e :=
    Subtype.val_injective.comp (Set.Infinite.natEmbedding X hX.2).injective
  obtain ⟨A, hFA, hA⟩ := RR102.exists_mao (F := Set.range (RR102.part X e))
    (by
      rintro _ ⟨k, rfl⟩
      exact ⟨RR102.part_isPartitionOf hX.1 he hinj k, RR102.part_infinite hinj k⟩)
    (by
      rintro _ ⟨j, rfl⟩ _ ⟨k, rfl⟩ hjk
      exact RR102.almostOrthogonal hX.1 he hinj fun h => hjk (congrArg _ h))
    (Set.infinite_range_of_injective (RR102.part_injective hX.1 he hinj))
  exact ⟨A, hA, RR102.part X e 0, hFA ⟨0, rfl⟩, RR102.part X e 1, hFA ⟨1, rfl⟩,
    fun h => zero_ne_one (RR102.part_injective hX.1 he hinj h),
    RR102.compatible hX he hinj 0, RR102.compatible hX he hinj 1⟩

/-- Halbeisen, Related Result 102 (existence). The dual shattering number is attained: some shattering family of
mao families has exactly `dualShatteringNumber` members. -/
theorem exists_isDualShatteringFamily_mk_eq :
    ∃ H : Set (Set (Set (Set ℕ))), IsDualShatteringFamily H ∧ #H = dualShatteringNumber := by
  obtain ⟨H, hH⟩ := exists_isDualShatteringFamily
  exact csInf_mem (s := {κ | ∃ H : Set (Set (Set (Set ℕ))), IsDualShatteringFamily H ∧ #H = κ})
    ⟨#H, H, hH, rfl⟩

/-- Halbeisen, Related Result 102 (existence). The dual shattering number is positive. -/
theorem dualShatteringNumber_pos : 0 < dualShatteringNumber := by
  obtain ⟨H, hH, hc⟩ := exists_isDualShatteringFamily_mk_eq
  obtain ⟨A, hA, -⟩ := hH.2 _ RR102.singletons_mem
  rw [← hc]
  exact pos_iff_ne_zero.2 (Cardinal.mk_ne_zero_iff.2 ⟨⟨A, hA⟩⟩)

end Halbeisen
