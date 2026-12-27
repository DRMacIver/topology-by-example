/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnGap
public import TopologyByExample.Spaces.TwoSidedGapConstruction
public import TopologyByExample.Theorems.TinyBundle047

/-!
# Two-sided gap partitions of the regions below a scale

The first ω₁ terms of a bounding scale yield finite sections, and the
graphs themselves supply an infinite set of fresh points at each stage.
If the bounding number is ℵ₁, every infinite set with finite sections meets
one of the positive regions infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal
open scoped Ordinal

namespace TopologyByExample.ColumnGap

open CardinalCharacteristics

/-- A set with only finitely many nonempty sections, each finite, is finite. -/
theorem finite_of_sections {A : Set ℕ} (hf : ∀ n, (sectionAt A n).Finite)
    (h : ∀ᶠ n in atTop, ∀ m, Nat.pair n m ∉ A) : A.Finite := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp h
  apply ((finite_Iio N).biUnion (t := fun n ↦ Nat.pair n '' sectionAt A n)
    (fun n _ ↦ (hf n).image _)).subset
  intro k hk
  have hmem : Nat.pair (Nat.unpair k).1 (Nat.unpair k).2 ∈ A := by rwa [Nat.pair_unpair]
  have hlt : (Nat.unpair k).1 < N := lt_of_not_ge fun hle ↦ hn _ hle _ hmem
  exact mem_iUnion₂.mpr ⟨_, hlt, _, hmem, Nat.pair_unpair _⟩

/-- The first ω₁ terms of a bounding scale. -/
def initial (i : OmegaOne) : BoundingIndex :=
  Ordinal.ToType.mk ⟨OmegaOne.toOrd i, (OmegaOne.toOrd_lt_omega_one i).trans_le
    (by rw [← Cardinal.ord_aleph, Cardinal.ord_le_ord]; exact aleph_one_le_boundingNumber)⟩

/-- The initial segment respects ordinal order. -/
theorem initial_strictMono : StrictMono initial := fun _ _ h ↦
  Ordinal.ToType.mk.strictMono (OmegaOne.toOrd_lt_toOrd.mpr h)

/-- If the bounding number is ℵ₁ then the initial segment exhausts the scale. -/
theorem initial_surjective (hb : boundingNumber = ℵ₁) : Function.Surjective initial := by
  intro i
  obtain ⟨⟨a, ha⟩, rfl⟩ := Ordinal.ToType.mk.surjective i
  have ha' : a < ω₁ := by
    change a < boundingNumber.ord at ha
    rwa [hb, Cardinal.ord_aleph] at ha
  refine ⟨OmegaOne.mk ⟨a, ha'⟩, Ordinal.ToType.mk.injective.eq_iff.mpr ?_⟩
  exact Subtype.ext (OmegaOne.toOrd_mk _)

/-- The increasing functions used as heights. -/
def heights (i : OmegaOne) : ℕ → ℕ := exists_bounding_scale.choose (initial i)

/-- Heights increase along each term of the scale. -/
theorem heights_strictMono (i : OmegaOne) : StrictMono (heights i) :=
  exists_bounding_scale.choose_spec.1 _

/-- Later heights eventually strictly exceed earlier ones. -/
theorem heights_lt {i j : OmegaOne} (h : i < j) :
    ∀ᶠ n in atTop, heights i n < heights j n :=
  exists_bounding_scale.choose_spec.2.1 _ _ (initial_strictMono h)

/-- The full initial segment is unbounded if the bounding number is ℵ₁. -/
theorem heights_unbounded (hb : boundingNumber = ℵ₁) : IsUnbounded (range heights) := by
  change IsUnbounded (range (exists_bounding_scale.choose ∘ initial))
  rw [range_comp, (initial_surjective hb).range_eq, image_univ]
  exact exists_bounding_scale.choose_spec.2.2

/-- The region below and including the graph at ordinal i. -/
def region (i : OmegaOne) : Set ℕ := {k | (Nat.unpair k).2 ≤ heights i (Nat.unpair k).1}

/-- Membership of a given point of the array in the region. -/
theorem pair_mem_region {i : OmegaOne} {n m : ℕ} :
    Nat.pair n m ∈ region i ↔ m ≤ heights i n := by
  simp only [region, mem_ofPred_eq, Nat.unpair_pair]

/-- Every section of a region is finite. -/
theorem finite_section_region (i : OmegaOne) (n : ℕ) : (sectionAt (region i) n).Finite :=
  (finite_Iic (heights i n)).subset fun _ h ↦ pair_mem_region.mp h

/-- A two-sided gap partitioning all the regions exists unconditionally. -/
theorem exists_scale_partition :
    ∃ C : Data, (C.gap.layer false ⊥).Infinite ∧
      ∀ i, C.gap.layer false i ∪ C.gap.layer true i = region i := by
  have hi (f : ℕ → ℕ) : Function.Injective (fun n ↦ Nat.pair n (f n)) :=
    fun _ _ h ↦ (Nat.pair_eq_pair.mp h).1
  have hr (i : OmegaOne) : (region i)ᶜ.Infinite :=
    infinite_of_injective_forall_mem (hi fun n ↦ heights i n + 1)
      (fun _ h ↦ (Nat.lt_succ_self _).not_ge (pair_mem_region.mp h))
  have ho (i : OmegaOne) : ∃ O ⊆ region i, (region i \ O).Infinite ∧
      ∀ j < i, (region j \ O).Finite := by
    let O := {k | (Nat.unpair k).2 < heights i (Nat.unpair k).1}
    have he (n m : ℕ) : Nat.pair n m ∈ O ↔ m < heights i n := by
      simp only [O, mem_ofPred_eq, Nat.unpair_pair]
    refine ⟨O, fun k h ↦ (show (Nat.unpair k).2 < heights i (Nat.unpair k).1 from h).le,
      infinite_of_injective_forall_mem (hi (heights i))
      (fun n ↦ ⟨pair_mem_region.mpr le_rfl, fun h ↦ (lt_irrefl _ ((he n _).mp h))⟩), ?_⟩
    intro j hj
    refine finite_of_sections (fun n ↦ (finite_section_region j n).subset fun _ h ↦ h.1) ?_
    exact (heights_lt hj).mono fun n hn m h ↦ h.2 ((he n m).mpr
      ((pair_mem_region.mp h.1).trans_lt hn))
  obtain ⟨G, he, hu⟩ := TwoSidedGap.exists_prescribed_partition region hr ho
  refine ⟨⟨G, ?_⟩, he, hu⟩
  intro s a n
  apply (finite_section_region a n).subset
  intro m hm
  rw [← hu a]
  cases s
  · exact .inl hm
  exact .inr hm

/-- One fixed partition of the regions below the scale. -/
def scalePartition : Data := exists_scale_partition.choose

/-- Before clearing the two initial layers the first left layer is infinite. -/
theorem infinite_bottom : (scalePartition.gap.layer false ⊥).Infinite :=
  exists_scale_partition.choose_spec.1

namespace Data

variable (C : Data)

/-- The union of the paired layers agrees with the region at every positive index. -/
def Partitions : Prop :=
  ∀ i : OmegaOne, ⊥ < i → C.gap.layer false i ∪ C.gap.layer true i = region i

/-- Remove both initial layers. -/
def cleared : Data where
  gap := C.gap.cleared
  finite s i n := by
    change (sectionAt (if i = ⊥ then ∅ else C.gap.layer s i) n).Finite
    by_cases h : i = ⊥
    · rw [ite_eq_left h]
      exact finite_empty
    rw [ite_eq_right h]
    exact C.finite s i n

/-- Both bottom layers are empty after clearing. -/
theorem cleared_bottom (s : Bool) : C.cleared.gap.layer s ⊥ = ∅ := ite_eq_left rfl

/-- Clearing preserves the unions at positive ordinals. -/
theorem cleared_partitions (h : C.Partitions) : C.cleared.Partitions := by
  intro i hi
  change (if i = ⊥ then ∅ else C.gap.layer false i) ∪
    (if i = ⊥ then ∅ else C.gap.layer true i) = _
  rw [ite_eq_right hi.ne', ite_eq_right hi.ne', h i hi]

end Data

/-- The designated scale partition meets the condition at all positive indices. -/
theorem partitions_scale : scalePartition.Partitions :=
  fun i _ ↦ exists_scale_partition.choose_spec.2 i

/-- With bounding number ℵ₁ a point set with finite sections that misses
all positive regions modulo finite sets is finite. -/
theorem exists_infinite_inter_region (hb : boundingNumber = ℵ₁) {D : Set ℕ}
    (hi : D.Infinite) (hf : ∀ n, (sectionAt D n).Finite) :
    ∃ i : OmegaOne, ⊥ < i ∧ (D ∩ region i).Infinite := by
  by_contra! h
  have hcol (n : ℕ) : ∃ k ≥ n, ∃ m, Nat.pair k m ∈ D := by
    by_contra! he
    exact hi (finite_of_sections hf ((eventually_ge_atTop n).mono he))
  choose k hk r hr using hcol
  apply heights_unbounded hb
  refine ⟨r, ?_⟩
  rintro _ ⟨i, rfl⟩
  obtain ⟨j, hj⟩ := exists_gt i
  obtain ⟨M, hM⟩ := ((h j (bot_le.trans_lt hj)).image (fun p ↦ (Nat.unpair p).1)).bddAbove
  filter_upwards [eventually_gt_atTop M, heights_lt hj] with n hn hn'
  refine hn'.le.trans (((heights_strictMono j).monotone (hk n)).trans ?_)
  by_contra! hlt
  have hm := hM (mem_image_of_mem (fun p ↦ (Nat.unpair p).1)
    (show Nat.pair (k n) (r n) ∈ D ∩ region j from ⟨hr n, pair_mem_region.mpr hlt.le⟩))
  rw [Nat.unpair_pair] at hm
  exact hn.not_ge ((hk n).trans hm)

/-- For a partition with empty initial layers, bounding number ℵ₁ gives coverage. -/
theorem Data.covers_of_partitions (C : Data) (hp : C.Partitions)
    (he : ∀ s, C.gap.layer s ⊥ = ∅) (hb : boundingNumber = ℵ₁) : C.Covers := by
  intro D hi
  by_cases hf : ∃ n, (sectionAt D n).Infinite
  · exact .inl hf
  push Not at hf
  obtain ⟨i, hi', hh⟩ := exists_infinite_inter_region hb hi hf
  rw [← hp i hi', inter_union_distrib_left, infinite_union] at hh
  right
  rcases hh with h | h
  · exact ⟨false, i, by rwa [he, sdiff_empty]⟩
  exact ⟨true, i, by rwa [he, sdiff_empty]⟩

end TopologyByExample.ColumnGap
