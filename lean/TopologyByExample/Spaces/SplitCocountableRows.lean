/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.Cocardinal

/-!
# Two limit points on uncountable discrete rows

As in the split Arens–Fort space, the two limit points together have
countable outer character. One point allows countably many exceptions
per row and fails countable tightness, even though a countable cover by
closed discrete sets gives a small diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SplitCocountableRows

/-- The underlying set, with one row for each natural number. -/
inductive Space
  /-- The point allowing countably many exceptions in late rows. -/
  | p
  /-- The point requiring whole late rows. -/
  | q
  /-- An isolated point in row n. -/
  | dot (n : ℕ) (t : ℝ)

open Space

instance : Nontrivial Space := ⟨p, q, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U :=
    (p ∈ U → ∀ᶠ i in atTop, ∀ᶠ t in cocountable, dot i t ∈ U) ∧
    (q ∈ U → ∀ᶠ i in atTop, ∀ t, dot i t ∈ U)
  isOpen_univ := ⟨fun _ ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial,
    fun _ ↦ Eventually.of_forall fun _ _ ↦ trivial⟩
  isOpen_inter _ _ h k := by
    refine ⟨fun hu ↦ ?_, fun hu ↦ ?_⟩
    · exact ((h.1 hu.1).and (k.1 hu.2)).mono fun _ hi ↦ hi.1.and hi.2
    exact ((h.2 hu.1).and (k.2 hu.2)).mono fun _ hi t ↦ ⟨hi.1 t, hi.2 t⟩
  isOpen_sUnion S h := by
    constructor
    · rintro ⟨U, hu, hp⟩
      exact ((h U hu).1 hp).mono fun _ hi ↦ hi.mono fun _ ht ↦ subset_sUnion_of_mem hu ht
    rintro ⟨U, hu, hq⟩
    exact ((h U hu).2 hq).mono fun _ hi t ↦ subset_sUnion_of_mem hu (hi t)

private theorem open_of_rows {U : Set Space} (h : ∀ᶠ i in atTop, ∀ t, dot i t ∈ U) :
    IsOpen U :=
  ⟨fun _ ↦ h.mono fun _ hi ↦ Eventually.of_forall hi, fun _ ↦ h⟩

private theorem open_dot (i : ℕ) (t : ℝ) : IsOpen ({dot i t} : Set Space) :=
  ⟨by rintro (_ : p = dot i t); contradiction, by rintro (_ : q = dot i t); contradiction⟩

private theorem in_row {U : Set Space} {i : ℕ} (h : ∀ᶠ t in cocountable, dot i t ∈ U) :
    ∃ t, dot i t ∈ U := by
  by_contra! hn
  exact not_countable_univ (α := ℝ) ((mem_cocountable.mp h).mono fun t _ ↦ hn t)

/-- The rows and two singleton sets form a countable closed discrete cover. -/
theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace Space := by
  let A : ℕ → Set Space
    | 0 => {p}
    | 1 => {q}
    | i + 2 => range (dot i)
  refine ⟨A, eq_univ_of_forall ?_, ?_⟩
  · rintro (_ | _ | ⟨i, t⟩)
    · exact mem_iUnion.mpr ⟨0, rfl⟩
    · exact mem_iUnion.mpr ⟨1, rfl⟩
    exact mem_iUnion.mpr ⟨i + 2, mem_range_self _⟩
  rintro (_ | _ | i)
  · exact ⟨isOpen_compl_iff.mp (open_of_rows (Eventually.of_forall fun _ _ h ↦ by cases h)),
      isDiscrete_iff_discreteTopology.mpr inferInstance⟩
  · exact ⟨isOpen_compl_iff.mp (open_of_rows (Eventually.of_forall fun _ _ h ↦ by cases h)),
      isDiscrete_iff_discreteTopology.mpr inferInstance⟩
  refine ⟨isOpen_compl_iff.mp (open_of_rows ?_), isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  · filter_upwards [eventually_gt_atTop i] with n hn t
    rintro ⟨s, he⟩
    exact hn.ne (dot.inj he).1
  rintro z ⟨t, rfl⟩
  exact ⟨_, open_dot i t, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self _))⟩

/-- Adjoining the full-row limit gives countable outer character. -/
theorem countableType : CountableTypeSpace Space := by
  intro K hk
  let L := insert q K
  let V (n : ℕ) := L ∪ ⋃ i ≥ n, range (dot i)
  have ho (n) : IsOpen (V n) :=
    open_of_rows ((eventually_ge_atTop n).mono fun i hi t ↦
      .inr (mem_iUnion₂.mpr ⟨i, hi, mem_range_self t⟩))
  have hb : (𝓝ˢ L).HasBasis (fun _ ↦ True) V := by
    refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
    · obtain ⟨U, hu, hl, hs⟩ := mem_nhdsSet_iff_exists.mp hw
      obtain ⟨n, hn⟩ := eventually_atTop.mp (hu.2 (hl (mem_insert q K)))
      exact ⟨n, trivial, union_subset (hl.trans hs)
        (iUnion₂_subset fun i hi ↦ range_subset_iff.mpr fun t ↦ hs (hn i hi t))⟩
    rintro ⟨n, -, hn⟩
    exact mem_of_superset ((ho n).mem_nhdsSet.mpr subset_union_left) hn
  exact ⟨L, subset_insert _ _, hk.insert q, hb.isCountablyGenerated⟩

/-- The limits have no disjoint open neighbourhoods. -/
theorem not_hausdorff : ¬T2Space Space := by
  intro h
  obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation (show p ≠ q by simp)
  obtain ⟨n, hn, hn'⟩ := ((hu.1 hp).and (hv.2 hq)).exists
  obtain ⟨t, ht⟩ := in_row hn
  exact Set.disjoint_left.mp hd ht (hn' t)

/-- A dense set must contain all the dots, making it open. -/
theorem submaximal : SubmaximalSpace Space := by
  intro D hd
  refine open_of_rows (Eventually.of_forall fun i t ↦ ?_)
  obtain ⟨x, hx, he⟩ := hd.inter_open_nonempty _ (open_dot i t) (singleton_nonempty _)
  exact (mem_singleton_iff.mp hx) ▸ he

private def dots : Set Space := ⋃ i, range (dot i)

private theorem dense_dots : Dense dots := by
  rintro (_ | _ | ⟨i, t⟩)
  · refine mem_closure_iff.mpr fun U hu hp ↦ ?_
    obtain ⟨n, hn⟩ := (hu.1 hp).exists
    obtain ⟨t, ht⟩ := in_row hn
    exact ⟨_, ht, mem_iUnion.mpr ⟨n, mem_range_self _⟩⟩
  · refine mem_closure_iff.mpr fun U hu hq ↦ ?_
    obtain ⟨n, hn⟩ := (hu.2 hq).exists
    exact ⟨_, hn 0, mem_iUnion.mpr ⟨n, mem_range_self _⟩⟩
  exact subset_closure (mem_iUnion.mpr ⟨i, mem_range_self t⟩)

/-- The isolated rows are dense. -/
theorem denseIsolated : DenseIsolatedPoints Space :=
  dense_dots.mono (iUnion_subset fun i ↦ range_subset_iff.mpr (open_dot i))

/-- The point with countable exceptions has uncountable tightness. -/
theorem not_countablyTight : ¬ CountablyTightSpace Space := by
  intro h
  obtain ⟨A, ha, hc, hp⟩ := h.out dots p (dense_dots p)
  have he : p ∉ A := by
    intro h
    obtain ⟨_, _, e⟩ := mem_iUnion.mp (ha h)
    cases e
  have ho : IsOpen (insert p (dots \ A)) := by
    constructor
    · intro _
      refine Eventually.of_forall fun i ↦ mem_cocountable.mpr ?_
      have hi : Function.Injective (dot i) := fun _ _ h ↦ (dot.inj h).2
      refine (hc.preimage hi).mono ?_
      intro t ht
      exact by_contra fun hn ↦ ht (.inr ⟨mem_iUnion.mpr ⟨i, mem_range_self _⟩, hn⟩)
    rintro (h | h)
    · cases h
    obtain ⟨_, _, e⟩ := mem_iUnion.mp h.1
    cases e
  obtain ⟨z, hz, hm⟩ := mem_closure_iff.mp hp _ ho (mem_insert _ _)
  exact hz.elim (fun h ↦ he (h ▸ hm)) fun h ↦ h.2 hm

end TopologyByExample.SplitCocountableRows
