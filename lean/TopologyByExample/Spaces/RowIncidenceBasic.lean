/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.QuasiSeparated

/-!
# Incidence spaces of rows and finite subsets

A test is an allowed subset of a rectangle. The allowed sets are closed
under taking subsets and include each whole row. Adjoin a point below
the test given by each whole row. A basic neighbourhood prescribes a
finite part of the row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RowIncidence

variable {I D : Type}

/-- The row labelled `i` in the rectangle with columns indexed by `D`. -/
def row (D : Type) (i : I) : Set (I × D) := {x | x.1 = i}

/-- The entries in row `i` with second coordinate in `s`. -/
def segment (i : I) (s : Set D) : Set (I × D) := Prod.mk i '' s

theorem segment_subset_row (i : I) (s : Set D) : segment i s ⊆ row D i := by
  rintro _ ⟨d, _, rfl⟩
  rfl

theorem segment_snd {i : I} {s : Set (I × D)} (h : s ⊆ row D i) :
    segment i (Prod.snd '' s) = s := by
  apply Subset.antisymm
  · rintro _ ⟨_, ⟨⟨j, d⟩, hj, rfl⟩, rfl⟩
    have he : j = i := h hj
    rwa [← he]
  · rintro ⟨j, d⟩ hj
    have he : j = i := h hj
    exact ⟨d, mem_image_of_mem Prod.snd hj, by rw [he]⟩

/-- A downward-closed family of tests containing the empty test and every row. -/
structure Family (I D : Type) where
  /-- Admissibility of a test. -/
  valid : Set (I × D) → Prop
  /-- Subsets of tests are tests. -/
  mono : ∀ {s t}, s ⊆ t → valid t → valid s
  /-- The empty test. -/
  empty : valid ∅
  /-- All entries of a single row form a test. -/
  row_valid : ∀ i, valid (row D i)

/-- The allowed tests. -/
abbrev Family.Test (P : Family I D) := {s // P.valid s}

/-- The tests together with one foot for each row. -/
inductive Point (P : Family I D)
  | foot (i : I)
  | test (t : P.Test)

open Point

namespace Family

variable (P : Family I D)

instance : Nonempty (Point P) := ⟨test ⟨∅, P.empty⟩⟩

instance [Nonempty I] : Nontrivial (Point P) :=
  ⟨foot (Classical.arbitrary I), test ⟨∅, P.empty⟩, by simp⟩

/-- Tests containing the entries prescribed by `s`. -/
def cone (s : Set (I × D)) : Set (Point P) := {x | match x with
  | foot _ => False
  | test t => s ⊆ t.val}

/-- A point at the foot of the row together with tests containing a prescribed
part of that row. -/
def branch (i : I) (s : Set D) : Set (Point P) :=
  insert (foot i) (P.cone (segment i s))

@[simp] theorem test_mem_cone {s : Set (I × D)} {t : P.Test} :
    test t ∈ P.cone s ↔ s ⊆ t.val := Iff.rfl

@[simp] theorem foot_notMem_cone (i : I) (s : Set (I × D)) :
    foot i ∉ P.cone s := id

@[simp] theorem foot_mem_branch {i j : I} {s : Set D} :
    foot i ∈ P.branch j s ↔ i = j := by
  simp [branch]

@[simp] theorem test_mem_branch {t : P.Test} {i : I} {s : Set D} :
    test t ∈ P.branch i s ↔ segment i s ⊆ t.val := by
  simp [branch]

theorem cone_antitone : Antitone P.cone := by
  intro s t h x hx
  cases x with
  | foot _ => exact False.elim hx
  | test _ => exact h.trans hx

theorem branch_antitone (i : I) : Antitone (P.branch i) :=
  fun _ _ h ↦ insert_subset_insert (P.cone_antitone (image_mono h))

instance : TopologicalSpace (Point P) where
  IsOpen U := (∀ i, foot i ∈ U → ∃ s : Set D, s.Finite ∧ P.branch i s ⊆ U) ∧
    ∀ t : P.Test, test t ∈ U →
      ∃ s : Set (I × D), s.Finite ∧ s ⊆ t.val ∧ P.cone s ⊆ U
  isOpen_univ := ⟨fun _ _ ↦ ⟨∅, finite_empty, subset_univ _⟩,
    fun _ _ ↦ ⟨∅, finite_empty, empty_subset _, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro i hi
      obtain ⟨s, hs, hsu⟩ := hu.1 i hi.1
      obtain ⟨t, ht, htv⟩ := hv.1 i hi.2
      exact ⟨s ∪ t, hs.union ht, subset_inter
        ((P.branch_antitone i subset_union_left).trans hsu)
        ((P.branch_antitone i subset_union_right).trans htv)⟩
    · intro t ht
      obtain ⟨s, hs, hst, hsu⟩ := hu.2 t ht.1
      obtain ⟨r, hr, hrt, hrv⟩ := hv.2 t ht.2
      exact ⟨s ∪ r, hs.union hr, union_subset hst hrt, subset_inter
        ((P.cone_antitone subset_union_left).trans hsu)
        ((P.cone_antitone subset_union_right).trans hrv)⟩
  isOpen_sUnion S h := by
    constructor
    · rintro i ⟨U, hu, hi⟩
      obtain ⟨s, hs, hsu⟩ := (h U hu).1 i hi
      exact ⟨s, hs, hsu.trans (subset_sUnion_of_mem hu)⟩
    · rintro t ⟨U, hu, ht⟩
      obtain ⟨s, hs, hst, hsu⟩ := (h U hu).2 t ht
      exact ⟨s, hs, hst, hsu.trans (subset_sUnion_of_mem hu)⟩

theorem open_cone {s : Set (I × D)} (hs : s.Finite) : IsOpen (P.cone s) :=
  ⟨fun _ h ↦ False.elim h, fun _ h ↦ ⟨s, hs, h, subset_rfl⟩⟩

theorem open_branch (i : I) {s : Set D} (hs : s.Finite) : IsOpen (P.branch i s) := by
  constructor
  · intro j hj
    obtain rfl := P.foot_mem_branch.mp hj
    exact ⟨s, hs, subset_rfl⟩
  · intro t ht
    exact ⟨segment i s, hs.image _, P.test_mem_branch.mp ht, subset_insert _ _⟩

/-- The least test above a point. -/
def lift : Point P → P.Test
  | foot i => ⟨row D i, P.row_valid i⟩
  | test t => t

theorem spec_test_iff {x : Point P} {t : P.Test} :
    SpecLE x (test t) ↔ (P.lift x).val ⊆ t.val := by
  rw [specLE_iff_forall_isOpen]
  cases x with
  | foot i =>
    constructor
    · rintro h ⟨j, d⟩ he
      have he' : j = i := he
      subst j
      exact P.test_mem_branch.mp (h _ (P.open_branch i (finite_singleton d))
        (Or.inl rfl)) ⟨d, rfl, rfl⟩
    · intro h U ho hi
      obtain ⟨s, _, hs⟩ := ho.1 i hi
      exact hs (P.test_mem_branch.mpr ((segment_subset_row _ _).trans h))
  | test u =>
    constructor
    · intro h a ha
      exact singleton_subset_iff.mp (h _ (P.open_cone (finite_singleton a))
        (singleton_subset_iff.mpr ha))
    · intro h U ho hu
      obtain ⟨s, _, hs, hsu⟩ := ho.2 u hu
      exact hsu (P.test_mem_cone.mpr (hs.trans h))

theorem spec_foot_iff {x : Point P} {i : I} : SpecLE x (foot i) ↔ x = foot i := by
  refine ⟨fun h ↦ ?_, fun e ↦ e ▸ specLE_refl _⟩
  cases x with
  | foot j =>
    have h' := specLE_iff_forall_isOpen.mp h _ (P.open_branch j finite_empty) (Or.inl rfl)
    exact congrArg foot (P.foot_mem_branch.mp h').symm
  | test t =>
    exact (P.foot_notMem_cone i ∅ (specLE_iff_forall_isOpen.mp h _
      (P.open_cone finite_empty) (empty_subset _))).elim

instance : T0Space (Point P) := by
  apply (t0Space_iff_inseparable _).mpr
  intro x y h
  rw [inseparable_iff_specializes_and] at h
  have hyx := specLE_iff_specializes.mpr h.1
  have hxy := specLE_iff_specializes.mpr h.2
  cases x with
  | foot i => exact (P.spec_foot_iff.mp hyx).symm
  | test t =>
    cases y with
    | foot i => exact P.spec_foot_iff.mp hxy
    | test u =>
      exact congrArg test (Subtype.ext (Subset.antisymm (P.spec_test_iff.mp hxy)
        (P.spec_test_iff.mp hyx)))

theorem compact_cone (s : Set (I × D)) : IsCompact (P.cone s) := by
  by_cases h : P.valid s
  · have he : saturation {test (P := P) ⟨s, h⟩} = P.cone s := by
      ext x
      rw [saturation_singleton_eq]
      cases x with
      | foot i => simp [P.spec_foot_iff]
      | test t => exact P.spec_test_iff
    exact he ▸ isCompact_saturation_singleton _
  · have he : P.cone s = ∅ := by
      apply eq_empty_of_forall_notMem
      rintro (i | t) hx
      · exact hx
      · exact h (P.mono hx t.property)
    rw [he]
    exact isCompact_empty

theorem compact_branch (i : I) (s : Set D) : IsCompact (P.branch i s) :=
  (P.compact_cone (segment i s)).insert _

private abbrev Index (I D : Type) :=
  {s : Set (I × D) // s.Finite} ⊕ (I × {s : Set D // s.Finite})

private def region : Index I D → Set (Point P)
  | .inl s => P.cone s.val
  | .inr (i, s) => P.branch i s.val

private theorem basis : IsTopologicalBasis (range P.region) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rw [forall_mem_range]
    rintro (s | ⟨i, s⟩)
    · exact P.open_cone s.property
    · exact P.open_branch i s.property
  · rintro (i | t) U h ho
    · obtain ⟨s, hs, hsu⟩ := ho.1 i h
      exact ⟨P.branch i s, ⟨.inr (i, ⟨s, hs⟩), rfl⟩, Or.inl rfl, hsu⟩
    · obtain ⟨s, hs, hst, hsu⟩ := ho.2 t h
      exact ⟨P.cone s, ⟨.inl ⟨s, hs⟩, rfl⟩, hst, hsu⟩

/-- The cones and basic neighbourhoods of the feet form a compact open basis. -/
theorem prespectral : PrespectralSpace (Point P) := by
  apply PrespectralSpace.of_isTopologicalBasis' P.basis
  rintro (s | ⟨i, s⟩)
  · exact P.compact_cone _
  · exact P.compact_branch _ _

private theorem compact_cone_inter (s t : Set (I × D)) :
    IsCompact (P.cone s ∩ P.cone t) := by
  have he : P.cone s ∩ P.cone t = P.cone (s ∪ t) := by
    ext x
    cases x <;> simp [union_subset_iff]
  rw [he]
  exact P.compact_cone _

private theorem compact_insert_inter {U V : Set (Point P)}
    (h : IsCompact (U ∩ V)) (x : Point P) : IsCompact (insert x U ∩ V) := by
  by_cases hx : x ∈ V
  · rw [insert_inter_of_mem hx]
    exact h.insert _
  rwa [insert_inter_of_notMem hx]

/-- Intersections of compact open subsets are compact. -/
theorem quasiSeparated : QuasiSeparatedSpace (Point P) := by
  have aux (s : Set (I × D)) (j) : IsCompact (P.region j ∩ P.cone s) := by
    cases j with
    | inl t => exact P.compact_cone_inter _ _
    | inr p => exact P.compact_insert_inter (P.compact_cone_inter _ _) (foot p.1)
  apply QuasiSeparatedSpace.of_isTopologicalBasis P.basis
  rintro j (s | ⟨i, t⟩)
  · exact aux _ _
  · rw [inter_comm]
    apply P.compact_insert_inter _ (foot i)
    rw [inter_comm]
    exact aux _ _

end Family

end TopologyByExample.RowIncidence
