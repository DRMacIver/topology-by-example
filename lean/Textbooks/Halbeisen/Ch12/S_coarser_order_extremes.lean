/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.coarser_order_extremes: the coarsening order on partitions and its extreme members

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
