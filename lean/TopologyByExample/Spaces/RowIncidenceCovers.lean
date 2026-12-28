/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RowIncidenceBasic
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Refinements for incidence spaces of rows

Finite requirements at the feet classify point-finite refinements,
point-countable refinements and sequences attaining finite order at
each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RowIncidence

variable {I D : Type}

/-- Rows where a given test contains all the chosen entries. -/
def support (f : I → Set D) (t : Set (I × D)) : Set I :=
  {i | segment i (f i) ⊆ t}

theorem support_antitone {f g : I → Set D} (h : f ≤ g) (t : Set (I × D)) :
    support g t ⊆ support f t :=
  fun i hi ↦ (image_mono (h i)).trans hi

namespace Family

open Point

variable (P : Family I D)

/-- Every open set containing the empty test contains all tests. -/
theorem core_subset {U : Set (Point P)} (ho : IsOpen U) (h : test ⟨∅, P.empty⟩ ∈ U) :
    P.cone ∅ ⊆ U := by
  obtain ⟨s, _, hs, hu⟩ := ho.2 _ h
  exact (P.cone_antitone hs).trans hu

/-- The tests are dense and belong to one member of every open cover. -/
theorem weaklyLindelof : WeaklyLindelofSpace (Point P) := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, he⟩ := Refinements.member hc (test ⟨∅, P.empty⟩)
  refine ⟨{V}, singleton_subset_iff.mpr hv, countable_singleton _, ?_⟩
  rw [sUnion_singleton]
  intro x
  have ht : test (P.lift x) ∈ V := P.core_subset (ho V hv) he (empty_subset _)
  exact closure_mono (singleton_subset_iff.mpr ht) (P.spec_test_iff.mpr subset_rfl)

/-- The open cover obtained from a finite selection of columns in each row. -/
def cover (f : I → Set D) : Set (Set (Point P)) :=
  insert (P.cone ∅) (range fun i ↦ P.branch i (f i))

theorem cover_open {f : I → Set D} (hf : ∀ i, (f i).Finite) :
    ∀ V ∈ P.cover f, IsOpen V :=
  forall_mem_insert.mpr ⟨P.open_cone finite_empty, forall_mem_range.mpr fun i ↦
    P.open_branch i (hf i)⟩

theorem cover_eq (f : I → Set D) : ⋃₀ P.cover f = univ := by
  apply eq_univ_of_forall
  rintro (i | t)
  · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self i), Or.inl rfl⟩
  · exact mem_sUnion.mpr ⟨_, Or.inl rfl, empty_subset _⟩

theorem refining {U : Set (Set (Point P))} (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ f : I → Set D, (∀ i, (f i).Finite) ∧
      ∀ g ≥ f, (∀ i, (g i).Finite) → OpenRefinement U (P.cover g) := by
  obtain ⟨V, hv, he⟩ := Refinements.member hc (test ⟨∅, P.empty⟩)
  choose W hw hi using fun i ↦ Refinements.member hc (foot i)
  choose f hf hs using fun i ↦ (ho _ (hw i)).1 i (hi i)
  refine ⟨f, hf, fun g h hfin ↦ ⟨P.cover_open hfin, P.cover_eq g, ?_⟩⟩
  rintro _ (rfl | ⟨i, rfl⟩)
  · exact ⟨V, hv, P.core_subset (ho _ hv) he⟩
  exact ⟨_, hw i, (P.branch_antitone i (h i)).trans (hs i)⟩

theorem cover_order (f : I → Set D) (t : P.Test) :
    {V ∈ P.cover f | test t ∈ V} ⊆
      insert (P.cone ∅) ((fun i ↦ P.branch i (f i)) '' support f t.val) := by
  rintro _ ⟨rfl | ⟨i, rfl⟩, h⟩
  · exact Or.inl rfl
  exact Or.inr ⟨i, P.test_mem_branch.mp h, rfl⟩

theorem cover_foot (f : I → Set D) (i : I) :
    {V ∈ P.cover f | foot i ∈ V}.Finite := by
  apply (finite_singleton (P.branch i (f i))).subset
  rintro _ ⟨rfl | ⟨j, rfl⟩, h⟩
  · exact False.elim h
  · obtain rfl := P.foot_mem_branch.mp h
    rfl

private theorem selected {V : Set (Set (Point P))}
    (h : OpenRefinement (P.cover (fun _ ↦ ∅)) V) :
    ∃ (f : I → Set D) (W : I → Set (Point P)),
      (∀ i, (f i).Finite) ∧ Function.Injective W ∧
      ∀ i, W i ∈ V ∧ P.branch i (f i) ⊆ W i := by
  choose W hw hi using fun i ↦ Refinements.member h.cover (foot i)
  choose f hf hs using fun i ↦ (h.isOpen _ (hw i)).1 i (hi i)
  refine ⟨f, W, hf, ?_, fun i ↦ ⟨hw i, hs i⟩⟩
  intro i j he
  obtain ⟨_, (rfl | ⟨k, rfl⟩), hsub⟩ := h.refines _ (hw i)
  · exact False.elim (hsub (hi i))
  exact (P.foot_mem_branch.mp (hsub (hi i))).trans
    (P.foot_mem_branch.mp (hsub (show foot j ∈ W i by rw [he]; exact hi j))).symm

/-- The point-countable refinement criterion for row incidence spaces. -/
theorem metaLindelof_iff : MetaLindelofSpace (Point P) ↔
    ∃ f : I → Set D, (∀ i, (f i).Finite) ∧ ∀ t, P.valid t → (support f t).Countable := by
  constructor
  · intro h
    obtain ⟨V, hv, hcount⟩ := h.refineCover _ (P.cover_open fun _ ↦ finite_empty) (P.cover_eq _)
    obtain ⟨f, W, hf, hi, hw⟩ := P.selected (hv 0)
    refine ⟨f, hf, fun t ht ↦ ((hcount (test ⟨t, ht⟩)).preimage hi).mono ?_⟩
    exact fun i h ↦ ⟨(hw i).1, (hw i).2 (P.test_mem_branch.mpr h)⟩
  rintro ⟨f, hf, hcount⟩
  constructor
  intro U ho hc
  obtain ⟨g, hg, hr⟩ := P.refining ho hc
  let k (i) := f i ∪ g i
  have hh := hr k (fun _ ↦ subset_union_right) fun i ↦ (hf i).union (hg i)
  refine ⟨fun _ ↦ P.cover k, fun _ ↦ hh, ?_⟩
  rintro (i | t)
  · exact (P.cover_foot k i).countable
  have ht : (support k t.val).Countable :=
    (hcount _ t.property).mono (support_antitone (fun _ ↦ subset_union_left) _)
  exact ((ht.image _).insert _).mono (P.cover_order k t)

private theorem finite_at_test {f : I → Set D} {t : P.Test}
    (h : (support f t.val).Finite) :
    {V ∈ P.cover f | test t ∈ V}.Finite :=
  ((h.image _).insert _).subset (P.cover_order f t)

/-- The point-finite refinement criterion for row incidence spaces. -/
theorem metacompact_iff : MetacompactSpace (Point P) ↔
    ∃ f : I → Set D, (∀ i, (f i).Finite) ∧ ∀ t, P.valid t → (support f t).Finite := by
  constructor
  · intro h
    obtain ⟨V, ho, hc, hfin, hr⟩ :=
      h.pointFinite_refinement _ (P.cover_open fun _ ↦ finite_empty) (P.cover_eq _)
    obtain ⟨f, W, hf, hi, hw⟩ := P.selected ⟨ho, hc, hr⟩
    refine ⟨f, hf, fun t ht ↦ ?_⟩
    have h : {v ∈ V | test (P := P) ⟨t, ht⟩ ∈ v}.Finite :=
      ((hfin (test ⟨t, ht⟩)).image Subtype.val).subset fun v h ↦ ⟨⟨v, h.1⟩, h.2, rfl⟩
    exact (h.preimage hi.injOn).subset fun i h ↦ ⟨(hw i).1, (hw i).2 (P.test_mem_branch.mpr h)⟩
  rintro ⟨f, hf, hfin⟩
  constructor
  intro U ho hc
  obtain ⟨g, hg, hr⟩ := P.refining ho hc
  let k (i) := f i ∪ g i
  have hh := hr k (fun _ ↦ subset_union_right) fun i ↦ (hf i).union (hg i)
  refine ⟨_, hh.isOpen, hh.cover, fun x ↦ ?_, hh.refines⟩
  have h : {V ∈ P.cover k | x ∈ V}.Finite := by
    cases x with
    | foot i => exact P.cover_foot k i
    | test t =>
      exact P.finite_at_test ((hfin _ t.property).subset
        (support_antitone (fun _ ↦ subset_union_left) _))
  exact (h.preimage Subtype.val_injective.injOn).subset fun V h ↦ ⟨V.property, h⟩

/-- Submetacompactness is equivalent to a sequence of finite selections
for which each test detects only finitely many rows at some stage. -/
theorem submetacompact_iff : SubmetacompactSpace (Point P) ↔
    ∃ f : ℕ → I → Set D, (∀ n i, (f n i).Finite) ∧
      ∀ t, P.valid t → ∃ n, (support (f n) t).Finite := by
  constructor
  · intro h
    obtain ⟨V, hv, hfin⟩ := h.refineCover _ (P.cover_open fun _ ↦ finite_empty) (P.cover_eq _)
    choose f W hf hi hw using fun n ↦ P.selected (hv n)
    refine ⟨f, hf, fun t ht ↦ ?_⟩
    obtain ⟨n, hn⟩ := hfin (test ⟨t, ht⟩)
    exact ⟨n, (hn.preimage (hi n).injOn).subset fun i h ↦
      ⟨(hw n i).1, (hw n i).2 (P.test_mem_branch.mpr h)⟩⟩
  rintro ⟨f, hf, hfin⟩
  constructor
  intro U ho hc
  obtain ⟨g, hg, hr⟩ := P.refining ho hc
  let k n i := f n i ∪ g i
  refine ⟨fun n ↦ P.cover (k n), fun n ↦ hr _ (fun _ ↦ subset_union_right)
    (fun i ↦ (hf n i).union (hg i)), ?_⟩
  rintro (i | t)
  · exact ⟨0, P.cover_foot _ _⟩
  obtain ⟨n, hn⟩ := hfin _ t.property
  exact ⟨n, P.finite_at_test (hn.subset (support_antitone (fun _ ↦ subset_union_left) _))⟩

/-- A combined statement of the refinement criteria. -/
theorem coverings :
    WeaklyLindelofSpace (Point P) ∧
      (MetaLindelofSpace (Point P) ↔
        ∃ f : I → Set D, (∀ i, (f i).Finite) ∧ ∀ t, P.valid t → (support f t).Countable) ∧
      (MetacompactSpace (Point P) ↔
        ∃ f : I → Set D, (∀ i, (f i).Finite) ∧ ∀ t, P.valid t → (support f t).Finite) ∧
      (SubmetacompactSpace (Point P) ↔
        ∃ f : ℕ → I → Set D, (∀ n i, (f n i).Finite) ∧
          ∀ t, P.valid t → ∃ n, (support (f n) t).Finite) :=
  ⟨P.weaklyLindelof, P.metaLindelof_iff, P.metacompact_iff, P.submetacompact_iff⟩

end Family

end TopologyByExample.RowIncidence
