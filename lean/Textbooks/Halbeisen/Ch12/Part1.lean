/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# `Halbeisen.Ch12.Part1` (part 1 of 3)

This module consolidates 16 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch12.I12_0`: Halbeisen 12.0: van der Waerden's theorem
* `Halbeisen.Ch12.I12_1`: Halbeisen 12.1: the Hales–Jewett theorem
* `Halbeisen.Ch12.S_hj_one_value`: Halbeisen 12.S.hj_one_value: the Hales–Jewett function at n = 1
* `Halbeisen.Ch12.S_coarser_order_extremes`: Halbeisen 12.S.coarser_order_extremes: the coarsening order on partitions and its extreme members
* `Halbeisen.Ch12.S_sqsubseteq_antisymmetry`: Halbeisen 12.S.sqsubseteq_antisymmetry: coarser-than is antisymmetric only on equal domains
* `Halbeisen.Ch12.S_meet_join_order`: Halbeisen 12.S.meet_join_order: the meet and join of partitions are ordered when the domains are nested
* `Halbeisen.Ch12.S_preceq_meet`: Halbeisen 12.S.preceq_meet: a finite partition lies below its meet with an infinite partition
* `Halbeisen.Ch12.S_subset_complement_unique`: Halbeisen 12.S.subset_complement_unique: a set in `[ω]^ω` has at most one complement in `[ω]^ω`
* `Halbeisen.Ch12.S_partition_no_complements`: Halbeisen 12.S.partition_no_complements: three infinite partitions of ω without complements
* `Halbeisen.Ch12.S_dual_ellentuck_intersection`: Halbeisen 12.S.dual_ellentuck_intersection: finite intersections of dual Ellentuck neighbourhoods
* `Halbeisen.Ch12.S_min_partition_facts`: Halbeisen 12.S.min_partition_facts: the set of minima of a partition
* `Halbeisen.Ch12.S_refinement_coarsening_criterion`: Halbeisen 12.S.refinement_coarsening_criterion: closure under refinement and finite coarsening
* `Halbeisen.Ch12.S_s_star_block`: Halbeisen 12.S.s_star_block: blocks of the members of a dual Ellentuck neighbourhood around `S^*`
* `Halbeisen.Ch12.S_three_infinite_blocks_exercise`: Halbeisen 12.S.three_infinite_blocks_exercise: three infinite partitions of ω with infinite blocks
* `Halbeisen.Ch12.S_ramsey_partition_family_examples`: Halbeisen 12.S.ramsey_partition_family_examples: the family of infinite partitions is a Ramsey partition-family
* `Halbeisen.Ch12.S_min_ramsey_ultrafilter_family`: Halbeisen 12.S.min_ramsey_ultrafilter_family: a Ramsey partition-family from a Ramsey ultrafilter

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I12_0

/-!
## Halbeisen 12.0: van der Waerden's theorem

The item states van der Waerden's theorem: for positive numbers `r` and `n` there is a positive `N` such that
every `r`-colouring of `{0, …, N}` admits a progression of length `n` with positive common difference on which
the colouring is constant. The
colourings are total functions `ℕ → Fin r` and only their values on `{0, …, N}` enter, through the requirement
`A ⊆ Set.Iic N`. The progression is the glossary's `IsArithmeticProgression n A`, which requires a positive common
difference. Reading choice: the book's words "non-constant" could be taken to mean that the terms are not all equal,
which fails for `n = 1`; the statement follows the glossary's reading (positive common difference), which is the
one the book's combinatorial reduction uses. The book derives the item from its Ramsey-type Theorem 12.1, which is
not stated here. Mathlib has the homothetic-copy form of this theorem, `Combinatorics.exists_mono_homothetic_copy`.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.0. For positive `r` and `n` there is a positive `N` such that for every colouring of `ℕ` with
`r` colours there is a non-constant arithmetic progression `A ⊆ {0, …, N}` of length `n` on which the colouring
is constant. -/
theorem exists_monochromatic_arithmeticProgression (r n : ℕ) (hr : 0 < r) (hn : 0 < n) :
    ∃ N : ℕ, 0 < N ∧ ∀ π : ℕ → Fin r, ∃ A : Set ℕ, A ⊆ Set.Iic N ∧ IsArithmeticProgression n A ∧
      ∃ c : Fin r, ∀ a ∈ A, π a = c := by
  -- The book reduces the statement to a Ramsey-type result on the cube `ι → Fin n`, for a finite
  -- index type `ι` depending only on `n` and `r`. Mathlib's Hales–Jewett theorem for lines supplies
  -- such an `ι` together with a monochromatic combinatorial line. Colouring the cube through the
  -- digit sum `v ↦ ∑ i, v i` turns that line into an arithmetic progression of length `n`: its
  -- points `x ↦ ∑ i, l x i` are affine in the value `x` of the free coordinates, with a positive
  -- common difference, and they lie in `[0, 1 + ∑ i, n]`.
  -- The argument needs no positivity of `r`: the colouring target `Fin r` is used only through `hι`.
  have _hr_unused := hr
  obtain ⟨ι, instF, hι⟩ := Combinatorics.Line.exists_mono_in_high_dimension (Fin n) (Fin r)
  refine ⟨1 + ∑ _i : ι, n, by omega, fun π => ?_⟩
  obtain ⟨l, hl⟩ := hι (fun v => π (∑ i, (v i : ℕ)))
  obtain ⟨c, hc⟩ := hl
  -- The number of free coordinates is positive, by properness of the line.
  have hSpos : 0 < ∑ i : ι, (if l.idxFun i = none then 1 else 0) := by
    obtain ⟨j, hj⟩ := l.proper
    calc 0 < 1 := Nat.one_pos
      _ = (if l.idxFun j = none then 1 else 0) := by simp [hj]
      _ ≤ _ := Finset.single_le_sum (f := fun i => if l.idxFun i = none then 1 else 0)
          (fun i _ => Nat.zero_le _) (Finset.mem_univ j)
  -- Coordinatewise formula for the digit sum of the point `l x`.
  have hterm : ∀ (x : Fin n) (i : ι), ((l x i : Fin n) : ℕ) =
      (x : ℕ) * (if l.idxFun i = none then 1 else 0) +
        (if l.idxFun i = none then 0 else ((l ⟨0, hn⟩ i : Fin n) : ℕ)) := by
    intro x i
    cases h : l.idxFun i with
    | none => simp [Combinatorics.Line.coe_apply, h]
    | some a => simp [Combinatorics.Line.coe_apply, h]
  have key : ∀ x : Fin n, ∑ i, ((l x i : Fin n) : ℕ) =
      (x : ℕ) * (∑ i : ι, if l.idxFun i = none then 1 else 0) +
        ∑ i : ι, (if l.idxFun i = none then 0 else ((l ⟨0, hn⟩ i : Fin n) : ℕ)) := by
    intro x
    rw [Finset.sum_congr rfl (fun i _ => hterm x i), Finset.sum_add_distrib, Finset.mul_sum]
  generalize hS : (∑ i : ι, if l.idxFun i = none then 1 else 0) = S at key hSpos
  generalize hb : (∑ i : ι, if l.idxFun i = none then 0 else ((l ⟨0, hn⟩ i : Fin n) : ℕ)) = b at key
  -- Every digit sum is at most `∑ i, n`.
  have hbd : ∀ x : Fin n, ∑ i, ((l x i : Fin n) : ℕ) ≤ 1 + ∑ _i : ι, n := by
    intro x
    calc ∑ i, ((l x i : Fin n) : ℕ) ≤ ∑ _i : ι, n :=
          Finset.sum_le_sum (fun i _ => (l x i).isLt.le)
      _ ≤ 1 + ∑ _i : ι, n := by omega
  refine ⟨Set.range (fun x : Fin n => ∑ i, ((l x i : Fin n) : ℕ)), ?_, ?_, c, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact Set.mem_Iic.mpr (hbd x)
  · refine ⟨b, S, hSpos, ?_⟩
    congr 1
    funext x
    rw [key x]
    ring
  · rintro _ ⟨x, rfl⟩
    exact hc x

end Halbeisen

end I12_0

section I12_1

/-!
## Halbeisen 12.1: the Hales–Jewett theorem

The item states that for positive numbers `n` and `r` there is a positive `l` such that every `r`-colouring of the
functions from `l` to `n` admits a non-empty set `s` of coordinates and an assignment `g` off `s` for which the
functions agreeing with `g` off `s` and constant on `s` form a monochromatic set. The Lean statement uses the
glossary predicate `IsHalesJewettBound`, which carries exactly this clause, and records the positivity of `l`
explicitly. The proof here does not follow the book's argument, which comes later in the chapter. It is a
translation of the Hales–Jewett theorem for combinatorial lines in Mathlib: a line over `Fin n` in a finite index
type gives a set of the required form once the index type is identified with `Fin l`. The remark that the least
such `l` is written `HJ(n, r)`, with its example, is not part of this item and is not formalized here.
-/

namespace Halbeisen

/-- Transfers a monochromatic combinatorial line in an arbitrary finite index type to the Hales–Jewett property
with bound the cardinality of the index type. A line `L` with `L.idxFun i = none` for some `i` gives the wildcard
set; its fixed coordinates give `g`, and the points of `L` are exactly the functions with the required shape. -/
private theorem isHalesJewettBound_card_of_lines {n r : ℕ} (hn : 0 < n) (ι : Type) [Fintype ι]
    (hι : ∀ C : (ι → Fin n) → Fin r, ∃ L : Combinatorics.Line (Fin n) ι, L.IsMono C) :
    IsHalesJewettBound n r (Fintype.card ι) := by
  intro π
  let E : Fin (Fintype.card ι) ≃ ι := (Fintype.equivFin ι).symm
  let C : (ι → Fin n) → Fin r := fun y => π (fun i => y (E i))
  obtain ⟨L, c, hc⟩ := hι C
  have hs : (Finset.univ.filter (fun i : Fin (Fintype.card ι) => L.idxFun (E i) = none)).Nonempty := by
    obtain ⟨j, hj⟩ := L.proper
    exact ⟨E.symm j, by simp [hj]⟩
  obtain ⟨i0, hi0⟩ := hs
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi0
  refine ⟨Finset.univ.filter (fun i : Fin (Fintype.card ι) => L.idxFun (E i) = none), ⟨i0, by simpa using hi0⟩,
    fun i => (L.idxFun (E i)).getD ⟨0, hn⟩, c, fun f hf hconst => ?_⟩
  have hkey : (fun j : ι => f (E.symm j)) = L (f i0) := by
    funext j
    obtain ⟨i, rfl⟩ := E.surjective j
    simp only [Equiv.symm_apply_apply, Combinatorics.Line.coe_apply]
    cases h : L.idxFun (E i) with
    | none =>
      have hi : i ∈ Finset.univ.filter (fun i : Fin (Fintype.card ι) => L.idxFun (E i) = none) := by
        simp [h]
      have hi0' : i0 ∈ Finset.univ.filter (fun i : Fin (Fintype.card ι) => L.idxFun (E i) = none) := by
        simpa using hi0
      rw [Option.getD_none]
      exact hconst i hi i0 hi0'
    | some a =>
      have hi : i ∉ Finset.univ.filter (fun i : Fin (Fintype.card ι) => L.idxFun (E i) = none) := by
        simp [h]
      rw [Option.getD_some]
      rw [hf i hi]
      simp [h]
  have h1 := hc (f i0)
  simp only [C] at h1
  rw [← hkey] at h1
  simpa using h1

/-- Halbeisen 12.1. For positive `n` and `r` there is a positive `l` with the Hales–Jewett property for `n`
and `r`. -/
theorem exists_positive_hales_jewett_bound (n r : ℕ) (hn : 0 < n) (hr : 0 < r) :
    ∃ l : ℕ, 0 < l ∧ IsHalesJewettBound n r l := by
  obtain ⟨ι, hfin, hι⟩ := Combinatorics.Line.exists_mono_in_high_dimension (Fin n) (Fin r)
  have hpos : 0 < Fintype.card ι := by
    obtain ⟨L, _⟩ := hι (fun _ => ⟨0, hr⟩)
    obtain ⟨j, _⟩ := L.proper
    exact Fintype.card_pos_iff.mpr ⟨j⟩
  exact ⟨Fintype.card ι, hpos, isHalesJewettBound_card_of_lines hn ι hι⟩

end Halbeisen

end I12_1

section S_hj_one_value

/-!
## Halbeisen 12.S.hj_one_value: the Hales–Jewett function at n = 1

The item is an example in the coda on the Hales–Jewett theorem: for every positive integer `r`, the Hales–Jewett
function `HJ(1, r)` equals `1`. The Lean statement is `halesJewettFunction 1 r = 1` under the hypothesis `0 < r`,
which restores the book's standing requirement that `r` be positive. The positivity of `r` is needed: for `r = 0`
the glossary's `halesJewettFunction` takes the junk value `0`. No existence hypothesis is assumed: for `n = 1` the
bound `l = 1` is verified directly from the glossary definition, so the Hales–Jewett Theorem 12.1 is not used.

No part of the item is deferred, and no degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.hj_one_value. For every positive integer `r`, the Hales–Jewett function at `n = 1` and `r`
is `1`. -/
theorem halesJewettFunction_one_value :
    ∀ r : ℕ, 0 < r → halesJewettFunction 1 r = 1 := by
  intro r hr
  -- The bound `1`: the domain `funsLToN 1 1` has a single element, so the constant set `{0}` of
  -- coordinates and the value of the colouring at that element give the required monochromatic set.
  have hbound : IsHalesJewettBound 1 r 1 := by
    intro π
    refine ⟨{0}, Finset.singleton_nonempty 0, fun _ => 0, π (fun _ => 0), ?_⟩
    intro f _ _
    have hf : f = fun _ => 0 := funext fun i => Subsingleton.elim _ _
    rw [hf]
  -- `0` is not a bound: with no coordinates available, the coordinate set `s` cannot be non-empty.
  have hex : ∃ l, IsHalesJewettBound 1 r l := ⟨1, hbound⟩
  have hmem := isHalesJewettBound_halesJewettFunction hex
  have hle : halesJewettFunction 1 r ≤ 1 := halesJewettFunction_le hbound
  have hpos : halesJewettFunction 1 r ≠ 0 := by
    intro h0
    rw [h0] at hmem
    obtain ⟨s, hs, _⟩ := hmem (fun _ => ⟨0, hr⟩)
    obtain ⟨x, _⟩ := hs
    exact x.elim0
  omega

end Halbeisen

end S_hj_one_value

section S_coarser_order_extremes

/-!
## Halbeisen 12.S.coarser_order_extremes: the coarsening order on partitions and its extreme members

The item observes that the coarsening relation `IsCoarser` is a partial order on the partitions of a fixed
set `D`, and that such partitions have a unique finest and a unique coarsest member. For the partitions of
`ω` it names the two extreme members: the family of singletons `{n}`, `n ∈ ω`, is the finest, and the family
whose only block is `ω` is the coarsest. Partitions of `D` are `IsPartitionOf D`, so that the covering
condition is kept, as the glossary's dropped-condition record for `IsPartition` requires. The Lean
`IsCoarser` already contains the requirement that both families are partitions with the same domain.
The two named partitions of `ω` are local definitions used only by this item.

The book's statements are all placed in the same form: partial order by reflexivity, transitivity and
antisymmetry, existence and uniqueness of the finest and coarsest partition for each domain, and the two
named members. No hypothesis is added: for the empty set the only partition is the empty family, and the
statements hold there as well. The finest partition of `D` is the family of its singletons. The coarsest
partition of a nonempty `D` is the family whose only block is `D`; for the empty set that family would
contain the empty block, so the auxiliary family used there drops it, leaving the empty family. Antisymmetry
is the one nontrivial step: two mutually coarser partitions have each block of one equal to a block of the
other, because each block is determined by any of its points.
-/

namespace Halbeisen

open Set

universe u

-- LOCAL DEF

/-- Halbeisen 12.S.coarser_order_extremes (the finest partition of `ω`). The family of singletons `{n}`,
`n ∈ ω`. -/
def finestPartitionOmega : Set (Set ℕ) :=
  Set.range fun n : ℕ => ({n} : Set ℕ)

/-- Halbeisen 12.S.coarser_order_extremes (the coarsest partition of `ω`). The family whose only block is
`ω`. -/
def coarsestPartitionOmega : Set (Set ℕ) :=
  {Set.univ}

/-- Auxiliary (Halbeisen 12.S.coarser_order_extremes). The family of singletons of the points of `D`. -/
private def singletonsOf {α : Type u} (D : Set α) : Set (Set α) :=
  (fun x : α => ({x} : Set α)) '' D

/-- Auxiliary (Halbeisen 12.S.coarser_order_extremes). The family whose only block is `D`, with the empty
block removed; for nonempty `D` it is `{D}`, and for the empty set it is the empty family. -/
private def topOf {α : Type u} (D : Set α) : Set (Set α) :=
  ({D} : Set (Set α)) \ {∅}

/-- Auxiliary. A block of `topOf D` is `D`. -/
private theorem mem_topOf_eq {α : Type u} {D c : Set α} (h : c ∈ topOf D) : c = D :=
  Set.mem_singleton_iff.mp ((Set.mem_sdiff _).mp h).1

/-- Auxiliary. The singletons of the points of `D` form a partition of `D`. -/
private theorem singletonsOf_isPartitionOf {α : Type u} (D : Set α) : IsPartitionOf D (singletonsOf D) := by
  unfold IsPartitionOf IsPartition
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rintro ⟨x, -, hx⟩
    exact (Set.singleton_nonempty x).ne_empty hx
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne
    rw [Set.disjoint_singleton]
    intro h
    exact hne (by rw [h])
  · ext x
    simp [singletonsOf]

/-- Auxiliary. Every partition of `D` is coarser than the family of singletons of `D`. -/
private theorem singletonsOf_coarser {α : Type u} {D : Set α} {P : Set (Set α)} (hP : IsPartitionOf D P) :
    IsCoarser P (singletonsOf D) := by
  obtain ⟨hP1, hPcov⟩ := hP
  have hS := singletonsOf_isPartitionOf D
  obtain ⟨hS1, hScov⟩ := hS
  unfold IsCoarser
  refine ⟨hP1, hS1, ?_, ?_⟩
  · show ⋃₀ P = ⋃₀ singletonsOf D
    rw [hPcov, hScov]
  · intro p hp
    have hpD : p ⊆ D := by
      rw [← hPcov]
      exact Set.subset_sUnion_of_mem hp
    refine ⟨(fun x : α => ({x} : Set α)) '' p, Set.image_mono hpD, ?_⟩
    ext x
    simp

/-- Auxiliary. If each of two partitions is coarser than the other, every block of the first is a block of
the second: this is the first half of antisymmetry. -/
private theorem coarser_sub_of_mutual {α : Type u} {P Q : Set (Set α)} (hP : IsPartition P)
    (h1 : IsCoarser P Q) (h2 : IsCoarser Q P) : P ⊆ Q := by
  obtain ⟨-, -, -, hcov1⟩ := h1
  obtain ⟨-, -, -, hcov2⟩ := h2
  intro p hp
  obtain ⟨R, hRQ, hpR⟩ := hcov1 p hp
  have hne : p.Nonempty := by
    rw [← Set.ne_empty_iff_nonempty]
    rintro rfl
    exact hP.1 hp
  obtain ⟨x, hxp⟩ := hne
  have hxR : x ∈ ⋃₀ R := by
    rw [← hpR]
    exact hxp
  obtain ⟨r, hrR, hxr⟩ := hxR
  have hrQ : r ∈ Q := hRQ hrR
  obtain ⟨S, hSP, hrS⟩ := hcov2 r hrQ
  have hxS : x ∈ ⋃₀ S := by
    rw [← hrS]
    exact hxr
  obtain ⟨s, hsS, hxs⟩ := hxS
  have hsP : s ∈ P := hSP hsS
  have hsp : s = p := by
    by_contra hne'
    exact Set.disjoint_left.mp (hP.2 s hsP p hp hne') hxs hxp
  have hrp : r = p := by
    apply Set.Subset.antisymm
    · rw [hpR]
      exact Set.subset_sUnion_of_mem hrR
    · have hsr : s ⊆ r := by
        rw [hrS]
        exact Set.subset_sUnion_of_mem hsS
      rw [hsp] at hsr
      exact hsr
  rw [← hrp]
  exact hrQ

/-- Halbeisen 12.S.coarser_order_extremes. Coarsening is reflexive on the partitions of a set `D`. -/
theorem coarser_refl_on_partitions {α : Type u} (D : Set α) :
    ∀ P : Set (Set α), IsPartitionOf D P → IsCoarser P P := by
  intro P hP
  obtain ⟨hP1, -⟩ := hP
  unfold IsCoarser
  exact ⟨hP1, hP1, rfl, fun p hp => ⟨{p}, Set.singleton_subset_iff.mpr hp, (Set.sUnion_singleton p).symm⟩⟩

/-- Halbeisen 12.S.coarser_order_extremes. Coarsening is transitive on the partitions of a set `D`. -/
theorem coarser_trans_on_partitions {α : Type u} (D : Set α) :
    ∀ P Q R : Set (Set α), IsPartitionOf D P → IsPartitionOf D Q → IsPartitionOf D R →
      IsCoarser P Q → IsCoarser Q R → IsCoarser P R := by
  intro P Q R hP _hQ hR hPQ hQR
  obtain ⟨hP1, hPcov⟩ := hP
  obtain ⟨hR1, hRcov⟩ := hR
  obtain ⟨-, -, -, hPQc⟩ := hPQ
  obtain ⟨-, -, -, hQRc⟩ := hQR
  unfold IsCoarser
  refine ⟨hP1, hR1, ?_, ?_⟩
  · show ⋃₀ P = ⋃₀ R
    rw [hPcov, hRcov]
  · intro p hp
    obtain ⟨M, hMQ, hpM⟩ := hPQc p hp
    refine ⟨{r | r ∈ R ∧ ∃ q ∈ M, r ⊆ q}, fun r hr => hr.1, ?_⟩
    rw [hpM]
    apply Set.Subset.antisymm
    · intro x hx
      obtain ⟨q, hqM, hxq⟩ := hx
      obtain ⟨S, hSR, hq⟩ := hQRc q (hMQ hqM)
      have hsub : ∀ s ∈ S, s ⊆ q := fun s hs => by
        rw [hq]
        exact Set.subset_sUnion_of_mem hs
      have hxS : x ∈ ⋃₀ S := by
        rw [← hq]
        exact hxq
      obtain ⟨s, hs, hxs⟩ := hxS
      exact Set.mem_sUnion.mpr ⟨s, ⟨hSR hs, q, hqM, hsub s hs⟩, hxs⟩
    · intro x hx
      obtain ⟨r, ⟨-, q, hqM, hrq⟩, hxr⟩ := hx
      exact Set.mem_sUnion.mpr ⟨q, hqM, hrq hxr⟩

/-- Halbeisen 12.S.coarser_order_extremes. Coarsening is antisymmetric on the partitions of a set `D`: two
partitions of `D` that are coarser than each other are equal. -/
theorem coarser_antisymm_on_partitions {α : Type u} (D : Set α) :
    ∀ P Q : Set (Set α), IsPartitionOf D P → IsPartitionOf D Q →
      IsCoarser P Q → IsCoarser Q P → P = Q := by
  intro P Q hP hQ h1 h2
  exact Set.Subset.antisymm (coarser_sub_of_mutual hP.1 h1 h2) (coarser_sub_of_mutual hQ.1 h2 h1)

/-- Halbeisen 12.S.coarser_order_extremes. For every set `D` there is exactly one partition of `D` that is
finer than every partition of `D`. -/
theorem exists_unique_finest_partition_of {α : Type u} (D : Set α) :
    ∃! F : Set (Set α), IsPartitionOf D F ∧ ∀ P : Set (Set α), IsPartitionOf D P → IsCoarser P F := by
  refine ⟨singletonsOf D, ⟨singletonsOf_isPartitionOf D, fun P hP => singletonsOf_coarser hP⟩, ?_⟩
  rintro G ⟨hG, hGall⟩
  exact coarser_antisymm_on_partitions D G (singletonsOf D) hG (singletonsOf_isPartitionOf D)
    (singletonsOf_coarser hG) (hGall _ (singletonsOf_isPartitionOf D))

/-- Auxiliary. The family `topOf D` is a partition of `D`. -/
private theorem topOf_isPartitionOf {α : Type u} (D : Set α) : IsPartitionOf D (topOf D) := by
  unfold IsPartitionOf IsPartition
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro h
    exact ((Set.mem_sdiff _).mp h).2 (Set.mem_singleton _)
  · intro p hp q hq hpq
    exact absurd ((mem_topOf_eq hp).trans (mem_topOf_eq hq).symm) hpq
  · ext x
    constructor
    · rintro ⟨t, ht, hxt⟩
      rw [mem_topOf_eq ht] at hxt
      exact hxt
    · intro hx
      refine Set.mem_sUnion.mpr ⟨D, (Set.mem_sdiff _).mpr ⟨Set.mem_singleton D, fun h => ?_⟩, hx⟩
      rw [Set.mem_singleton_iff.mp h] at hx
      simp at hx

/-- Auxiliary. The family `topOf D` is coarser than every partition of `D`, since its only block is `D`, a union of blocks of any partition. -/
private theorem topOf_coarser {α : Type u} {D : Set α} {P : Set (Set α)} (hP : IsPartitionOf D P) :
    IsCoarser (topOf D) P := by
  obtain ⟨hP1, hPcov⟩ := hP
  have hC := topOf_isPartitionOf D
  obtain ⟨hC1, hCcov⟩ := hC
  unfold IsCoarser
  refine ⟨hC1, hP1, ?_, ?_⟩
  · show ⋃₀ topOf D = ⋃₀ P
    rw [hCcov, hPcov]
  · intro c hc
    refine ⟨P, Set.Subset.rfl, ?_⟩
    rw [mem_topOf_eq hc, hPcov]

/-- Halbeisen 12.S.coarser_order_extremes. For every set `D` there is exactly one partition of `D` that is
coarser than every partition of `D`. -/
theorem exists_unique_coarsest_partition_of {α : Type u} (D : Set α) :
    ∃! C : Set (Set α), IsPartitionOf D C ∧ ∀ P : Set (Set α), IsPartitionOf D P → IsCoarser C P := by
  refine ⟨topOf D, ⟨topOf_isPartitionOf D, fun P hP => topOf_coarser hP⟩, ?_⟩
  rintro C ⟨hC, hCall⟩
  exact coarser_antisymm_on_partitions D C (topOf D) hC (topOf_isPartitionOf D)
    (hCall _ (topOf_isPartitionOf D)) (topOf_coarser hC)

/-- Halbeisen 12.S.coarser_order_extremes. The family of singletons of `ω` is a partition of `ω` that is
finer than every partition of `ω`. By `exists_unique_finest_partition_of` it is the only such partition. -/
theorem finestPartitionOmega_isFinest :
    IsPartitionOf Set.univ finestPartitionOmega ∧
      ∀ P : Set (Set ℕ), IsPartitionOf Set.univ P → IsCoarser P finestPartitionOmega := by
  have h : finestPartitionOmega = singletonsOf (Set.univ : Set ℕ) := by
    unfold finestPartitionOmega singletonsOf
    rw [Set.image_univ]
  rw [h]
  exact ⟨singletonsOf_isPartitionOf _, fun P hP => singletonsOf_coarser hP⟩

/-- Halbeisen 12.S.coarser_order_extremes. The family whose only block is `ω` is a partition of `ω` that is
coarser than every partition of `ω`. By `exists_unique_coarsest_partition_of` it is the only such partition. -/
theorem coarsestPartitionOmega_isCoarsest :
    IsPartitionOf Set.univ coarsestPartitionOmega ∧
      ∀ P : Set (Set ℕ), IsPartitionOf Set.univ P → IsCoarser coarsestPartitionOmega P := by
  have hn : (∅ : Set ℕ) ∉ ({Set.univ} : Set (Set ℕ)) := fun h => Set.empty_ne_univ (Set.mem_singleton_iff.mp h)
  have h : coarsestPartitionOmega = topOf (Set.univ : Set ℕ) := by
    unfold coarsestPartitionOmega topOf
    exact (Set.sdiff_singleton_eq_self hn).symm
  rw [h]
  exact ⟨topOf_isPartitionOf _, fun P hP => topOf_coarser hP⟩

end Halbeisen

end S_coarser_order_extremes

section S_sqsubseteq_antisymmetry

/-!
## Halbeisen 12.S.sqsubseteq_antisymmetry: coarser-than is antisymmetric only on equal domains

The item observes that the relation `P ⊑ Q` on partitions fails to be antisymmetric in general, and that it
becomes antisymmetric once the two partitions have the same domain. Two statements record this. The first says
that, for partitions with equal domains, `P ⊑ Q` and `Q ⊑ P` force `P = Q`. The second says that some pair of
nonempty partitions of `ℕ` satisfies `P ⊑ Q` and `Q ⊑ P` while `P ≠ Q` and their domains differ.
The existential is stated for partitions of `ℕ`, the book's setting for partitions of `ω`. The relation is the
glossary's `IsCoarserThan`, applied to partitions as the book requires; the glossary's `IsPartition` (no empty
block, distinct blocks disjoint) is the book's notion. The second statement requires both partitions to have
nonempty domain: the book's remark concerns nonempty partitions, and the empty partition (or a pair in which one
side is empty) gives a counterexample for a trivial reason, so that case is excluded (a degenerate-case
hypothesis, as the book plainly ignores it).
-/

namespace Halbeisen

open Set

universe u

/-- If `P ⊑ Q` and the two partitions have the same domain, every block of `P` is a union of blocks of `Q`. -/
private theorem blockUnion_of_isCoarserThan {α : Type u} {P Q : Set (Set α)}
    (hdom : partitionDom P = partitionDom Q) (h : IsCoarserThan P Q) :
    ∀ p ∈ P, ∃ R ⊆ Q, p = ⋃₀ R := by
  intro p hp
  obtain ⟨R, hRQ, hpR⟩ := h p hp
  refine ⟨R, hRQ, ?_⟩
  have hpD : p ⊆ partitionDom Q := by
    intro x hx
    rw [← hdom]
    exact Set.mem_sUnion_of_mem hx hp
  rw [Set.inter_eq_left.mpr hpD, hdom, sUnion_inter_image_eq (D := partitionDom Q) (Set.Subset.refl _) hRQ]
    at hpR
  exact hpR

/-- Under the hypotheses of the theorem, every block of `P` is a block of `Q`. -/
private theorem subset_of_mutual_isCoarserThan {α : Type u} {P Q : Set (Set α)}
    (hP : IsPartition P) (hdom : partitionDom P = partitionDom Q)
    (hPQ : IsCoarserThan P Q) (hQP : IsCoarserThan Q P) : P ⊆ Q := by
  intro p hp
  have hpne : p.Nonempty := by
    rw [← Set.ne_empty_iff_nonempty]
    rintro rfl
    exact hP.1 hp
  obtain ⟨x, hxp⟩ := hpne
  obtain ⟨R, hRQ, hpR⟩ := blockUnion_of_isCoarserThan hdom hPQ p hp
  have hxR : x ∈ ⋃₀ R := by
    rw [← hpR]
    exact hxp
  obtain ⟨q, hqR, hxq⟩ := Set.mem_sUnion.mp hxR
  have hqQ : q ∈ Q := hRQ hqR
  obtain ⟨R', hR'P, hqR'⟩ := blockUnion_of_isCoarserThan hdom.symm hQP q hqQ
  have hxR' : x ∈ ⋃₀ R' := by
    rw [← hqR']
    exact hxq
  obtain ⟨p', hp'R', hxp'⟩ := Set.mem_sUnion.mp hxR'
  have hp'P : p' ∈ P := hR'P hp'R'
  have hpp' : p' = p := by
    by_contra hne
    exact Set.disjoint_left.mp (hP.2 p hp p' hp'P (Ne.symm hne)) hxp hxp'
  have hp'sub : p' ⊆ q := by
    rw [hqR']
    exact Set.subset_sUnion_of_mem hp'R'
  have hqsub : q ⊆ p := by
    rw [hpR]
    exact Set.subset_sUnion_of_mem hqR
  have hpq : p = q := by
    apply Set.Subset.antisymm
    · rw [← hpp']
      exact hp'sub
    · exact hqsub
  rw [hpq]
  exact hqQ

/-- Halbeisen 12.S.sqsubseteq_antisymmetry. Two partitions with the same domain that are each coarser than the
other are equal. -/
theorem sqsubseteq_antisymmetry_of_same_domain {α : Type u} {P Q : Set (Set α)}
    (hP : IsPartition P) (hQ : IsPartition Q) (hdom : partitionDom P = partitionDom Q)
    (hPQ : IsCoarserThan P Q) (hQP : IsCoarserThan Q P) : P = Q :=
  Set.Subset.antisymm (subset_of_mutual_isCoarserThan hP hdom hPQ hQP)
    (subset_of_mutual_isCoarserThan hQ hdom.symm hQP hPQ)

/-- Halbeisen 12.S.sqsubseteq_antisymmetry. Mutual coarser-than does not force equality in general: there are
two nonempty partitions of `ℕ`, each coarser than the other, which are different and have different domains. -/
theorem exists_sqsubseteq_antisymmetry_failure :
    ∃ P Q : Set (Set ℕ), IsPartition P ∧ IsPartition Q ∧ (partitionDom P).Nonempty ∧
      (partitionDom Q).Nonempty ∧ IsCoarserThan P Q ∧ IsCoarserThan Q P ∧
      P ≠ Q ∧ partitionDom P ≠ partitionDom Q := by
  have hdP : partitionDom ({{0}} : Set (Set ℕ)) = {0} := by
    simp [partitionDom]
  have hdQ : partitionDom ({{0}, {1}} : Set (Set ℕ)) = {0, 1} := by
    simp only [partitionDom, Set.sUnion_insert, Set.sUnion_singleton]
    exact Set.singleton_union.trans (Set.pair_comm 1 0 ▸ rfl)
  have hP : IsPartition ({{0}} : Set (Set ℕ)) := by
    refine ⟨?_, ?_⟩
    · intro h
      rw [Set.mem_singleton_iff] at h
      exact (Set.singleton_nonempty (0 : ℕ)).ne_empty h.symm
    · intro p hp q hq hne
      rw [Set.mem_singleton_iff] at hp hq
      exact absurd (hp.trans hq.symm) hne
  have hQ : IsPartition ({{0}, {1}} : Set (Set ℕ)) := by
    refine ⟨?_, ?_⟩
    · intro h
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at h
      rcases h with h | h
      · exact (Set.singleton_nonempty (0 : ℕ)).ne_empty h.symm
      · exact (Set.singleton_nonempty (1 : ℕ)).ne_empty h.symm
    · intro p hp q hq hne
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp hq
      rcases hp with rfl | rfl <;> rcases hq with rfl | rfl
      · exact absurd rfl hne
      · exact Set.disjoint_singleton.mpr (by norm_num)
      · exact (Set.disjoint_singleton.mpr (by norm_num)).symm
      · exact absurd rfl hne
  have hPQ : IsCoarserThan ({{0}} : Set (Set ℕ)) {{0}, {1}} := by
    intro p hp
    rw [Set.mem_singleton_iff] at hp
    subst hp
    refine ⟨{{0}}, Set.singleton_subset_iff.mpr (Set.mem_insert _ _), ?_⟩
    rw [hdP, hdQ]
    ext x
    simp
  have hQP : IsCoarserThan ({{0}, {1}} : Set (Set ℕ)) {{0}} := by
    intro p hp
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
    rcases hp with rfl | rfl
    · refine ⟨{{0}}, Set.Subset.refl _, ?_⟩
      rw [hdP, hdQ]
      ext x
      simp
    · refine ⟨∅, Set.empty_subset _, ?_⟩
      rw [hdP, hdQ]
      ext x
      simp
  refine ⟨{{0}}, {{0}, {1}}, hP, hQ, ?_, ?_, hPQ, hQP, ?_, ?_⟩
  · rw [hdP]
    exact Set.singleton_nonempty 0
  · rw [hdQ]
    exact Set.insert_nonempty 0 {1}
  · intro h
    have h1 : ({1} : Set ℕ) ∈ ({{0}} : Set (Set ℕ)) := by
      rw [h]
      exact Set.mem_insert_of_mem _ (Set.mem_singleton _)
    rw [Set.mem_singleton_iff, Set.singleton_eq_singleton_iff] at h1
    norm_num at h1
  · intro h
    rw [hdP, hdQ] at h
    have h1 : (1 : ℕ) ∈ ({0, 1} : Set ℕ) := Set.mem_insert_of_mem _ (Set.mem_singleton _)
    rw [← h] at h1
    norm_num at h1

end Halbeisen

end S_sqsubseteq_antisymmetry

section S_meet_join_order

/-!
## Halbeisen 12.S.meet_join_order: the meet and join of partitions are ordered when the domains are nested

The item records a consequence of the definitions of the meet `P ⊓ Q` and the join `P ⊔ Q` of two partitions:
when the domain of `P` is contained in the domain of `Q`, the meet lies coarser than `Q`, which lies coarser than
the join. Both objects are the glossary's named objects, so the statement quantifies over every `R` with
`IsPartitionMeet P Q R` and every `S` with `IsPartitionJoin P Q S`; existence and uniqueness of these objects are
not asserted, as in the book. The partition hypotheses on `P` and `Q` are the book's standing context for this
paragraph ("for partitions `P` and `Q`") and are restored explicitly, since `IsCoarserThan` does not require them.
The statement is for arbitrary sets `α`, following the glossary's partitions of a general set.

The item has no proof in the book (`omitted_as_obvious`). No part is deferred. The proof here reads both
order facts off the definitions: the meet predicate already requires `R` to be coarser than `Q`, and the join
predicate already requires `Q` to be coarser than `S`, so the domain and partition hypotheses are not used.
-/

namespace Halbeisen

universe u

/-- Halbeisen 12.S.meet_join_order. If `P` and `Q` are partitions with `Dom(P) ⊆ Dom(Q)`, then the meet `R` of
`P` and `Q` is coarser than `Q`, and `Q` is coarser than the join `S` of `P` and `Q`. -/
theorem meet_join_order_of_dom_subset {α : Type u} (P Q R S : Set (Set α))
    (hP : IsPartition P) (hQ : IsPartition Q)
    (hdom : partitionDom P ⊆ partitionDom Q)
    (hR : IsPartitionMeet P Q R) (hS : IsPartitionJoin P Q S) :
    IsCoarserThan R Q ∧ IsCoarserThan Q S := by
  -- The partition and domain hypotheses are not needed: both conjuncts are part of the meet and join
  -- predicates. They are named in discarded hypotheses so that the unused-variable linter accepts them.
  have _hPused := hP
  have _hQused := hQ
  have _hdomused := hdom
  exact ⟨hR.2.2.2.1, hS.2.2.2.1⟩

end Halbeisen

end S_meet_join_order

section S_preceq_meet

/-!
## Halbeisen 12.S.preceq_meet: a finite partition lies below its meet with an infinite partition

For a standing pair `S ⊑ X`, with `S` a finite partition of some natural number and `X` an infinite partition
of `ω`, the statement compares `S` with any meet `R` of `S` and `X`, as given by `IsPartitionMeet S X R`:
`S ≼ R` and `R ⊑ X`. The glossary's meet predicate does not assert that the meet exists, so the statement
quantifies over the meets rather than asserting one; the existence of the meet is presupposed by the book's
notation and is not claimed here. The meet has domain `ω`, so the relation `≼` used is the one between a
finite partition and an infinite partition of `ω`; the book's use of it presupposes that the meet is an
infinite partition of `ω`, which is therefore part of the conclusion. The standing conditions of the pair are
restored through `IsDualEllentuckPair`.

The proof compares the meet `R` with the finest common coarsening of `S` and `X`, which is the set of
classes of the equivalence relation generated by "lies in a common block of `S` or of `X`". The meet is
coarser than that candidate, so each of its blocks is a union of meet blocks; from this the blocks of `S`
are traces of meet blocks, and the infinitely many blocks of `X` that miss the domain of `S` each contain a
meet block.
-/

namespace Halbeisen

open Set

/-- The relation joining two points that lie in a common block of `X` or in a common block of `S`. -/
private def clusterRel (S X : Set (Set ℕ)) (a b : ℕ) : Prop :=
  (∃ x ∈ X, a ∈ x ∧ b ∈ x) ∨ (∃ s ∈ S, a ∈ s ∧ b ∈ s)

/-- The classes of the equivalence relation generated by `clusterRel`. -/
private def clusterClasses (S X : Set (Set ℕ)) : Set (Set ℕ) :=
  Setoid.classes (Relation.EqvGen.setoid (clusterRel S X))

private lemma mem_clusterClasses_iff {S X : Set (Set ℕ)} {c : Set ℕ} :
    c ∈ clusterClasses S X ↔ ∃ y, c = {x | Relation.EqvGen (clusterRel S X) x y} :=
  Iff.rfl

private lemma clusterClasses_isPartitionOf (S X : Set (Set ℕ)) :
    IsPartitionOf univ (clusterClasses S X) :=
  (isPartitionOf_univ_iff_setoid _).mpr (Setoid.isPartition_classes _)

private lemma clusterClasses_dom (S X : Set (Set ℕ)) :
    partitionDom (clusterClasses S X) = univ :=
  (clusterClasses_isPartitionOf S X).2

/-- Two blocks of a partition that share a point are equal. -/
private lemma eq_of_mem_partition {P : Set (Set ℕ)} (hP : IsPartition P) {p q : Set ℕ} (hp : p ∈ P)
    (hq : q ∈ P) {a : ℕ} (hap : a ∈ p) (haq : a ∈ q) : p = q := by
  by_contra hne
  exact Set.disjoint_left.mp (hP.2 p hp q hq hne) hap haq

private lemma clusterRel_symm {S X : Set (Set ℕ)} {a b : ℕ} (h : clusterRel S X a b) :
    clusterRel S X b a := by
  rcases h with ⟨x, hx, ha, hb⟩ | ⟨s, hs, ha, hb⟩
  · exact Or.inl ⟨x, hx, hb, ha⟩
  · exact Or.inr ⟨s, hs, hb, ha⟩

/-- A predicate that is preserved by one step of `clusterRel` in both directions is preserved along
the whole equivalence closure. -/
private lemma eqvGen_invariant {S X : Set (Set ℕ)} (P : ℕ → Prop)
    (hP : ∀ a b, clusterRel S X a b → (P a ↔ P b)) {a b : ℕ}
    (h : Relation.EqvGen (clusterRel S X) a b) : P a ↔ P b := by
  induction h with
  | rel x y h => exact hP x y h
  | refl => exact Iff.rfl
  | symm x y _ ih => exact ih.symm
  | trans x y z _ _ ih1 ih2 => exact ih1.trans ih2

private lemma clique_of_X {S X : Set (Set ℕ)} {b : Set ℕ} (hb : b ∈ X) :
    ∀ a ∈ b, ∀ a' ∈ b, Relation.EqvGen (clusterRel S X) a a' :=
  fun _ ha _ ha' => Relation.EqvGen.rel _ _ (Or.inl ⟨b, hb, ha, ha'⟩)

private lemma clique_of_S {S X : Set (Set ℕ)} {b : Set ℕ} (hb : b ∈ S) :
    ∀ a ∈ b, ∀ a' ∈ b, Relation.EqvGen (clusterRel S X) a a' :=
  fun _ ha _ ha' => Relation.EqvGen.rel _ _ (Or.inr ⟨b, hb, ha, ha'⟩)

/-- A block whose points are all equivalent lies inside every class that meets it. -/
private lemma block_sub_class {S X : Set (Set ℕ)} {b : Set ℕ}
    (hcl : ∀ a ∈ b, ∀ a' ∈ b, Relation.EqvGen (clusterRel S X) a a') {p y : ℕ} (hp : p ∈ b)
    (hpy : Relation.EqvGen (clusterRel S X) p y) :
    b ⊆ {x | Relation.EqvGen (clusterRel S X) x y} :=
  fun z hz => Relation.EqvGen.trans _ _ _ (hcl z hz p hp) hpy

/-- The classes are a coarsening of every family of blocks whose blocks are cliques of `clusterRel`. -/
private lemma clusterClasses_coarser {S X Q : Set (Set ℕ)}
    (hQ : ∀ b ∈ Q, ∀ a ∈ b, ∀ a' ∈ b, Relation.EqvGen (clusterRel S X) a a') :
    IsCoarserThan (clusterClasses S X) Q := by
  unfold IsCoarserThan
  intro c hc
  obtain ⟨y, rfl⟩ := (mem_clusterClasses_iff).mp hc
  refine ⟨{b | b ∈ Q ∧ b ⊆ {x | Relation.EqvGen (clusterRel S X) x y}}, fun b hb => hb.1, ?_⟩
  rw [clusterClasses_dom]
  ext p
  constructor
  · rintro ⟨hpc, hpQ⟩
    obtain ⟨b, hbQ, hpb⟩ := Set.mem_sUnion.mp hpQ
    exact Set.mem_sUnion.mpr
      ⟨b ∩ univ, ⟨b, ⟨hbQ, block_sub_class (hQ b hbQ) hpb hpc⟩, rfl⟩, hpb, Set.mem_univ p⟩
  · intro hp
    obtain ⟨T, ⟨b, ⟨hbQ, hbsub⟩, rfl⟩, hpT⟩ := Set.mem_sUnion.mp hp
    obtain ⟨hpb, -⟩ := hpT
    exact ⟨hbsub hpb, Set.mem_sUnion.mpr ⟨b, hbQ, hpb⟩⟩

/-- A block of `X` that meets a block of `S` misses no point of the domain of `S` outside that block. -/
private lemma inter_dom_subset {S X : Set (Set ℕ)} (hXpart : IsPartition X)
    (hXdom : partitionDom X = univ) (hcoar : IsCoarserThan S X) :
    ∀ x ∈ X, ∀ t ∈ S, ∀ w ∈ x, w ∈ t → ∀ z ∈ x, z ∈ partitionDom S → z ∈ t := by
  intro x hx t ht w hwx hwt z hzx hzS
  obtain ⟨Rs, hRs, heq⟩ := hcoar t ht
  have hwmem : w ∈ t ∩ partitionDom X := ⟨hwt, by rw [hXdom]; exact Set.mem_univ w⟩
  rw [heq] at hwmem
  obtain ⟨T, ⟨q, hqRs, rfl⟩, hwT⟩ := Set.mem_sUnion.mp hwmem
  obtain ⟨hwq, -⟩ := hwT
  have hqx : q = x := eq_of_mem_partition hXpart (hRs hqRs) hx hwq hwx
  have hz' : z ∈ t ∩ partitionDom X := by
    rw [heq]
    exact Set.mem_sUnion.mpr ⟨x ∩ partitionDom S, ⟨x, hqx ▸ hqRs, rfl⟩, hzx, hzS⟩
  exact hz'.1

/-- Inside the domain of `S`, the equivalence closure does not leave a block of `S`. -/
private lemma closure_S {S X : Set (Set ℕ)} (hSpart : IsPartition S) (hXpart : IsPartition X)
    (hL : ∀ x ∈ X, ∀ t ∈ S, ∀ w ∈ x, w ∈ t → ∀ z ∈ x, z ∈ partitionDom S → z ∈ t)
    {t : Set ℕ} (ht : t ∈ S) {p z : ℕ} (hp : p ∈ t)
    (h : Relation.EqvGen (clusterRel S X) p z) (hz : z ∈ partitionDom S) : z ∈ t := by
  have hinv : ∀ a b, clusterRel S X a b →
      ((a ∈ t ∨ ∃ x ∈ X, a ∈ x ∧ ∃ w ∈ x, w ∈ t) ↔
        (b ∈ t ∨ ∃ x ∈ X, b ∈ x ∧ ∃ w ∈ x, w ∈ t)) := by
    have fwd : ∀ a b, clusterRel S X a b → (a ∈ t ∨ ∃ x ∈ X, a ∈ x ∧ ∃ w ∈ x, w ∈ t) →
        (b ∈ t ∨ ∃ x ∈ X, b ∈ x ∧ ∃ w ∈ x, w ∈ t) := by
      rintro a b (⟨x, hx, ha, hb⟩ | ⟨u, hu, ha, hb⟩) hPa
      · rcases hPa with hat | ⟨x', hx', hax', w, hwx', hwt⟩
        · exact Or.inr ⟨x, hx, hb, a, ha, hat⟩
        · have hxx : x' = x := eq_of_mem_partition hXpart hx' hx hax' ha
          exact Or.inr ⟨x, hx, hb, w, hxx ▸ hwx', hwt⟩
      · rcases hPa with hat | ⟨x', hx', hax', w, hwx', hwt⟩
        · have hut : u = t := eq_of_mem_partition hSpart hu ht ha hat
          exact Or.inl (hut ▸ hb)
        · have hadom : a ∈ partitionDom S := Set.mem_sUnion_of_mem ha hu
          have hat : a ∈ t := hL x' hx' t ht w hwx' hwt a hax' hadom
          have hut : u = t := eq_of_mem_partition hSpart hu ht ha hat
          exact Or.inl (hut ▸ hb)
    intro a b hab
    exact ⟨fwd a b hab, fwd b a (clusterRel_symm hab)⟩
  have key := eqvGen_invariant (fun z => z ∈ t ∨ ∃ x ∈ X, z ∈ x ∧ ∃ w ∈ x, w ∈ t) hinv h
  rcases key.mp (Or.inl hp) with hzt | ⟨x, hx, hzx, w, hwx, hwt⟩
  · exact hzt
  · exact hL x hx t ht w hwx hwt z hzx hz

/-- A block of `X` that misses the domain of `S` is closed under the equivalence closure. -/
private lemma closure_X {S X : Set (Set ℕ)} (hXpart : IsPartition X) {x : Set ℕ} (hx : x ∈ X)
    (hnodom : ∀ z ∈ x, z ∉ partitionDom S) {p z : ℕ} (hp : p ∈ x)
    (h : Relation.EqvGen (clusterRel S X) p z) : z ∈ x := by
  have hinv : ∀ a b, clusterRel S X a b → (a ∈ x ↔ b ∈ x) := by
    have fwd : ∀ a b, clusterRel S X a b → a ∈ x → b ∈ x := by
      rintro a b (⟨u, hu, ha, hb⟩ | ⟨u, hu, ha, hb⟩) hax
      · have hux : u = x := eq_of_mem_partition hXpart hu hx ha hax
        exact hux ▸ hb
      · exact (hnodom a hax (Set.mem_sUnion_of_mem ha hu)).elim
    intro a b hab
    exact ⟨fwd a b hab, fwd b a (clusterRel_symm hab)⟩
  exact (eqvGen_invariant (fun z => z ∈ x) hinv h).mp hp

/-- Halbeisen 12.S.preceq_meet. For a standing pair `S ⊑ X`, every meet `R` of `S` and `X` is an infinite
partition of `ω` with `S ≼ R` and `R ⊑ X`. -/
theorem precEqPartition_meet_coarserThan {S X : Set (Set ℕ)} (hSX : IsDualEllentuckPair S X)
    {R : Set (Set ℕ)} (hR : IsPartitionMeet S X R) :
    R ∈ omegaInfPartitions ∧ PrecEqPartition S R ∧ IsCoarserThan R X := by
  obtain ⟨hSmem, hXmem, hSXcoar⟩ := hSX
  obtain ⟨hSpart, n, hn⟩ := hSmem
  obtain ⟨⟨hXpart, hXU⟩, hXinf⟩ := hXmem
  have hXdom : partitionDom X = univ := hXU
  have hdomS_fin : (partitionDom S).Finite := by
    rw [hn]
    exact Set.finite_Iio n
  obtain ⟨hRpart, hRdom, hRS, hRX, huniv⟩ := hR
  have hL := inter_dom_subset hXpart hXdom hSXcoar
  -- The finest common coarsening of `S` and `X`, and its relations to `S`, `X` and `R`.
  have hcS : IsCoarserThan (clusterClasses S X) S :=
    clusterClasses_coarser (fun b hb => clique_of_S hb)
  have hcX : IsCoarserThan (clusterClasses S X) X :=
    clusterClasses_coarser (fun b hb => clique_of_X hb)
  have hdomEq : partitionDom (clusterClasses S X) = partitionDom S ∪ partitionDom X := by
    rw [clusterClasses_dom, hXdom, Set.union_univ]
  have hR0R : IsCoarserThan (clusterClasses S X) R :=
    huniv (clusterClasses S X) (clusterClasses_isPartitionOf S X).1 hdomEq hcS hcX
  have hdomR : partitionDom R = univ := by
    rw [hRdom, hXdom, Set.union_univ]
  -- Every point lies in a block `r` of `R` that is inside the class of the point.
  have hRblock : ∀ p : ℕ, ∃ r ∈ R, p ∈ r ∧ r ⊆ {x | Relation.EqvGen (clusterRel S X) x p} := by
    intro p
    have hpR : p ∈ partitionDom R := by
      rw [hdomR]
      exact Set.mem_univ p
    obtain ⟨r, hrR, hpr⟩ := Set.mem_sUnion.mp hpR
    refine ⟨r, hrR, hpr, ?_⟩
    have hpC : p ∈ {x | Relation.EqvGen (clusterRel S X) x p} := Relation.EqvGen.refl _
    obtain ⟨Rc, hRcR, heq⟩ :=
      hR0R {x | Relation.EqvGen (clusterRel S X) x p} (mem_clusterClasses_iff.mpr ⟨p, rfl⟩)
    have hpd : p ∈ {x | Relation.EqvGen (clusterRel S X) x p} ∩ partitionDom R := ⟨hpC, hpR⟩
    rw [heq] at hpd
    obtain ⟨T, ⟨q, hqRc, rfl⟩, hpT⟩ := Set.mem_sUnion.mp hpd
    obtain ⟨hpq, -⟩ := hpT
    have hqr : q = r := eq_of_mem_partition hRpart (hRcR hqRc) hrR hpq hpr
    intro z hz
    have hzC : z ∈ {x | Relation.EqvGen (clusterRel S X) x p} ∩ partitionDom R := by
      rw [heq]
      exact Set.mem_sUnion.mpr
        ⟨r ∩ partitionDom (clusterClasses S X), ⟨r, hqr ▸ hqRc, rfl⟩, hz,
          by rw [clusterClasses_dom]; exact Set.mem_univ z⟩
    exact hzC.1
  -- The blocks of `S` are traces of blocks of `R`.
  have hprec : PrecEqPartition S R := by
    intro s hs
    have hsne : s.Nonempty := Set.ne_empty_iff_nonempty.mp (fun h => hSpart.1 (h ▸ hs))
    obtain ⟨p, hps⟩ := hsne
    obtain ⟨r, hrR, hpr, hrC⟩ := hRblock p
    obtain ⟨Rt, hRtS, heqS⟩ := hRS r hrR
    have hpdS : p ∈ partitionDom S := Set.mem_sUnion_of_mem hps hs
    have hpI : p ∈ r ∩ partitionDom S := ⟨hpr, hpdS⟩
    rw [heqS] at hpI
    obtain ⟨T, ⟨q, hqRt, rfl⟩, hpT⟩ := Set.mem_sUnion.mp hpI
    obtain ⟨hpq, -⟩ := hpT
    have hqs : q = s := eq_of_mem_partition hSpart (hRtS hqRt) hs hpq hps
    refine ⟨r, hrR, ?_⟩
    ext z
    constructor
    · rintro ⟨hzr, hzS⟩
      have hzC : Relation.EqvGen (clusterRel S X) p z := Relation.EqvGen.symm _ _ (hrC hzr)
      exact closure_S hSpart hXpart hL hs hps hzC hzS
    · intro hzs
      have hzU : z ∈ partitionDom R := by
        rw [hdomR]
        exact Set.mem_univ z
      rw [heqS]
      exact Set.mem_sUnion.mpr ⟨s ∩ partitionDom R, ⟨s, hqs ▸ hqRt, rfl⟩, hzs, hzU⟩
  -- The blocks of `X` missing the domain of `S` are infinitely many.
  have hbad : {x | x ∈ X ∧ ∃ z ∈ x, z ∈ partitionDom S}.Finite := by
    have hsub : {x | x ∈ X ∧ ∃ z ∈ x, z ∈ partitionDom S} ⊆
        ⋃ z ∈ partitionDom S, {x | x ∈ X ∧ z ∈ x} := by
      rintro x ⟨hxX, z, hzx, hzS⟩
      exact Set.mem_iUnion₂.mpr ⟨z, hzS, hxX, hzx⟩
    refine Set.Finite.subset (Set.Finite.biUnion hdomS_fin fun z _ => ?_) hsub
    exact Set.Subsingleton.finite
      (fun x hx y hy => eq_of_mem_partition hXpart hx.1 hy.1 hx.2 hy.2)
  have hYinf : {x | x ∈ X ∧ ∀ z ∈ x, z ∉ partitionDom S}.Infinite := by
    intro hfin
    apply hXinf
    refine Set.Finite.subset (hfin.union hbad) ?_
    intro x hxX
    by_cases h : ∀ z ∈ x, z ∉ partitionDom S
    · exact Or.inl ⟨hxX, h⟩
    · refine Or.inr ⟨hxX, ?_⟩
      by_contra hc
      exact h (fun z hz hzS => hc ⟨z, hz, hzS⟩)
  -- Each such block contains a block of `R`, and distinct blocks contain distinct blocks of `R`.
  have hRinf : R.Infinite := by
    intro hRfin
    have hcov : ∀ x ∈ {x | x ∈ X ∧ ∀ z ∈ x, z ∉ partitionDom S},
        ∃ r ∈ R, r ⊆ x ∧ r.Nonempty := by
      rintro x ⟨hxX, hxnd⟩
      have hxne : x.Nonempty := Set.ne_empty_iff_nonempty.mp (fun h => hXpart.1 (h ▸ hxX))
      obtain ⟨p, hpx⟩ := hxne
      obtain ⟨r, hrR, hpr, hrC⟩ := hRblock p
      exact ⟨r, hrR,
        fun z hz => closure_X hXpart hxX hxnd hpx (Relation.EqvGen.symm _ _ (hrC hz)),
        ⟨p, hpr⟩⟩
    choose! f hfR hfsub hfne using hcov
    obtain ⟨x, hx, y, hy, hxy, hfxy⟩ :=
      Set.Infinite.exists_ne_map_eq_of_mapsTo (f := f) (t := R) hYinf (fun x hx => hfR x hx) hRfin
    obtain ⟨z, hz⟩ := hfne x hx
    have hzx : z ∈ x := hfsub x hx hz
    have hzy : z ∈ y := hfsub y hy (hfxy ▸ hz)
    exact hxy (eq_of_mem_partition hXpart hx.1 hy.1 hzx hzy)
  refine ⟨?_, hprec, hRX⟩
  show IsPartitionOf univ R ∧ R.Infinite
  exact ⟨⟨hRpart, hdomR⟩, hRinf⟩

end Halbeisen

end S_preceq_meet

section S_subset_complement_unique

/-!
## Halbeisen 12.S.subset_complement_unique: a set in `[ω]^ω` has at most one complement in `[ω]^ω`

The item observes that partitions of `ω` have no proper complements, in contrast with subsets of `ω`, by
means of an example: if `x, y, z` are countably infinite subsets of `ω` with `x ∪ y = x ∪ z = ω` and
`x ∩ y = x ∩ z = ∅`, then `y = z`. The statement is formalised for arbitrary `x, y, z : Set ℕ` in the
glossary's `infSubsets Set.univ`, which is the book's `[ω]^ω`. The infiniteness hypotheses are the book's
and are kept, although the conclusion does not use them.

The book's sentence is a general claim, not an exhibited object, so it is stated as a universally quantified
theorem and not as a specific witness. The book leaves the proof to the reader. The argument here is that `y` and `z` are both the
complement of `x` in `ω`, so they coincide; it is checked pointwise, and the infiniteness hypotheses are not used.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.subset_complement_unique. If `x, y, z` are countably infinite subsets of `ω` with
`x ∪ y = x ∪ z = ω` and `x ∩ y = x ∩ z = ∅`, then `y = z`. -/
theorem subset_complement_unique (x y z : Set ℕ)
    (hx : x ∈ infSubsets (Set.univ : Set ℕ))
    (hy : y ∈ infSubsets (Set.univ : Set ℕ))
    (hz : z ∈ infSubsets (Set.univ : Set ℕ))
    (hxy_union : x ∪ y = Set.univ) (hxz_union : x ∪ z = Set.univ)
    (hxy_inter : x ∩ y = ∅) (hxz_inter : x ∩ z = ∅) :
    y = z := by
  -- The three infiniteness hypotheses are not needed: each point of `ω` lies in `x` or in
  -- `y`, and in `x` or in `z`, and never in `x` together with `y` or `z`.
  have _ := hx
  have _ := hy
  have _ := hz
  ext n
  have hny : n ∈ x ∪ y := by rw [hxy_union]; trivial
  have hnz : n ∈ x ∪ z := by rw [hxz_union]; trivial
  by_cases hnx : n ∈ x
  · have hyn : n ∉ y := fun hy' => by
      have hi : n ∈ x ∩ y := ⟨hnx, hy'⟩
      rw [hxy_inter] at hi
      exact hi
    have hzn : n ∉ z := fun hz' => by
      have hi : n ∈ x ∩ z := ⟨hnx, hz'⟩
      rw [hxz_inter] at hi
      exact hi
    exact ⟨fun h => absurd h hyn, fun h => absurd h hzn⟩
  · have hyn : n ∈ y := hny.resolve_left hnx
    have hzn : n ∈ z := hnz.resolve_left hnx
    exact ⟨fun _ => hzn, fun _ => hyn⟩

end Halbeisen

end S_subset_complement_unique

section S_partition_no_complements

/-!
## Halbeisen 12.S.partition_no_complements: three infinite partitions of ω without complements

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

private lemma coarser_singletons_S_partition_no_complements {P : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P) :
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

private lemma join_singletons_S_partition_no_complements {X Y : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X)
    (hY : IsPartitionOf Set.univ Y)
    (hXY : ∀ n, ∃ x ∈ X, ∃ y ∈ Y, n ∈ x ∧ n ∈ y ∧ ∀ m, m ∈ x → m ∈ y → m = n) :
    IsPartitionJoin X Y singletonPartition := by
  have hXd : partitionDom X = Set.univ := hX.2
  have hYd : partitionDom Y = Set.univ := hY.2
  refine ⟨singletonPartition_isPartition, ?_, coarser_singletons_S_partition_no_complements hX, coarser_singletons_S_partition_no_complements hY, ?_⟩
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
  join_singletons_S_partition_no_complements partitionNoComplementsX_mem_omegaInfPartitions.1
    partitionNoComplementsY_mem_omegaInfPartitions.1 xy_exists

/-- Halbeisen 12.S.partition_no_complements. The join of the first and third named partitions is the
partition into singletons. -/
theorem partitionNoComplementsXZ_isPartitionJoin :
    IsPartitionJoin partitionNoComplementsX partitionNoComplementsZ singletonPartition :=
  join_singletons_S_partition_no_complements partitionNoComplementsX_mem_omegaInfPartitions.1
    partitionNoComplementsZ_mem_omegaInfPartitions.1 xz_exists

/-- Halbeisen 12.S.partition_no_complements. The join of the second and third named partitions is the
partition into singletons. -/
theorem partitionNoComplementsYZ_isPartitionJoin :
    IsPartitionJoin partitionNoComplementsY partitionNoComplementsZ singletonPartition :=
  join_singletons_S_partition_no_complements partitionNoComplementsY_mem_omegaInfPartitions.1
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
  join_singletons_S_partition_no_complements (fibrePartition_mem hf).1 (fibrePartition_mem hg).1 fun n =>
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

end S_partition_no_complements

section S_dual_ellentuck_intersection

/-!
## Halbeisen 12.S.dual_ellentuck_intersection: finite intersections of dual Ellentuck neighbourhoods

The book states without proof that intersecting finitely many dual Ellentuck neighbourhoods gives either the
empty set or again such a neighbourhood. The statement takes finitely many standing pairs `(S i, X i)`, indexed by
`Fin n`, and asserts that the intersection of the neighbourhoods `(S i, X i)^ω`, taken inside the space `(ω)^ω`,
is empty or equal to the neighbourhood `(S', X')^ω` of some standing pair `(S', X')`. The existence of the pair
`(S', X')` is an existential claim, since the book names no such pair. Each neighbourhood is required to come from
a standing pair through `IsDualEllentuckPair`, which restores the standing assumptions dropped by the glossary's
`dualEllentuckNbhd`.

The intersection is taken in `DualEllentuckSpace`, the space `(ω)^ω`, so that for an empty family it is the whole
space, which is itself the neighbourhood of the empty partition and the partition into singletons.

The proof takes the widest finite partition `S'` among the `S i` together with the partition `X'` of `ω` into the
classes of the equivalence relation generated by all the `X i`. A point of the intersection is a partition that
coarsens every `X i` and agrees with each `S i` on its domain. Such a point agrees with `S'` on the largest domain,
so the intersection is nonempty only when `S'` is compatible with all the `S i` and `X'` is infinite, and then it
is exactly `(S', X')^ω`.
-/

namespace Halbeisen

open Set

/-- Two points lie in a common block of the family `P`. -/
private def dSame (P : Set (Set ℕ)) (a b : ℕ) : Prop :=
  ∃ p ∈ P, a ∈ p ∧ b ∈ p

/-- Two points lie in exactly the same blocks of the family `Y`. -/
private abbrev dRel (Y : Set (Set ℕ)) (a b : ℕ) : Prop :=
  ∀ y ∈ Y, (a ∈ y ↔ b ∈ y)

/-- Two points lie in a common block of some family `X i`. -/
private def dBlk {ι : Type} (X : ι → Set (Set ℕ)) (a b : ℕ) : Prop :=
  ∃ i, ∃ x ∈ X i, a ∈ x ∧ b ∈ x

/-- The classes of the equivalence relation generated by the blocks of the families `X i`. -/
private def dJoin {ι : Type} (X : ι → Set (Set ℕ)) : Set (Set ℕ) :=
  (⟨Relation.EqvGen (dBlk X), Relation.EqvGen.equivalence (r := dBlk X)⟩ : Setoid ℕ).classes

private lemma eq_of_mem_part {P : Set (Set ℕ)} (hP : IsPartition P) {p q : Set ℕ}
    (hp : p ∈ P) (hq : q ∈ P) {a : ℕ} (hap : a ∈ p) (haq : a ∈ q) : p = q := by
  by_contra h
  exact (Set.disjoint_left.mp (hP.2 p hp q hq h)) hap haq

private lemma omega_parts {Y : Set (Set ℕ)} (h : Y ∈ omegaInfPartitions) :
    IsPartition Y ∧ ⋃₀ Y = Set.univ ∧ Y.Infinite :=
  ⟨h.1.1, h.1.2, h.2⟩

private lemma pair_parts {S X : Set (Set ℕ)} (h : IsDualEllentuckPair S X) :
    (IsPartition S ∧ ∃ m, partitionDom S = Set.Iio m) ∧
      (IsPartition X ∧ ⋃₀ X = Set.univ ∧ X.Infinite) ∧ IsCoarserThan S X :=
  ⟨h.1, omega_parts h.2.1, h.2.2⟩

private lemma isPair_of {S X : Set (Set ℕ)} {k : ℕ} (hS : IsPartition S)
    (hk : partitionDom S = Set.Iio k) (hX : IsPartitionOf Set.univ X) (hXi : X.Infinite)
    (hc : IsCoarserThan S X) : IsDualEllentuckPair S X :=
  ⟨⟨hS, k, hk⟩, ⟨hX, hXi⟩, hc⟩

/-- Pointwise form of `IsCoarserThan` for two partitions: no block of `Q` meets the domain of `P` in points that
some block of `P` separates. -/
private lemma coarser_iff_S_dual_ellentuck_intersection {P Q : Set (Set ℕ)} (_hP : IsPartition P) (hQ : IsPartition Q) :
    IsCoarserThan P Q ↔ ∀ p ∈ P, ∀ q ∈ Q, ∀ a ∈ q, ∀ b ∈ q,
      a ∈ partitionDom P → b ∈ partitionDom P → a ∈ p → b ∈ p := by
  constructor
  · intro h p hp q hq a haq b hbq _ hbD hap
    obtain ⟨R, hRQ, hR⟩ := h p hp
    have ha' : a ∈ p ∩ partitionDom Q := ⟨hap, Set.mem_sUnion.mpr ⟨q, hq, haq⟩⟩
    rw [hR] at ha'
    obtain ⟨t, ⟨q', hq'R, rfl⟩, hat⟩ := Set.mem_sUnion.mp ha'
    have hq'eq : q' = q := eq_of_mem_part hQ (hRQ hq'R) hq hat.1 haq
    rw [hq'eq] at hq'R
    have hb' : b ∈ p ∩ partitionDom Q := by
      rw [hR]
      exact Set.mem_sUnion.mpr ⟨q ∩ partitionDom P, ⟨q, hq'R, rfl⟩, ⟨hbq, hbD⟩⟩
    exact hb'.1
  · intro h p hp
    refine ⟨{q | q ∈ Q ∧ ∃ a, a ∈ q ∧ a ∈ partitionDom P ∧ a ∈ p}, fun q hq => hq.1, ?_⟩
    ext y
    constructor
    · rintro ⟨hyp, hyQ⟩
      obtain ⟨q, hq, hyq⟩ := Set.mem_sUnion.mp hyQ
      have hyD : y ∈ partitionDom P := Set.mem_sUnion.mpr ⟨p, hp, hyp⟩
      exact Set.mem_sUnion.mpr ⟨q ∩ partitionDom P, ⟨q, ⟨hq, y, hyq, hyD, hyp⟩, rfl⟩, hyq, hyD⟩
    · intro hy
      obtain ⟨t, ⟨q, hqR, rfl⟩, hyt⟩ := Set.mem_sUnion.mp hy
      obtain ⟨hqQ, a, haq, haD, hap⟩ := hqR
      have hyp : y ∈ p := h p hp q hqQ a haq y hyt.1 haD hyt.2 hap
      exact ⟨hyp, Set.mem_sUnion.mpr ⟨q, hqQ, hyt.1⟩⟩

/-- The pointwise criterion for `S ≼ Y` on the domain `Iio k` of a finite partition `S`. -/
private lemma prec_iff_S_dual_ellentuck_intersection {S Y : Set (Set ℕ)} {k : ℕ} (hS : IsPartition S)
    (hk : partitionDom S = Set.Iio k) (hY : IsPartition Y) (hYc : ⋃₀ Y = Set.univ) :
    PrecEqPartition S Y ↔ ∀ a b, a < k → b < k → (dSame S a b ↔ dSame Y a b) := by
  have hdom : ∀ a, a ∈ partitionDom S ↔ a < k := fun a => by rw [hk, Set.mem_Iio]
  have hsub : ∀ s ∈ S, ∀ a ∈ s, a < k := fun s hs a has =>
    (hdom a).mp (Set.mem_sUnion.mpr ⟨s, hs, has⟩)
  have hcov : ∀ a, a < k → ∃ s ∈ S, a ∈ s := fun a ha => by
    obtain ⟨s, hs, has⟩ := Set.mem_sUnion.mp ((hdom a).mpr ha)
    exact ⟨s, hs, has⟩
  constructor
  · intro h a b ha hb
    constructor
    · rintro ⟨s, hs, has, hbs⟩
      obtain ⟨y, hy, hyeq⟩ := h s hs
      have hay : a ∈ y := by
        rw [← hyeq] at has
        exact has.1
      have hby : b ∈ y := by
        rw [← hyeq] at hbs
        exact hbs.1
      exact ⟨y, hy, hay, hby⟩
    · rintro ⟨y, hy, hay, hby⟩
      obtain ⟨s, hs, has⟩ := hcov a ha
      obtain ⟨y', hy', hyeq⟩ := h s hs
      have hay' : a ∈ y' ∩ partitionDom S := by
        rw [hyeq]
        exact has
      have hyy : y' = y := eq_of_mem_part hY hy' hy hay'.1 hay
      subst hyy
      have hbs : b ∈ s := by
        rw [← hyeq]
        exact ⟨hby, (hdom b).mpr hb⟩
      exact ⟨s, hs, has, hbs⟩
  · intro h s hs
    obtain ⟨a, has⟩ : s.Nonempty := Set.ne_empty_iff_nonempty.mp (fun he => hS.1 (he ▸ hs))
    have ha : a < k := hsub s hs a has
    have hacov : a ∈ ⋃₀ Y := by
      rw [hYc]
      exact Set.mem_univ a
    obtain ⟨y, hy, hay⟩ := Set.mem_sUnion.mp hacov
    refine ⟨y, hy, ?_⟩
    ext b
    constructor
    · rintro ⟨hby, hbD⟩
      obtain ⟨s', hs', has', hbs'⟩ :=
        (h a b ha ((hdom b).mp hbD)).mpr ⟨y, hy, hay, hby⟩
      have hss : s' = s := eq_of_mem_part hS hs' hs has' has
      rw [← hss]
      exact hbs'
    · intro hbs
      have hbk : b < k := hsub s hs b hbs
      obtain ⟨y', hy', hay', hby'⟩ := (h a b ha hbk).mp ⟨s, hs, has, hbs⟩
      have hyy : y' = y := eq_of_mem_part hY hy' hy hay' hay
      rw [hyy] at hby'
      exact ⟨hby', (hdom b).mpr hbk⟩

/-- For a partition `Y` of `ω`, the relation `IsCoarserThan Y X` is the pointwise statement that each block of
`X` lies in a block of `Y`. -/
private lemma coarser_univ_iff {X Y : Set (Set ℕ)} (hY : IsPartition Y) (hYc : ⋃₀ Y = Set.univ)
    (hX : IsPartition X) : IsCoarserThan Y X ↔ ∀ x ∈ X, ∀ a ∈ x, ∀ b ∈ x, dRel Y a b := by
  have hdom : ∀ c, c ∈ partitionDom Y := fun c => by
    show c ∈ ⋃₀ Y
    rw [hYc]
    exact Set.mem_univ c
  rw [coarser_iff_S_dual_ellentuck_intersection hY hX]
  constructor
  · intro h x hx a ha b hb y hy
    exact ⟨fun hay => h y hy x hx a ha b hb (hdom a) (hdom b) hay,
      fun hby => h y hy x hx b hb a ha (hdom b) (hdom a) hby⟩
  · intro h p hp x hx a ha b hb _ _ hap
    exact (h x hx a ha b hb p hp).mp hap

/-- The neighbourhood `(S, X)^ω` described pointwise, for a finite partition `S` with domain `Iio k`. -/
private lemma mem_nbhd_iff {S X Y : Set (Set ℕ)} {k : ℕ} (hS : IsPartition S)
    (hk : partitionDom S = Set.Iio k) (hX : IsPartition X) (hY : Y ∈ omegaInfPartitions) :
    Y ∈ dualEllentuckNbhd S X ↔
      ((∀ a b, a < k → b < k → (dSame S a b ↔ dSame Y a b)) ∧
        ∀ x ∈ X, ∀ a ∈ x, ∀ b ∈ x, dRel Y a b) := by
  obtain ⟨hYp, hYc, -⟩ := omega_parts hY
  show (Y ∈ omegaInfPartitions ∧ PrecEqPartition S Y ∧ IsCoarserThan Y X) ↔ _
  constructor
  · rintro ⟨-, hp, hc⟩
    exact ⟨(prec_iff_S_dual_ellentuck_intersection hS hk hYp hYc).mp hp, (coarser_univ_iff hYp hYc hX).mp hc⟩
  · rintro ⟨hp, hc⟩
    exact ⟨hY, (prec_iff_S_dual_ellentuck_intersection hS hk hYp hYc).mpr hp, (coarser_univ_iff hYp hYc hX).mpr hc⟩

private lemma trace_of_mem {S X Y : Set (Set ℕ)} {k : ℕ} (hS : IsPartition S)
    (hk : partitionDom S = Set.Iio k) (hmem : Y ∈ dualEllentuckNbhd S X) :
    ∀ a b, a < k → b < k → (dSame S a b ↔ dSame Y a b) := by
  obtain ⟨hYi, hP, -⟩ : Y ∈ omegaInfPartitions ∧ PrecEqPartition S Y ∧ IsCoarserThan Y X := hmem
  obtain ⟨hYp, hYc, -⟩ := omega_parts hYi
  exact (prec_iff_S_dual_ellentuck_intersection hS hk hYp hYc).mp hP

private lemma sameBlk_of_eqvGen {ι : Type} (X : ι → Set (Set ℕ)) (Y : Set (Set ℕ)) :
    (∀ i, ∀ x ∈ X i, ∀ a ∈ x, ∀ b ∈ x, dRel Y a b) ↔
      ∀ a b, Relation.EqvGen (dBlk X) a b → dRel Y a b := by
  constructor
  · intro h a b hab
    induction hab with
    | rel x y hxy =>
      obtain ⟨i, x', hx', hax, hby⟩ := hxy
      exact h i x' hx' x hax y hby
    | refl x => exact fun _ _ => Iff.rfl
    | symm x y _ ih => exact fun z hz => (ih z hz).symm
    | trans x y z _ _ ih1 ih2 => exact fun w hw => (ih1 w hw).trans (ih2 w hw)
  · intro h i x hx a ha b hb
    exact h a b (Relation.EqvGen.rel _ _ ⟨i, x, hx, ha, hb⟩)

private lemma dJoin_iff {ι : Type} (X : ι → Set (Set ℕ)) (Y : Set (Set ℕ)) :
    (∀ j ∈ dJoin X, ∀ a ∈ j, ∀ b ∈ j, dRel Y a b) ↔
      ∀ a b, Relation.EqvGen (dBlk X) a b → dRel Y a b := by
  constructor
  · intro h a b hab
    have hc : {x | Relation.EqvGen (dBlk X) x a} ∈ dJoin X := Setoid.mem_classes _ a
    exact h _ hc a ((Relation.EqvGen.equivalence (r := dBlk X)).refl a) b
      ((Relation.EqvGen.equivalence (r := dBlk X)).symm hab)
  · intro h j hj a ha b hb
    obtain ⟨c, rfl⟩ := hj
    have ha' : Relation.EqvGen (dBlk X) a c := ha
    have hb' : Relation.EqvGen (dBlk X) b c := hb
    exact h a b ((Relation.EqvGen.equivalence (r := dBlk X)).trans ha'
      ((Relation.EqvGen.equivalence (r := dBlk X)).symm hb'))

private lemma dJoin_partOf {ι : Type} (X : ι → Set (Set ℕ)) : IsPartitionOf Set.univ (dJoin X) :=
  (isPartitionOf_univ_iff_setoid _).mpr (Setoid.isPartition_classes _)

private lemma dJoin_cov {ι : Type} (X : ι → Set (Set ℕ)) : ∀ a, ∃ j ∈ dJoin X, a ∈ j :=
  fun a => ⟨{x | Relation.EqvGen (dBlk X) x a}, Setoid.mem_classes _ a,
    (Relation.EqvGen.equivalence (r := dBlk X)).refl a⟩

private lemma sub_of_eq {Y J : Set (Set ℕ) } {y y' : Set ℕ}
    (hJc : ∀ j ∈ J, ∀ a ∈ j, ∀ b ∈ j, dRel Y a b) (hcov : ∀ a, ∃ j ∈ J, a ∈ j)
    (hy : y ∈ Y) (heq : {j | j ∈ J ∧ j ⊆ y} = {j | j ∈ J ∧ j ⊆ y'}) : y ⊆ y' := by
  intro a ha
  obtain ⟨j, hjJ, haj⟩ := hcov a
  have hjy : j ⊆ y := fun b hb => ((hJc j hjJ a haj b hb) y hy).mp ha
  have hmem : j ∈ {j | j ∈ J ∧ j ⊆ y} := ⟨hjJ, hjy⟩
  rw [heq] at hmem
  exact hmem.2 haj

/-- A partition `Y` of `ω` that coarsens the join `J` of finitely many partitions is finite whenever `J` is. -/
private lemma finite_of_classes {Y J : Set (Set ℕ)} (hJ : J.Finite)
    (hcov : ∀ a, ∃ j ∈ J, a ∈ j) (hJc : ∀ j ∈ J, ∀ a ∈ j, ∀ b ∈ j, dRel Y a b) : Y.Finite := by
  have hfin : ((fun y => {j | j ∈ J ∧ j ⊆ y}) '' Y).Finite := by
    refine (hJ.powerset).subset ?_
    rintro _ ⟨y, _, rfl⟩
    show {j | j ∈ J ∧ j ⊆ y} ⊆ J
    exact fun j hj => hj.1
  refine Set.Finite.of_finite_image hfin ?_
  intro y hy y' hy' heq
  exact Set.Subset.antisymm (sub_of_eq hJc hcov hy heq) (sub_of_eq hJc hcov hy' heq.symm)

/-- A finite family of standing pairs has a common finite partition `S'` on a domain `Iio K` that dominates every
`S i` and agrees with every point of the intersection of the neighbourhoods. -/
private lemma exists_common {n : ℕ} {S X : Fin n → Set (Set ℕ)}
    (hSX : ∀ i, IsDualEllentuckPair (S i) (X i)) :
    ∃ (S' : Set (Set ℕ)) (K : ℕ), IsPartition S' ∧ partitionDom S' = Set.Iio K ∧
      (∀ i, ∃ m, partitionDom (S i) = Set.Iio m ∧ m ≤ K) ∧
      ∀ Y : Set (Set ℕ), (∀ i, Y ∈ dualEllentuckNbhd (S i) (X i)) →
        ∀ a b, a < K → b < K → (dSame S' a b ↔ dSame Y a b) := by
  rcases isEmpty_or_nonempty (Fin n) with hn | hn
  · refine ⟨∅, 0, by simp [IsPartition], by ext x; simp [partitionDom], fun i => (hn.false i).elim,
      fun Y _ a b ha _ => absurd ha (Nat.not_lt_zero a)⟩
  · choose k hk using fun i => (pair_parts (hSX i)).1.2
    obtain ⟨j, hj⟩ := Finite.exists_max k
    refine ⟨S j, k j, (pair_parts (hSX j)).1.1, hk j, fun i => ⟨k i, hk i, hj i⟩, ?_⟩
    intro Y hY a b ha hb
    exact trace_of_mem (pair_parts (hSX j)).1.1 (hk j) (hY j) a b ha hb

/-- Halbeisen 12.S.dual_ellentuck_intersection. For standing pairs `(S i, X i)` with `i < n`, the intersection in
`(ω)^ω` of the dual Ellentuck neighbourhoods `(S i, X i)^ω` is empty, or it is the dual Ellentuck neighbourhood
`(S', X')^ω` of some standing pair `(S', X')`. -/
theorem iInter_dualEllentuckSet_empty_or_nbhd {n : ℕ} {S X : Fin n → Set (Set ℕ)}
    (hSX : ∀ i, IsDualEllentuckPair (S i) (X i)) :
    (⋂ i, dualEllentuckSet (S i) (X i)) = ∅ ∨
      ∃ S' X' : Set (Set ℕ), IsDualEllentuckPair S' X' ∧
        ⋂ i, dualEllentuckSet (S i) (X i) = dualEllentuckSet S' X' := by
  by_cases hempty : (⋂ i, dualEllentuckSet (S i) (X i)) = ∅
  · exact Or.inl hempty
  refine Or.inr ?_
  obtain ⟨Y0, hY0⟩ := Set.ne_empty_iff_nonempty.mp hempty
  have hN : ∀ i, Y0.1 ∈ dualEllentuckNbhd (S i) (X i) := fun i => Set.mem_iInter.mp hY0 i
  have hSp : ∀ i, IsPartition (S i) := fun i => (pair_parts (hSX i)).1.1
  have hXp : ∀ i, IsPartition (X i) := fun i => (pair_parts (hSX i)).2.1.1
  obtain ⟨S', K, hS', hK', hKle, hcompat⟩ := exists_common hSX
  choose k hk hkK using hKle
  obtain ⟨hYp, hYc, hYinf⟩ := omega_parts Y0.2
  have hJpart : IsPartitionOf Set.univ (dJoin X) := dJoin_partOf X
  have hCo : ∀ i, ∀ x ∈ X i, ∀ a ∈ x, ∀ b ∈ x, dRel Y0.1 a b := fun i =>
    ((mem_nbhd_iff (hSp i) (hk i) (hXp i) Y0.2).mp (hN i)).2
  have hJc0 : ∀ j ∈ dJoin X, ∀ a ∈ j, ∀ b ∈ j, dRel Y0.1 a b :=
    (dJoin_iff X Y0.1).mpr ((sameBlk_of_eqvGen X Y0.1).mp hCo)
  have hJinf : (dJoin X).Infinite := fun hf => hYinf (finite_of_classes hf (dJoin_cov X) hJc0)
  have hE : IsCoarserThan S' (dJoin X) := by
    rw [coarser_iff_S_dual_ellentuck_intersection hS' hJpart.1]
    intro p hp j hj a haj b hbj ha_dom hb_dom hap
    have haK : a < K := by
      rw [hK'] at ha_dom
      exact ha_dom
    have hbK : b < K := by
      rw [hK'] at hb_dom
      exact hb_dom
    have hsame : dRel Y0.1 a b := hJc0 j hj a haj b hbj
    have haz : a ∈ ⋃₀ Y0.1 := by
      rw [hYc]
      exact Set.mem_univ a
    obtain ⟨z, hz, haz'⟩ := Set.mem_sUnion.mp haz
    have hbz : b ∈ z := (hsame z hz).mp haz'
    obtain ⟨p', hp', hap', hbp'⟩ :=
      (hcompat Y0.1 hN a b haK hbK).mpr ⟨z, hz, haz', hbz⟩
    have hpp : p' = p := eq_of_mem_part hS' hp' hp hap' hap
    rw [← hpp]
    exact hbp'
  refine ⟨S', dJoin X, isPair_of hS' hK' hJpart hJinf hE, ?_⟩
  ext Y
  rw [Set.mem_iInter]
  simp only [dualEllentuckSet, Set.mem_ofPred_eq]
  constructor
  · intro h
    have hC : ∀ i, ∀ x ∈ X i, ∀ a ∈ x, ∀ b ∈ x, dRel Y.1 a b := fun i =>
      ((mem_nbhd_iff (hSp i) (hk i) (hXp i) Y.2).mp (h i)).2
    have hJY : ∀ j ∈ dJoin X, ∀ a ∈ j, ∀ b ∈ j, dRel Y.1 a b :=
      (dJoin_iff X Y.1).mpr ((sameBlk_of_eqvGen X Y.1).mp hC)
    have htr : ∀ a b, a < K → b < K → (dSame S' a b ↔ dSame Y.1 a b) :=
      hcompat Y.1 h
    exact (mem_nbhd_iff hS' hK' hJpart.1 Y.2).mpr ⟨htr, hJY⟩
  · intro h
    obtain ⟨htr, hJY⟩ := (mem_nbhd_iff hS' hK' hJpart.1 Y.2).mp h
    have hCY : ∀ a b, Relation.EqvGen (dBlk X) a b → dRel Y.1 a b :=
      (dJoin_iff X Y.1).mp hJY
    intro i
    refine (mem_nbhd_iff (hSp i) (hk i) (hXp i) Y.2).mpr ⟨?_, ?_⟩
    · intro a b ha hb
      have haK : a < K := lt_of_lt_of_le ha (hkK i)
      have hbK : b < K := lt_of_lt_of_le hb (hkK i)
      exact ((trace_of_mem (hSp i) (hk i) (hN i) a b ha hb).trans
        (hcompat Y0.1 hN a b haK hbK).symm).trans (htr a b haK hbK)
    · intro x hx a ha b hb
      exact hCY a b (Relation.EqvGen.rel _ _ ⟨i, x, hx, ha, hb⟩)

end Halbeisen

end S_dual_ellentuck_intersection

section S_min_partition_facts

/-!
## Halbeisen 12.S.min_partition_facts: the set of minima of a partition

The item records three facts about the minimum map `Min(P) = {min p : p ∈ P}` on partitions. For an infinite
partition of `ω` the minima form an infinite subset of `ω`; for a finite partition of `ω` (one whose domain is
some `n ∈ ω`) the minima form a finite set; and if `X` is coarser than `Y`, both infinite partitions of `ω`,
then every minimum of `X` is a minimum of `Y`. In the Lean statements `Min` is `partitionMin`, the book's
`(ω)^ω` and `((ω))` are `omegaInfPartitions` and `omegaFinPartitions`, `[ω]^ω` is `infSubsets` over `Set.univ`,
`fin(ω)` is `finSets` over `Set.univ`, and `⊑` is `IsCoarserThan`. The side conditions `X, Y ∈ (ω)^ω` and
`S ∈ ((ω))` of the book are carried by the membership hypotheses, which also supply the partition properties
that the glossary's `partitionMin` and `IsCoarserThan` do not assume. Nothing is generalised and no degenerate
case is added. Each of the three facts is proved directly from the definitions: blocks of a partition are
non-empty and distinct blocks are disjoint, so a block is determined by its least element; a finite partition
of `ω` has finitely many blocks, all inside `{0, …, n-1}`; and a block of a coarser partition is a union of
blocks of the finer one, so its least element is the least element of one of them.
-/

namespace Halbeisen

/-- Halbeisen 12.S.min_partition_facts. For an infinite partition `X` of `ω`, the set `Min(X)` is an infinite
subset of `ω`, so it lies in `[ω]^ω`. -/
theorem partitionMin_mem_infSubsets {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) :
    partitionMin X ∈ infSubsets (Set.univ : Set ℕ) := by
  have hX' : IsPartitionOf Set.univ X := hX.1
  have hXinf : X.Infinite := hX.2
  have hX0 : ∅ ∉ X := hX'.1.1
  have hXne : ∀ p ∈ X, p.Nonempty := fun p hp =>
    Set.ne_empty_iff_nonempty.1 (fun h => hX0 (h ▸ hp))
  -- distinct blocks of a partition have distinct least elements, since a least element lies in its block
  have hinj : Set.InjOn (fun p : Set ℕ => sInf p) X := by
    intro p hp q hq hpq
    simp only at hpq
    by_contra hne
    have hdisj := hX'.1.2 p hp q hq hne
    have hm : sInf p ∈ p := Nat.sInf_mem (hXne p hp)
    have hm' : sInf p ∈ q := by
      rw [hpq]
      exact Nat.sInf_mem (hXne q hq)
    exact Set.disjoint_left.1 hdisj hm hm'
  unfold partitionMin
  rw [mem_infSubsets_nat]
  exact ⟨Set.subset_univ _, Set.Infinite.image hinj hXinf⟩

/-- Halbeisen 12.S.min_partition_facts. For a finite partition `S` of `ω` with domain some `n ∈ ω`, the set
`Min(S)` is a finite subset of `ω`, so it is a member of `fin(ω)`. -/
theorem partitionMin_mem_finSets {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    ∃ F ∈ finSets (Set.univ : Set ℕ), (F : Set ℕ) = partitionMin S := by
  obtain ⟨hSp, n, hn⟩ := hS
  -- every block lies in the domain `{0, …, n-1}`, so `S` is a finite family of subsets of it
  have hfin : S.Finite := by
    refine ((Set.finite_Iio n).powerset).subset ?_
    intro p hp
    rw [Set.mem_powerset_iff]
    intro x hx
    have hxd : x ∈ partitionDom S := Set.mem_sUnion_of_mem hx hp
    rw [hn] at hxd
    exact hxd
  refine ⟨hfin.toFinset.image (fun p : Set ℕ => sInf p), ?_, ?_⟩
  · exact Set.subset_univ _
  · unfold partitionMin
    rw [Finset.coe_image, Set.Finite.coe_toFinset]

/-- Halbeisen 12.S.min_partition_facts. For infinite partitions `X` and `Y` of `ω` with `X ⊑ Y` (`X` is coarser
than `Y`), every minimum of a block of `X` is a minimum of a block of `Y`, so `Min(X) ⊆ Min(Y)`. -/
theorem partitionMin_subset_of_isCoarserThan {X Y : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions)
    (hY : Y ∈ omegaInfPartitions) (hXY : IsCoarserThan X Y) :
    partitionMin X ⊆ partitionMin Y := by
  have hX' : IsPartitionOf Set.univ X := hX.1
  have hY' : IsPartitionOf Set.univ Y := hY.1
  have hXu : partitionDom X = Set.univ := hX'.2
  have hYu : partitionDom Y = Set.univ := hY'.2
  have hX0 : ∅ ∉ X := hX'.1.1
  have hY0 : ∅ ∉ Y := hY'.1.1
  have hXne : ∀ p ∈ X, p.Nonempty := fun p hp =>
    Set.ne_empty_iff_nonempty.1 (fun h => hX0 (h ▸ hp))
  have hYne : ∀ q ∈ Y, q.Nonempty := fun q hq =>
    Set.ne_empty_iff_nonempty.1 (fun h => hY0 (h ▸ hq))
  unfold partitionMin
  rintro _ ⟨p, hp, rfl⟩
  obtain ⟨R, hRY, hpR⟩ := hXY p hp
  -- the block `p` is the union of the blocks of `R`, which are blocks of `Y`
  have hsub : ∀ q ∈ R, q ⊆ p := by
    intro q hq x hx
    have hxX : x ∈ partitionDom X := by
      rw [hXu]
      exact Set.mem_univ x
    have hmem : x ∈ ⋃₀ ((fun q => q ∩ partitionDom X) '' R) :=
      Set.mem_sUnion.2 ⟨q ∩ partitionDom X, ⟨q, hq, rfl⟩, ⟨hx, hxX⟩⟩
    rw [← hpR] at hmem
    exact hmem.1
  have hcov : ∀ x ∈ p, ∃ q ∈ R, x ∈ q := by
    intro x hx
    have hxY : x ∈ p ∩ partitionDom Y := ⟨hx, by rw [hYu]; exact Set.mem_univ x⟩
    rw [hpR] at hxY
    obtain ⟨t, ⟨q, hq, rfl⟩, hxt⟩ := Set.mem_sUnion.1 hxY
    exact ⟨q, hq, hxt.1⟩
  have hqY : ∀ q ∈ R, q ∈ Y := fun q hq => hRY hq
  have hmp : sInf p ∈ p := Nat.sInf_mem (hXne p hp)
  obtain ⟨q, hq, hmq⟩ := hcov _ hmp
  refine ⟨q, hqY q hq, ?_⟩
  apply le_antisymm
  · -- `sInf p` lies in `q`, so `sInf q ≤ sInf p`
    exact Nat.sInf_le hmq
  · -- `sInf q` lies in `q ⊆ p`, so `sInf p ≤ sInf q`
    exact Nat.sInf_le (hsub q hq (Nat.sInf_mem (hYne q (hqY q hq))))

end Halbeisen

end S_min_partition_facts

section S_refinement_coarsening_criterion

/-!
## Halbeisen 12.S.refinement_coarsening_criterion: closure under refinement and finite coarsening

The item is a remark that a family `𝒞 ⊆ (ω)^ω` of partitions of ω is closed under refinement and under finite
coarsening exactly when a single implication holds, quantified over finite partitions `S` and infinite
partitions `Y`.

The book's statement has the meet on the wrong side: as printed, the implication reads "`X ⊑ S ⊓ Y` and
`X ∈ 𝒞` imply `Y ∈ 𝒞`", and that condition is equivalent to closure under refinement alone (for example the
family consisting of the partition of ω into singletons satisfies it but is not closed under finite coarsening).
We assume the intended condition is "`S ⊓ X ⊑ Y` and `X ∈ 𝒞` imply `Y ∈ 𝒞`", the same shape as the definition
of a free family given just before; with it the equivalence holds (take `S = ∅` for refinement, where the meet
of `∅` and `X` is `X` itself; for finite coarsening the meet `S ⊓ X` is itself infinite, so it can serve as `Y`).

The meet `S ⊓ X` is quantified through the glossary predicate `IsPartitionMeet`, whose existence is not part of
this item, and the book's standing assumption `𝒞 ⊆ (ω)^ω` is the hypothesis `hC`. The relation `Z ⊑ Y` is
`IsCoarserThan Z Y`; both arguments are partitions of ω here.
-/

namespace Halbeisen

open Set

/-- Trace criterion: `P ⊑ Q` as soon as every block of `P` meets the domain of `Q` in a union of blocks
of `Q`, provided the domain of `Q` lies inside the domain of `P`. -/
private lemma isCoarserThan_of_trace {P Q : Set (Set ℕ)} (hPQ : partitionDom Q ⊆ partitionDom P)
    (h : ∀ p ∈ P, ∃ R ⊆ Q, p ∩ partitionDom Q = ⋃₀ R) : IsCoarserThan P Q := by
  intro p hp
  obtain ⟨R, hRQ, hpR⟩ := h p hp
  exact ⟨R, hRQ, by rw [sUnion_inter_image_eq hPQ hRQ]; exact hpR⟩

/-- Every partition is coarser than itself. -/
private lemma isCoarserThan_self' (P : Set (Set ℕ)) : IsCoarserThan P P :=
  isCoarserThan_of_trace subset_rfl fun p hp =>
    ⟨{p}, Set.singleton_subset_iff.mpr hp, by
      rw [Set.sUnion_singleton]
      exact Set.inter_eq_left.mpr (Set.subset_sUnion_of_mem hp)⟩

/-- The empty family is a finite partition. -/
private lemma empty_mem_omegaFinPartitions : (∅ : Set (Set ℕ)) ∈ omegaFinPartitions := by
  show IsPartition (∅ : Set (Set ℕ)) ∧ ∃ n : ℕ, partitionDom (∅ : Set (Set ℕ)) = Iio n
  refine ⟨⟨by simp, by simp⟩, 0, ?_⟩
  ext x
  simp [partitionDom]

/-- The meet of `∅` and an infinite partition `X` is `X` itself. -/
private lemma isPartitionMeet_empty (X : Set (Set ℕ)) (hX : X ∈ omegaInfPartitions) :
    IsPartitionMeet ∅ X X := by
  have hX' : IsPartition X ∧ ⋃₀ X = univ := hX.1
  obtain ⟨hP, hU⟩ := hX'
  unfold IsPartitionMeet
  refine ⟨hP, ?_, ?_, isCoarserThan_self' X, fun _ _ _ _ h => h⟩
  · simp [partitionDom]
  · exact isCoarserThan_of_trace (by simp [partitionDom])
      (fun p _ => ⟨∅, Set.empty_subset _, by simp [partitionDom]⟩)

/-- Let `S` be a partition of `Iio n` and `X` an infinite partition of ω. Then there is an infinite partition
`Z'` of ω that is coarser than both: it keeps the blocks of `X` that miss `Iio n` and merges all blocks of `X`
that meet `Iio n` into one block. Only finitely many blocks of `X` meet `Iio n`, so `Z'` is infinite. -/
private lemma exists_infinite_common_coarsening {S X : Set (Set ℕ)} {n : ℕ}
    (hSdom : partitionDom S = Iio n) (hX : X ∈ omegaInfPartitions) :
    ∃ Z' : Set (Set ℕ), IsPartition Z' ∧ partitionDom Z' = univ ∧ Z'.Infinite ∧
      IsCoarserThan Z' S ∧ IsCoarserThan Z' X := by
  have hX' : IsPartition X ∧ ⋃₀ X = univ := hX.1
  obtain ⟨hXP, hXU⟩ := hX'
  have hXinf : X.Infinite := hX.2
  have hXdom : partitionDom X = univ := hXU
  obtain ⟨T, hT⟩ : ∃ T : Set (Set ℕ), T = {x | x ∈ X ∧ (x ∩ Iio n).Nonempty} := ⟨_, rfl⟩
  have memT : ∀ x, x ∈ T ↔ x ∈ X ∧ (x ∩ Iio n).Nonempty := by
    intro x
    rw [hT]
    rfl
  obtain ⟨M, hM⟩ : ∃ M : Set ℕ, M = ⋃₀ T := ⟨_, rfl⟩
  obtain ⟨Z', hZ'⟩ : ∃ Z' : Set (Set ℕ), Z' = {p | (p ∈ X ∧ p ∉ T ∨ p = M) ∧ p ≠ ∅} := ⟨_, rfl⟩
  have memZ' : ∀ p, p ∈ Z' ↔ (p ∈ X ∧ p ∉ T ∨ p = M) ∧ p ≠ ∅ := by
    intro p
    rw [hZ']
    rfl
  -- a block of X outside T is disjoint from M
  have hdisjXM : ∀ x ∈ X, x ∉ T → Disjoint x M := by
    intro x hx hxT
    rw [hM, Set.disjoint_sUnion_right]
    intro t ht
    exact hXP.2 x hx t ((memT t).1 ht).1 (by rintro rfl; exact hxT ht)
  have hT_fin : T.Finite := by
    have hTex : ∀ x ∈ T, ∃ k, k ∈ x ∩ Iio n := fun x hx => ((memT x).1 hx).2
    choose! f hf using hTex
    apply Set.Finite.of_finite_image (f := f)
    · exact (Set.finite_Iio n).subset (by
        rintro _ ⟨x, hx, rfl⟩
        exact (hf x hx).2)
    · intro x hx y hy hxy
      by_contra hne
      have hd := hXP.2 x ((memT x).1 hx).1 y ((memT y).1 hy).1 hne
      exact Set.disjoint_left.mp hd (hf x hx).1 (by rw [hxy]; exact (hf y hy).1)
  have hIioM : ∀ k ∈ Iio n, k ∈ M := by
    intro k hk
    have hk' : k ∈ ⋃₀ X := by
      rw [hXU]
      exact Set.mem_univ k
    obtain ⟨x, hxX, hkx⟩ := Set.mem_sUnion.mp hk'
    have hxT : x ∈ T := (memT x).2 ⟨hxX, ⟨k, hkx, hk⟩⟩
    rw [hM]
    exact Set.mem_sUnion_of_mem hkx hxT
  have hZ'P : IsPartition Z' := by
    refine ⟨?_, ?_⟩
    · intro h
      exact ((memZ' ∅).1 h).2 rfl
    · intro p hp q hq hpq
      obtain ⟨hp1, -⟩ := (memZ' p).1 hp
      obtain ⟨hq1, -⟩ := (memZ' q).1 hq
      rcases hp1 with ⟨hpX, hpT⟩ | hpM <;> rcases hq1 with ⟨hqX, hqT⟩ | hqM
      · exact hXP.2 p hpX q hqX hpq
      · rw [hqM]
        exact hdisjXM p hpX hpT
      · rw [hpM]
        exact (hdisjXM q hqX hqT).symm
      · exact absurd (hpM.trans hqM.symm) hpq
  have hZ'dom : partitionDom Z' = univ := by
    apply Set.eq_univ_of_forall
    intro k
    show k ∈ ⋃₀ Z'
    have hk : k ∈ ⋃₀ X := by
      rw [hXU]
      exact Set.mem_univ k
    obtain ⟨x, hxX, hkx⟩ := Set.mem_sUnion.mp hk
    by_cases hxT : x ∈ T
    · have hkM : k ∈ M := by
        rw [hM]
        exact Set.mem_sUnion_of_mem hkx hxT
      have hM0 : M ≠ ∅ := fun h => by simp [h] at hkM
      exact Set.mem_sUnion_of_mem hkM ((memZ' M).2 ⟨Or.inr rfl, hM0⟩)
    · have hx0 : x ≠ ∅ := by
        rintro rfl
        exact absurd hkx (Set.notMem_empty k)
      exact Set.mem_sUnion_of_mem hkx ((memZ' x).2 ⟨Or.inl ⟨hxX, hxT⟩, hx0⟩)
  have hZ'inf : Z'.Infinite := by
    have hsub : X \ T ⊆ Z' := by
      intro x hx
      refine (memZ' x).2 ⟨Or.inl ⟨hx.1, hx.2⟩, ?_⟩
      rintro rfl
      exact hXP.1 hx.1
    exact Set.Infinite.mono hsub (hXinf.sdiff hT_fin)
  refine ⟨Z', hZ'P, hZ'dom, hZ'inf, ?_, ?_⟩
  · refine isCoarserThan_of_trace (by rw [hZ'dom]; exact Set.subset_univ _) ?_
    intro p hp
    obtain ⟨hp1, -⟩ := (memZ' p).1 hp
    rcases hp1 with ⟨hpX, hpT⟩ | hpM
    · refine ⟨∅, Set.empty_subset _, ?_⟩
      have hempty : p ∩ Iio n = ∅ :=
        Set.not_nonempty_iff_eq_empty.mp (fun h => hpT ((memT p).2 ⟨hpX, h⟩))
      rw [hSdom, hempty, Set.sUnion_empty]
    · refine ⟨S, subset_rfl, ?_⟩
      have hSU : ⋃₀ S = Iio n := hSdom
      rw [hpM, hSdom, hSU]
      exact Set.inter_eq_right.mpr (fun k hk => hIioM k hk)
  · refine isCoarserThan_of_trace (by rw [hZ'dom]; exact Set.subset_univ _) ?_
    intro p hp
    obtain ⟨hp1, -⟩ := (memZ' p).1 hp
    rcases hp1 with ⟨hpX, hpT⟩ | hpM
    · refine ⟨{p}, Set.singleton_subset_iff.mpr hpX, ?_⟩
      rw [Set.sUnion_singleton]
      exact Set.inter_eq_left.mpr (Set.subset_sUnion_of_mem hpX)
    · refine ⟨T, fun t ht => ((memT t).1 ht).1, ?_⟩
      rw [hpM, hM, hXdom, Set.inter_univ]

/-- The meet of a finite partition `S` and an infinite partition `X` is an infinite partition of ω. -/
private lemma isPartitionMeet_mem_omegaInf {S X Z : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions)
    (hX : X ∈ omegaInfPartitions) (hmeet : IsPartitionMeet S X Z) : Z ∈ omegaInfPartitions := by
  have hS' : IsPartition S ∧ ∃ n : ℕ, partitionDom S = Iio n := hS
  obtain ⟨hSP, n, hSdom⟩ := hS'
  have hXdom : partitionDom X = univ := hX.1.2
  unfold IsPartitionMeet at hmeet
  obtain ⟨hZP, hZdom, hZS, hZX, hmax⟩ := hmeet
  have hZU : partitionDom Z = univ := by
    rw [hZdom, hSdom, hXdom, Set.union_univ]
  have hZinf : Z.Infinite := by
    by_contra hZfin
    rw [Set.not_infinite] at hZfin
    obtain ⟨Z', hZ'P, hZ'U, hZ'inf, hZ'S, hZ'X⟩ := exists_infinite_common_coarsening hSdom hX
    have hcoarse : IsCoarserThan Z' Z :=
      hmax Z' hZ'P (by rw [hZ'U, hSdom, hXdom, Set.union_univ]) hZ'S hZ'X
    unfold IsCoarserThan at hcoarse
    choose! R hRZ hR using hcoarse
    have hQD : partitionDom Z ⊆ partitionDom Z' := by simp [hZU, hZ'U]
    have hpart : ∀ p ∈ Z', p = ⋃₀ R p := by
      intro p hp
      have h1 := hR p hp
      rw [sUnion_inter_image_eq hQD (hRZ p hp), hZU, Set.inter_univ] at h1
      exact h1
    have hinj : Set.InjOn R Z' := fun p hp q hq hpq => by
      calc p = ⋃₀ R p := hpart p hp
        _ = ⋃₀ R q := by rw [hpq]
        _ = q := (hpart q hq).symm
    have himg : (R '' Z').Finite :=
      (hZfin.powerset).subset (by
        rintro _ ⟨p, hp, rfl⟩
        exact hRZ p hp)
    exact hZ'inf (Set.Finite.of_finite_image himg hinj)
  exact ⟨⟨hZP, hZU⟩, hZinf⟩

/-- Halbeisen 12.S.refinement_coarsening_criterion (corrected; see the module docstring). A family
`𝒞 ⊆ (ω)^ω` has both closure properties exactly when, for every finite partition `S`, every infinite
partition `Y` and every `X ∈ 𝒞`, a meet `S ⊓ X` that is coarser than `Y` forces `Y ∈ 𝒞`. -/
theorem closed_under_refinement_and_finite_coarsening_iff (C : Set (Set (Set ℕ)))
    (hC : C ⊆ omegaInfPartitions) :
    (IsClosedUnderRefinement C ∧ IsClosedUnderFiniteCoarsening C) ↔
      ∀ S ∈ omegaFinPartitions, ∀ Y ∈ omegaInfPartitions, ∀ X ∈ C, ∀ Z,
        IsPartitionMeet S X Z → IsCoarserThan Z Y → Y ∈ C := by
  unfold IsClosedUnderRefinement IsClosedUnderFiniteCoarsening
  constructor
  · rintro ⟨⟨-, hRef⟩, ⟨-, hCoarse⟩⟩ S hS Y hY X hX Z hmeet hZY
    exact hRef Z (hCoarse S hS X hX Z hmeet) Y hY hZY
  · intro H
    refine ⟨⟨hC, fun X hX Y hY hXY => ?_⟩, ⟨hC, fun S hS X hX Z hmeet => ?_⟩⟩
    · exact H ∅ empty_mem_omegaFinPartitions Y hY X hX X
        (isPartitionMeet_empty X (hC hX)) hXY
    · exact H S hS Z (isPartitionMeet_mem_omegaInf hS (hC hX) hmeet) X hX Z hmeet
        (isCoarserThan_self' Z)

end Halbeisen

end S_refinement_coarsening_criterion

section S_s_star_block

/-!
## Halbeisen 12.S.s_star_block: blocks of the members of a dual Ellentuck neighbourhood around `S^*`

The item observes that, when the pair `(S^*, X)` gives a dual Ellentuck neighbourhood, every infinite
partition `Y` in that neighbourhood has a block which misses the domain of `S` and meets the domain of
`S^*` exactly in the number `n = Dom(S)`. The statement is rendered with the glossary notions
`partitionStar`, `IsDualEllentuckPair` and `dualEllentuckNbhd`. The number `n` of the book, with
`Dom(S) = n`, is a named natural number `n` with `partitionDom S = Set.Iio n`; it exists because
`S ∈ ((ω))`, and the book's use of `{Dom(S)}` as the singleton `{n}` is kept literally.

Two dropped conditions of the glossary are restored as the book's standing assumptions: `S ∈ ((ω))`,
which `partitionStar` needs (hypothesis `hS`), and the standing pair of the dual Ellentuck neighbourhood,
`IsDualEllentuckPair (partitionStar S) X` (hypothesis `hX`). No other hypothesis is added. The claim is
stated for every member `Y` of the neighbourhood, with the conclusion asserting the existence of a block
`y ∈ Y`. The proof takes the block of the neighbourhood that the partition condition `S^* ≼ Y` assigns to the
new block `{n}`: that block meets `Dom(S^*)` in `{n}`, and since `Dom(S) = n` it misses `Dom(S)`.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.s_star_block. Let `S` be a finite partition with `Dom(S) = n`, and let `X` be such that
`(S^*, X)` is a dual Ellentuck neighbourhood. Then every infinite partition `Y` in the neighbourhood
`(S^*, X)^ω` has a block `y` that misses `Dom(S)` and meets `Dom(S^*)` exactly in `{n}`. -/
theorem dual_ellentuck_block_star {S X : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions)
    (hX : IsDualEllentuckPair (partitionStar S) X) (n : ℕ) (hn : partitionDom S = Set.Iio n) :
    ∀ Y ∈ dualEllentuckNbhd (partitionStar S) X,
      ∃ y ∈ Y, y ∩ partitionDom S = ∅ ∧ y ∩ partitionDom (partitionStar S) = {n} := by
  obtain ⟨-, -⟩ := hS
  obtain ⟨-, -, -⟩ := hX
  intro Y hY
  have hncard : (partitionDom S).ncard = n := by
    rw [hn, Set.ncard_Iio_nat]
  have hncard' : (⋃₀ S).ncard = n := hncard
  have hPD : partitionDom (partitionStar S) = {n} ∪ partitionDom S := by
    unfold partitionStar partitionDom
    rw [Set.sUnion_insert, hncard']
  have hmem : ({n} : Set ℕ) ∈ partitionStar S := by
    unfold partitionStar
    rw [hncard]
    exact Set.mem_insert _ _
  obtain ⟨x, hxY, hx⟩ := hY.2.1 {n} hmem
  refine ⟨x, hxY, ?_, hx⟩
  refine Set.eq_empty_iff_forall_notMem.mpr ?_
  rintro z ⟨hzx, hzD⟩
  have hzS : z ∈ partitionDom (partitionStar S) := by
    rw [hPD]
    exact Or.inr hzD
  have hz1 : z ∈ ({n} : Set ℕ) := by
    rw [← hx]
    exact ⟨hzx, hzS⟩
  have hz2 : z = n := hz1
  rw [hn] at hzD
  have hzlt : z < n := hzD
  omega

end Halbeisen

end S_s_star_block

section S_three_infinite_blocks_exercise

/-!
## Halbeisen 12.S.three_infinite_blocks_exercise: three infinite partitions of ω with infinite blocks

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

private theorem coarser_singletons_S_three_infinite_blocks_exercise {P : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P) :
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

private theorem join_singletons_S_three_infinite_blocks_exercise {P Q : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P)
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
  refine ⟨hS, by rw [singletons_dom, hdP, hdQ, Set.union_self], coarser_singletons_S_three_infinite_blocks_exercise hP,
    coarser_singletons_S_three_infinite_blocks_exercise hQ, ?_⟩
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

private theorem meet_univ_S_three_infinite_blocks_exercise {P Q : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P)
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
    ⟨join_singletons_S_three_infinite_blocks_exercise hR hC hcRC, join_singletons_S_three_infinite_blocks_exercise hR hX hcRX, join_singletons_S_three_infinite_blocks_exercise hC hX hcCX,
      meet_univ_S_three_infinite_blocks_exercise hR hC hconnRC, meet_univ_S_three_infinite_blocks_exercise hR hX hconnRX, meet_univ_S_three_infinite_blocks_exercise hC hX hconnCX⟩
  refine ⟨rowsP, colsP, xorP, hmem1, hmem2, hmem3, hpat, hRb, hCb, hXb⟩

end Halbeisen

end S_three_infinite_blocks_exercise

section S_ramsey_partition_family_examples

/-!
## Halbeisen 12.S.ramsey_partition_family_examples: the family of infinite partitions is a Ramsey partition-family

The item records as an obvious example that the family `(ω)^ω` of infinite partitions of `ω` is a Ramsey
partition-family. The statement applies the glossary predicate `IsRamseyPartitionFamily` to `omegaInfPartitions`.
That predicate contains the book's requirement that the family be complete, which the glossary keeps in the
predicate itself, and the requirement that the Maiden has no winning strategy in the partition game. No hypothesis
is added. The item's remaining text, about the families `(X)^ω` for an infinite partition `X` and about a
non-trivial example built from a Ramsey ultrafilter, is a separate item and is not stated in this file.
-/

namespace Halbeisen

open Set

/-! ### Elementary facts about partitions of `ω` -/

/-- Two numbers are in the same block of `P`. -/
private abbrev Blk_S_ramsey_partition_family_examples (P : Set (Set ℕ)) (a b : ℕ) : Prop := ∃ p ∈ P, a ∈ p ∧ b ∈ p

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

private lemma blk_of_coarser_S_ramsey_partition_family_examples {P Q : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P)
    (hQ : IsPartitionOf Set.univ Q) (h : IsCoarserThan P Q) {a b : ℕ} (hab : Blk_S_ramsey_partition_family_examples Q a b) : Blk_S_ramsey_partition_family_examples P a b := by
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

private lemma coarser_of_blk_S_ramsey_partition_family_examples {P Q : Set (Set ℕ)} (hP : IsPartitionOf Set.univ P)
    (hQ : IsPartitionOf Set.univ Q) (h : ∀ a b, Blk_S_ramsey_partition_family_examples Q a b → Blk_S_ramsey_partition_family_examples P a b) : IsCoarserThan P Q := by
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

private lemma coarser_of_prec_S_ramsey_partition_family_examples {P X : Set (Set ℕ)} (hX : IsPartitionOf Set.univ X)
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
    Blk_S_ramsey_partition_family_examples (insert {e} B) a b ↔ Blk_S_ramsey_partition_family_examples B a b := by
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
    Blk_S_ramsey_partition_family_examples B a b ↔ Blk_S_ramsey_partition_family_examples A a b := by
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

private lemma blk_of_prec_S_ramsey_partition_family_examples {A X : Set (Set ℕ)} (_hA : IsPartition A) (hX : IsPartitionOf Set.univ X)
    (hP : PrecEqPartition A X) {a b : ℕ} (ha : a ∈ partitionDom A) (hb : b ∈ partitionDom A) :
    Blk_S_ramsey_partition_family_examples X a b ↔ Blk_S_ramsey_partition_family_examples A a b := by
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

private lemma blk_trans_S_ramsey_partition_family_examples {P : Set (Set ℕ)} (hP : IsPartition P) {a b c : ℕ} (h1 : Blk_S_ramsey_partition_family_examples P a b)
    (h2 : Blk_S_ramsey_partition_family_examples P b c) : Blk_S_ramsey_partition_family_examples P a c := by
  obtain ⟨p, hp, hap, hbp⟩ := h1
  obtain ⟨p', hp', hbp', hcp'⟩ := h2
  have hpp : p = p' := eq_of_mem hP hp hp' hbp hbp'
  exact ⟨p, hp, hap, by rw [hpp]; exact hcp'⟩

private lemma blk_chain {X : ℕ → Set (Set ℕ)} (hmono : ∀ m a b, Blk_S_ramsey_partition_family_examples (X m) a b → Blk_S_ramsey_partition_family_examples (X (m + 1)) a b)
    {m M : ℕ} (h : m ≤ M) {a b : ℕ} (hab : Blk_S_ramsey_partition_family_examples (X m) a b) : Blk_S_ramsey_partition_family_examples (X M) a b := by
  induction M, h using Nat.le_induction with
  | base => exact hab
  | succ k _ ih => exact hmono k a b ih

/-- The relation of lying in a common block of some `X m`. -/
private def Jrel (X : ℕ → Set (Set ℕ)) (a b : ℕ) : Prop := ∃ m, Blk_S_ramsey_partition_family_examples (X m) a b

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
    (hmono : ∀ m a b, Blk_S_ramsey_partition_family_examples (X m) a b → Blk_S_ramsey_partition_family_examples (X (m + 1)) a b) :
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
      (Blk_S_ramsey_partition_family_examples (partitionStar (S (m + 1))) a b ↔ Blk_S_ramsey_partition_family_examples (partitionStar (S m)) a b) := by
    intro m a b ha hb
    have hne : ∀ t, t < d m + 1 → t ≠ d (m + 1) := fun t ht heq => by
      have := hF1 m
      omega
    have hcard : (S (m + 1)).encard ≤ (partitionStar (S m)).encard :=
      le_of_eq ((hcnt m).trans (hencst m).symm)
    rw [hst (m + 1), blk_insert (hne a ha) (hne b hb)]
    exact blk_step (hfinst m) (hfinS (m + 1)) hcard (hSS m) (hmem m a ha) (hmem m b hb)
  have hchain : ∀ n M, n ≤ M → ∀ a b, a < d n + 1 → b < d n + 1 →
      (Blk_S_ramsey_partition_family_examples (partitionStar (S M)) a b ↔ Blk_S_ramsey_partition_family_examples (partitionStar (S n)) a b) := by
    intro n M hnM
    induction M, hnM using Nat.le_induction with
    | base => intro a b _ _; exact Iff.rfl
    | succ k hnk ih =>
      intro a b ha hb
      have hk : d n ≤ d k := hdmono hnk
      rw [hstep k a b (by omega) (by omega)]
      exact ih a b ha hb
  have hXblk : ∀ m, 0 < m → ∀ a b, a < d m + 1 → b < d m + 1 →
      (Blk_S_ramsey_partition_family_examples (X m) a b ↔ Blk_S_ramsey_partition_family_examples (partitionStar (S m)) a b) := by
    intro m hm a b ha hb
    exact blk_of_prec_S_ramsey_partition_family_examples (hpst m) (hXU m) (hXS m hm) (hmem m a ha) (hmem m b hb)
  have hmonoC : ∀ m M, m ≤ M → ∀ a b, Blk_S_ramsey_partition_family_examples (X m) a b → Blk_S_ramsey_partition_family_examples (X M) a b :=
    fun m M h a b hab => blk_chain hmono h hab
  have hJ : ∀ n a b, a < d n + 1 → b < d n + 1 →
      (Jrel X a b ↔ Blk_S_ramsey_partition_family_examples (partitionStar (S n)) a b) := by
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
      have h1 : Blk_S_ramsey_partition_family_examples (partitionStar (S (n + 1))) a b := (hstep n a b ha hb).mpr h
      have hd1 : d n < d (n + 1) := hF1 n
      have h2 : Blk_S_ramsey_partition_family_examples (X (n + 1)) a b :=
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
    have hM := blk_trans_S_ramsey_partition_family_examples (hXU (max m1 m2)).1 (hmonoC m1 (max m1 m2) (le_max_left _ _) a b h1)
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
    refine coarser_of_blk_S_ramsey_partition_family_examples hZpart (hXU m) ?_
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

private lemma runHistory_succ'_S_ramsey_partition_family_examples {α β : Type} (r : Run α β) (k : ℕ) :
    runHistory r (k + 1) = runHistory r k ++ [r k] := by
  unfold runHistory
  rw [List.range_succ, List.map_append]
  rfl

private lemma runHistory_gameRun (σ : MaidenStrategy PartitionGameMove (Set (Set ℕ))) (n : ℕ) :
    runHistory (gameRun σ) n = gameHist σ n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [runHistory_succ'_S_ramsey_partition_family_examples, ih]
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
      exact ⟨h1, h6, coarser_of_prec_S_ramsey_partition_family_examples hXp hprec⟩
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

private lemma maiden_fin_S_ramsey_partition_family_examples {r : Run PartitionGameMove (Set (Set ℕ))} {m : ℕ}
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
    (a b : ℕ) (hab : Blk_S_ramsey_partition_family_examples (r m).1.2 a b) : Blk_S_ramsey_partition_family_examples (r (m + 1)).1.2 a b := by
  obtain ⟨hnb, _⟩ := hDm
  obtain ⟨hYomega, _, hYcoarse⟩ := hnb
  obtain ⟨_, _, _, _, h5, _⟩ := hM1
  obtain ⟨_, _, hXY⟩ := h5
  obtain ⟨hYp, _⟩ := hYomega
  exact blk_of_coarser_S_ramsey_partition_family_examples hXm1 hYp hXY (blk_of_coarser_S_ramsey_partition_family_examples hYp hXm hYcoarse hab)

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
      (fun m => maiden_fin_S_ramsey_partition_family_examples (hM m))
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

end S_ramsey_partition_family_examples

section S_min_ramsey_ultrafilter_family

/-!
## Halbeisen 12.S.min_ramsey_ultrafilter_family: a Ramsey partition-family from a Ramsey ultrafilter

The item constructs a family of partitions from a Ramsey ultrafilter. Starting from a Ramsey ultrafilter `F` on `ω`,
the family `C` of infinite partitions `X` of `ω` whose set of block minima `Min(X)` lies in `F` is claimed to be a
Ramsey partition-family. The book gives no proof: it points to Chapter 11, Related Result 91 (a characterisation of
Ramsey ultrafilters by a game), and does not carry out the transfer of that game to the partition game `𝒢_C`. The
claim is therefore stated as the cited proposition `Halbeisen.Cited.min_ramsey_ultrafilter_family`, and this file
does not import the Related Result module, since the claim does not use it. The Ramsey ultrafilter is the glossary's
`IsRamseyUltrafilter`, which includes freeness, so the book's requirement `F ⊆ [ω]^ω` is built in. The membership
`Min(X) ∈ F` is the glossary's `partitionMin` with the ultrafilter's membership.

The book introduces the example as "non-trivial", contrasting it with the easy examples `(ω)^ω` and `(X)^ω`
given just before it. That is an informal qualifier rather than a separately stated claim, so it is not
formalized here. No degenerate case is
excluded and no hypothesis is added.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 12.S.min_ramsey_ultrafilter_family (cited, not proved in the book). For every Ramsey ultrafilter `F`
on `ω`, the family of infinite partitions `X` of `ω` with `Min(X) ∈ F` is a Ramsey partition-family. -/
def Cited.min_ramsey_ultrafilter_family : Prop :=
  ∀ F : Ultrafilter ℕ, IsRamseyUltrafilter F →
    IsRamseyPartitionFamily {X | X ∈ omegaInfPartitions ∧ partitionMin X ∈ F}

end Halbeisen

end S_min_ramsey_ultrafilter_family
