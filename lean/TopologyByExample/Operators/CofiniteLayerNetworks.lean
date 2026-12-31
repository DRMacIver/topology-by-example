/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofiniteLayerTransfers
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.StrongFrechetUrysohn
import TopologyByExample.Operators.PairSelection

/-!
# Countability and sequence selection after adjoining a cofinite layer

Tails of a countably infinite layer give a π-base and extend weak bases.
The trace on the old closed copy controls compact subsets. For any size
of layer, distinct fresh representatives solve strong Fréchet selection
when each set has infinite fresh trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteLayer

variable {X : Type*}

private def tail (n : ℕ) : Set (CofiniteLayer X ℕ) := fresh '' Ici n

private theorem tail_iff {U : Set (CofiniteLayer X ℕ)} :
    (fresh ⁻¹' U)ᶜ.Finite ↔ ∃ n, tail n ⊆ U := by
  change fresh ⁻¹' U ∈ (cofinite : Filter ℕ) ↔ _
  rw [Nat.cofinite_eq_atTop, mem_atTop_sets]
  exact exists_congr fun _ ↦ ⟨fun h ↦ image_subset_iff.mpr fun i hi ↦ h i hi,
    fun h i hi ↦ h (mem_image_of_mem _ hi)⟩

variable [TopologicalSpace X]

/-- The tails of the countably infinite layer form a countable π-base. -/
theorem countablePiWeight : CountablePiWeight (CofiniteLayer X ℕ) := by
  refine ⟨range tail, ⟨?_, ?_⟩, countable_range _⟩
  · rintro _ ⟨n, rfl⟩
    refine ⟨⟨?_, Or.inr (tail_iff.mpr ⟨n, subset_rfl⟩)⟩,
      ⟨fresh n, mem_image_of_mem _ (mem_Ici.mpr le_rfl)⟩⟩
    simp [preimage, tail]
  intro U ho hn
  obtain ⟨n, hn⟩ := tail_iff.mp (misses_finite ho hn)
  exact ⟨_, mem_range_self n, hn⟩

/-- Adjoining a countably infinite cofinite layer preserves and reflects
the existence of a countable k-network. -/
theorem countableKNetwork_iff : CountableKNetwork (CofiniteLayer X ℕ) ↔
    CountableKNetwork X := by
  refine ⟨fun _ ↦ CountableKNetwork.of_isInducing (closed_old (Y := ℕ)).isInducing, fun h ↦ ?_⟩
  obtain ⟨N, hc, hn⟩ := h.out
  let D (s : Finset ℕ) : Set (CofiniteLayer X ℕ) := fresh '' (s : Set ℕ)ᶜ
  refine ⟨_, (hc.image (Set.image old)).union (countable_range D), ?_⟩
  intro K hk U ho hku
  rcases U.eq_empty_or_nonempty with rfl | hu
  · exact ⟨∅, empty_subset _, finite_empty, hku.trans (empty_subset _), by simp⟩
  have hm := misses_finite ho hu
  obtain ⟨F, hf, hfin, hcov, hsub⟩ :=
    hn _ ((compact_iff K).mp hk) _ ho.1 (preimage_mono hku)
  let A : Set (CofiniteLayer X ℕ) := fresh '' (fresh ⁻¹' U)
  have ha : A ∈ range D := ⟨hm.toFinset, by simp [A, D]⟩
  refine ⟨insert A (Set.image old '' F),
    insert_subset (Or.inr ha) ((image_mono hf).trans subset_union_left),
    (hfin.image _).insert _, ?_, sUnion_subset ?_⟩
  · rintro (x | n) hx
    · obtain ⟨B, hb, hxb⟩ := mem_sUnion.mp (hcov hx)
      exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ hb), mem_image_of_mem _ hxb⟩
    exact mem_sUnion.mpr ⟨A, Or.inl rfl, mem_image_of_mem _ (hku hx)⟩
  rintro _ (rfl | ⟨B, hb, rfl⟩)
  · exact image_preimage_subset _ _
  exact image_subset_iff.mpr ((subset_sUnion_of_mem hb).trans hsub)

private theorem weak_old {Y : Type*} (h : RadialMore.Weak (CofiniteLayer X Y)) :
    RadialMore.Weak X := by
  obtain ⟨B, hb, ha, ho⟩ := h.out
  refine ⟨fun x n ↦ old ⁻¹' B (old x) n, fun _ _ ↦ hb _ _,
    fun _ _ _ he ↦ preimage_mono (ha _ he), fun U ↦ ?_⟩
  constructor
  · intro hu x hx
    obtain ⟨n, hn⟩ := (ho _).mp (open_enlarge hu) (old x) (.inl (mem_image_of_mem _ hx))
    exact ⟨n, (preimage_mono hn).trans (trace_enlarge U).subset⟩
  intro hu
  have h : IsOpen (enlarge U : Set (CofiniteLayer X Y)) := by
    apply (ho _).mpr
    rintro (x | y) hx
    · obtain ⟨n, hn⟩ := hu x (by simpa [enlarge] using hx)
      refine ⟨n, ?_⟩
      rintro (z | w) hz
      · exact .inl ⟨z, hn hz, rfl⟩
      exact .inr (mem_range_self _)
    obtain ⟨n, hn⟩ := (ho _).mp (open_enlarge isOpen_empty) (fresh y)
      (.inr (mem_range_self y))
    exact ⟨n, hn.trans (union_subset_union_left _ (image_mono (empty_subset U)))⟩
  simpa only [trace_enlarge] using h.1

private def extendWeak (B : X → ℕ → Set X) : CofiniteLayer X ℕ → ℕ →
    Set (CofiniteLayer X ℕ)
  | old x, n => old '' B x n ∪ tail n
  | fresh i, n => {fresh i} ∪ tail n

/-- A countably infinite cofinite layer preserves and reflects weak first countability. -/
theorem weak_iff : RadialMore.Weak (CofiniteLayer X ℕ) ↔ RadialMore.Weak X := by
  refine ⟨weak_old, fun h ↦ ?_⟩
  obtain ⟨B, hb, ha, ho⟩ := h.out
  have ht : Antitone (tail (X := X)) := fun _ _ he ↦ image_mono (Ici_subset_Ici.mpr he)
  refine ⟨extendWeak B, ?_, ?_, ?_⟩
  · rintro (x | i) n
    · exact .inl (mem_image_of_mem _ (hb x n))
    exact .inl rfl
  · rintro (x | i) n m he
    · exact union_subset_union (image_mono (ha x he)) (ht he)
    exact union_subset_union subset_rfl (ht he)
  intro U
  constructor
  · intro hu z hz
    obtain ⟨m, hm⟩ := tail_iff.mp (misses_finite hu ⟨z, hz⟩)
    cases z with
    | old x =>
      obtain ⟨n, hn⟩ := (ho _).mp hu.1 x hz
      exact ⟨max n m, union_subset (image_subset_iff.mpr ((ha x (le_max_left n m)).trans hn))
        ((ht (le_max_right n m)).trans hm)⟩
    | fresh i => exact ⟨m, union_subset (singleton_subset_iff.mpr hz) hm⟩
  intro hu
  refine ⟨(ho _).mpr fun x hx ↦ ?_, or_iff_not_imp_left.mpr fun he ↦ tail_iff.mpr ?_⟩
  · obtain ⟨n, hn⟩ := hu (old x) hx
    exact ⟨n, fun _ hy ↦ hn (.inl (mem_image_of_mem _ hy))⟩
  obtain ⟨z, hz⟩ := ne_empty_iff_nonempty.mp he
  obtain ⟨n, hn⟩ := hu z hz
  exact ⟨n, fun _ hy ↦ hn (by cases z <;> exact .inr hy)⟩

/-- Strong Fréchet selection is unchanged by a cofinite layer of any cardinality. -/
theorem stronglyFrechetUrysohn_iff {Y : Type*} :
    StronglyFrechetUrysohn (CofiniteLayer X Y) ↔ StronglyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing closed_old.isInducing, fun h A z ha hz ↦ ?_⟩
  by_cases hi : ∀ n, (fresh ⁻¹' A n).Infinite
  · obtain ⟨f, hf, hm⟩ := exists_injective_mem_of_infinite (A := fun n ↦ fresh ⁻¹' A n) hi
    exact ⟨_, hm, tendsto_fresh hf z⟩
  obtain ⟨m, hm⟩ := not_forall.mp hi
  have hfin := not_infinite.mp hm
  have hc (n) : z ∈ old '' closure (old ⁻¹' A n) ∪ fresh '' (fresh ⁻¹' A n) := by
    let F := fresh ⁻¹' A (max n m)
    have hf : F.Finite := hfin.subset (preimage_mono (ha (le_max_right n m)))
    have hclosed : IsClosed (fresh '' F : Set (CofiniteLayer X Y)) := by
      rw [image_eq_iUnion]
      exact hf.isClosed_biUnion fun y _ ↦ isClosed_fresh y
    have hsub : A (max n m) ⊆ old '' (old ⁻¹' A n) ∪ fresh '' F := by
      rintro (x | y) hx
      · exact Or.inl ⟨x, ha (le_max_left n m) hx, rfl⟩
      exact Or.inr ⟨y, hx, rfl⟩
    have ht := closure_mono hsub (hz (max n m))
    rw [closure_union, closed_old.closure_image_eq, hclosed.closure_eq] at ht
    exact ht.imp_right fun he ↦ image_mono (preimage_mono (ha (le_max_left n m))) he
  cases z with
  | old x =>
    obtain ⟨u, hu, ht⟩ := h (fun n ↦ old ⁻¹' A n) x (fun _ _ he ↦ preimage_mono (ha he))
      (fun n ↦ by simpa using hc n)
    exact ⟨_, hu, (closed_old.continuous.tendsto x).comp ht⟩
  | fresh y => exact ⟨_, fun n ↦ by simpa using hc n, tendsto_const_nhds⟩

end TopologyByExample.CofiniteLayer
