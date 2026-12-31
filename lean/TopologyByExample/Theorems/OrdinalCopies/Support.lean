/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Countable supports for the forcing of ordinal copies

This is a version of the forcing of Dow and his coauthors for producing
copies of the first uncountable ordinal. A countable set of codes plays
the role of the trace of an elementary submodel. Its closure requirements
encode just the finite choices needed when amalgamating conditions.

Rather than requiring small character in each trace, we can ask only
that at most ℵ₁ neighbourhoods identify the value of a given map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

/-- A family of tests separating one point of the closed set `T`
up to a relation `R`. -/
def Tests {Y : Type*} [TopologicalSpace Y] (R : Y → Y → Prop) (T : Set Y) : Prop :=
  ∃ y ∈ T, ∃ U : OmegaOne → Set Y, (∀ i, IsOpen (U i) ∧ y ∈ U i) ∧
    ∀ z ∈ T, (∀ i, z ∈ closure (U i)) → R y z

/-- The combinatorial data for the ordinal-copy forcing. The motivating
family consists of sets whose countable closures belong to a maximal
centred family of countably closed sets. -/
structure Guide (Y : Type) [TopologicalSpace Y] where
  /-- The large subsets. -/
  large : Set (Set Y)
  /-- Countable samples for finite subfamilies. -/
  pick : Set (Set Y) → Set Y
  /-- The samples are countable. -/
  count_pick : ∀ C, C.Finite → C ⊆ large → (pick C).Countable
  /-- A common point of the sampled closures. -/
  sample : ∀ C, C.Finite → C ⊆ large → ∃ y, ∀ A ∈ C, y ∈ closure (A ∩ pick C)
  /-- A large witness associated to a set. -/
  test : Set Y → Set Y
  /-- Each witness is large. -/
  test_mem : ∀ A, test A ∈ large
  /-- A large set witnesses itself. -/
  test_eq : ∀ A ∈ large, test A = A
  /-- If the set is small, its witness avoids it even after countable closure. -/
  misses : ∀ A ∉ large, ∀ s ⊆ test A, s.Countable → Disjoint A (closure s)
  /-- A large set missing a neighbourhood of each given point. -/
  away : Y → Set Y
  /-- The sets that miss a neighbourhood are large. -/
  away_mem : ∀ y, away y ∈ large
  /-- Each point has a neighbourhood missing its assigned set. -/
  away_miss : ∀ y, y ∉ closure (away y)
  /-- A large set combining a finite list of constraints. -/
  merge : Set (Set Y) → Set Y
  /-- The combination stays large. -/
  merge_mem : ∀ C, C.Finite → C ⊆ large → merge C ∈ large
  /-- Further points to be recorded at each member of a countable closure. -/
  fill : Set Y → Y → Set Y
  /-- Each such list of points is countable. -/
  fill_count : ∀ A y, (fill A y).Countable
  /-- The eventual conclusion required of a cluster point. -/
  rel : Y → Y → Prop
  /-- The tests are available in each nonempty closed trace. -/
  tests : [CountablyCompactSpace Y] → ∀ S : Set Y, S.Countable → ∀ B ⊆ large,
    B.Countable → B.Nonempty →
    (∀ C ⊆ B, C.Finite → pick C ⊆ S ∧ merge C ∈ B) →
    (∀ A ∈ B, ∀ y ∈ S, fill A y ⊆ S) → Tests rel (⋂ A ∈ B, closure (A ∩ S))

namespace Guide

variable {Y : Type} [TopologicalSpace Y] (D : Guide Y)

/-- Finite tuples attainable by recursively choosing from large sets. -/
def good : ℕ → Set (List Y) → Prop
  | 0, T => [] ∈ T
  | n + 1, T => {y | good n {t | y :: t ∈ T}} ∈ D.large

/-- Codes for the countably many objects needed by a support. -/
inductive Token (Y : Type)
  /-- A point. -/
  | pt (y : Y)
  /-- A set of points. -/
  | set (A : Set Y)
  /-- A set of tuples. -/
  | tree (T : Set (List Y))
  /-- An ordinal below the first uncountable ordinal. -/
  | rank (α : OmegaOne)
  /-- An enumeration of a support. -/
  | model (e : ℕ → Token Y)

open Token

/-- Additional tokens required by the tokens in `s`. -/
def baseRules (s : Set (Token Y)) : Set (Token Y) :=
  {set (D.test ∅)} ∪ (⋃ e ∈ model ⁻¹' s, range e) ∪
  (⋃ y ∈ pt ⁻¹' s, {set (D.away y)}) ∪
  (⋃ T ∈ tree ⁻¹' s, ((⋃ y ∈ pt ⁻¹' s, {tree {t | y :: t ∈ T}}) ∪
    range fun n ↦ set (D.test {y | D.good n {t | y :: t ∈ T}}))) ∪
  ⋃ C ∈ {C : Set (Set Y) | C.Finite ∧ C ⊆ D.large ∧ C ⊆ set ⁻¹' s}, pt '' D.pick C

theorem baseRules_countable {s : Set (Token Y)} (hs : s.Countable) : (D.baseRules s).Countable := by
  have hp := hs.preimage (show Function.Injective (@pt Y) from fun _ _ ↦ pt.inj)
  have hm := hs.preimage (show Function.Injective (@model Y) from fun _ _ ↦ model.inj)
  have ht := hs.preimage (show Function.Injective (@tree Y) from fun _ _ ↦ tree.inj)
  have ha := hs.preimage (show Function.Injective (@set Y) from fun _ _ ↦ set.inj)
  refine ((((countable_singleton _).union (hm.biUnion fun e _ ↦ countable_range e)).union
    (hp.biUnion fun _ _ ↦ countable_singleton _)).union (ht.biUnion fun _ _ ↦
      (hp.biUnion fun _ _ ↦ countable_singleton _).union (countable_range _))).union ?_
  have hc : {C : Set (Set Y) | C.Finite ∧ C ⊆ D.large ∧ C ⊆ set ⁻¹' s}.Countable := by
    apply (countable_ofPred_finite_subset ha).mono
    exact fun _ h ↦ ⟨h.1, h.2.2⟩
  exact hc.biUnion fun C h ↦ (D.count_pick C h.1 h.2.1).image pt

/-- Rules recording the combinations and witnesses needed for countable traces. -/
def rules (s : Set (Token Y)) : Set (Token Y) :=
  D.baseRules s ∪
  (⋃ C ∈ {C : Set (Set Y) | C.Finite ∧ C ⊆ set ⁻¹' s}, {set (D.merge C)}) ∪
  (⋃ A ∈ set ⁻¹' s, ⋃ y ∈ pt ⁻¹' s, pt '' D.fill A y)

theorem rules_countable {s : Set (Token Y)} (hs : s.Countable) : (D.rules s).Countable := by
  have hp := hs.preimage (show Function.Injective (@pt Y) from fun _ _ ↦ pt.inj)
  have ha := hs.preimage (show Function.Injective (@set Y) from fun _ _ ↦ set.inj)
  exact ((D.baseRules_countable hs).union
    ((countable_ofPred_finite_subset ha).biUnion fun _ _ ↦ countable_singleton _)).union
    (ha.biUnion fun A _ ↦ hp.biUnion fun y _ ↦ (D.fill_count A y).image pt)

/-- A countable support closed under the finitary rules. -/
structure Support where
  /-- The tokens in the support. -/
  val : Set (Token Y)
  /-- The set of tokens is countable. -/
  count : val.Countable
  /-- The support contains the consequences of any finite part. -/
  closed : ∀ s ⊆ val, s.Finite → D.rules s ⊆ val

variable {D}

namespace Support

variable (M : D.Support)

theorem basic_closed (s : Set (Token Y)) (h : s ⊆ M.val) (hf : s.Finite) :
    D.baseRules s ⊆ M.val :=
  fun _ ht ↦ M.closed _ h hf (Or.inl (Or.inl ht))

theorem test_mem : set (D.test ∅) ∈ M.val :=
  M.basic_closed ∅ (empty_subset _) finite_empty (by simp [baseRules])

theorem model_mem {e : ℕ → Token Y} (he : model e ∈ M.val) : range e ⊆ M.val := by
  refine Subset.trans ?_ (M.basic_closed {model e}
    (singleton_subset_iff.mpr he) (finite_singleton _))
  exact fun _ h ↦ Or.inl (Or.inl (Or.inl (Or.inr (mem_iUnion₂.mpr ⟨e, rfl, h⟩))))

theorem away_mem {y : Y} (hy : pt y ∈ M.val) : set (D.away y) ∈ M.val := by
  refine M.basic_closed {pt y} (singleton_subset_iff.mpr hy) (finite_singleton _) ?_
  exact Or.inl (Or.inl (Or.inr (mem_iUnion₂.mpr ⟨y, rfl, rfl⟩)))

theorem tree_mem {T : Set (List Y)} {y : Y} (h : tree T ∈ M.val) (hy : pt y ∈ M.val) :
    tree {t | y :: t ∈ T} ∈ M.val := by
  refine M.basic_closed {tree T, pt y} (insert_subset h (singleton_subset_iff.mpr hy))
    ((finite_singleton _).insert _) ?_
  exact Or.inl (Or.inr (mem_iUnion₂.mpr ⟨T, mem_insert _ _,
    Or.inl (mem_iUnion₂.mpr ⟨y, mem_insert_of_mem _ rfl, rfl⟩)⟩))

theorem good_mem {T : Set (List Y)} (h : tree T ∈ M.val) (n : ℕ) :
    set (D.test {y | D.good n {t | y :: t ∈ T}}) ∈ M.val := by
  refine M.basic_closed {tree T} (singleton_subset_iff.mpr h) (finite_singleton _) ?_
  exact Or.inl (Or.inr (mem_iUnion₂.mpr ⟨T, rfl, Or.inr (mem_range_self n)⟩))

/-- The points recorded in the support. -/
def pts := pt ⁻¹' M.val

theorem pts_count : M.pts.Countable :=
  M.count.preimage (show Function.Injective (@pt Y) from fun _ _ ↦ pt.inj)

/-- The large sets recorded in the support. -/
def tests := D.large ∩ (set ⁻¹' M.val)

theorem tests_count : M.tests.Countable :=
  (M.count.preimage (show Function.Injective (@set Y) from fun _ _ ↦ set.inj)).mono
    inter_subset_right

theorem pick_mem {C : Set (Set Y)} (hc : C.Finite) (hs : C ⊆ M.tests) : D.pick C ⊆ M.pts := by
  refine fun y hy ↦ M.basic_closed (set '' C)
    (image_subset_iff.mpr fun _ h ↦ (hs h).2) (hc.image _) ?_
  exact Or.inr (mem_iUnion₂.mpr ⟨C, ⟨hc, fun _ h ↦ (hs h).1, subset_preimage_image _ _⟩,
    mem_image_of_mem pt hy⟩)

/-- The trace of the support. -/
def trace := ⋂ A ∈ M.tests, closure (A ∩ M.pts)

theorem merge_mem {C : Set (Set Y)} (hc : C.Finite) (hs : C ⊆ M.tests) :
    D.merge C ∈ M.tests := by
  refine ⟨D.merge_mem _ hc (hs.trans inter_subset_left), ?_⟩
  refine M.closed (set '' C) (image_subset_iff.mpr fun _ h ↦ (hs h).2) (hc.image _) ?_
  exact Or.inl (Or.inr (mem_iUnion₂.mpr ⟨C, ⟨hc, subset_preimage_image _ _⟩, rfl⟩))

theorem fill_mem {A : Set Y} (ha : A ∈ M.tests) {y : Y} (hy : y ∈ M.pts) :
    D.fill A y ⊆ M.pts := by
  intro z hz
  refine M.closed {set A, pt y} (insert_subset ha.2 (singleton_subset_iff.mpr hy))
    ((finite_singleton _).insert _) ?_
  exact Or.inr (mem_iUnion₂.mpr ⟨A, mem_insert _ _,
    mem_iUnion₂.mpr ⟨y, mem_insert_of_mem _ rfl, mem_image_of_mem pt hz⟩⟩)

variable [CountablyCompactSpace Y]

theorem has_tests : Tests D.rel M.trace :=
  D.tests M.pts M.pts_count M.tests inter_subset_left M.tests_count
    ⟨D.test ∅, D.test_mem _, M.test_mem⟩
    (fun _ hs hf ↦ ⟨M.pick_mem hf hs, M.merge_mem hf hs⟩) fun _ ha _ hy ↦ M.fill_mem ha hy

/-- A point in the trace with a small family of tests. -/
def point := M.has_tests.choose

theorem point_mem : M.point ∈ M.trace :=
  M.has_tests.choose_spec.1

/-- The chosen family of neighbourhoods at the marked point. -/
def basis : OmegaOne → Set Y :=
  M.has_tests.choose_spec.2.choose

theorem basis_spec : (∀ i, IsOpen (M.basis i) ∧ M.point ∈ M.basis i) ∧
    ∀ z ∈ M.trace, (∀ i, z ∈ closure (M.basis i)) → D.rel M.point z :=
  M.has_tests.choose_spec.2.choose_spec

theorem large_of_good {T : Set (List Y)} (ht : tree T ∈ M.val) (n : ℕ)
    (h : D.good n {t | M.point :: t ∈ T}) : D.good (n + 1) T := by
  let A := {y | D.good n {t | y :: t ∈ T}}
  change A ∈ D.large
  by_contra ha
  exact disjoint_left.mp (D.misses A ha _ inter_subset_left
    (M.pts_count.mono inter_subset_right)) h
    (mem_iInter₂.mp M.point_mem _ ⟨D.test_mem A, M.good_mem ht n⟩)

theorem choose_good {T : Set (List Y)} (ht : tree T ∈ M.val) (n : ℕ) (h : D.good (n + 1) T)
    {V : Set Y} (hv : IsOpen V) (hm : M.point ∈ V) :
    ∃ y ∈ M.pts, y ∈ V ∧ D.good n {t | y :: t ∈ T} := by
  let A := {y | D.good n {t | y :: t ∈ T}}
  have he : set A ∈ M.val := (D.test_eq A h) ▸ M.good_mem ht n
  have hh := mem_iInter₂.mp M.point_mem A ⟨h, he⟩
  obtain ⟨y, hy, h₁, h₂⟩ := mem_closure_iff.mp hh V hv hm
  exact ⟨y, h₂, hy, h₁⟩

end Support

end Guide

end TopologyByExample.OrdinalCopies
