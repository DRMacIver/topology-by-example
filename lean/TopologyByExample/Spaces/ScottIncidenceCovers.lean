/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottIncidenceBasic
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Covering properties of Scott incidence spaces

One open set covers the root and all points except the feet. Choose a threshold for
each foot. The order of this refinement is controlled exactly by the sets of labels
detected at each test. Increasing all thresholds together clears each test eventually.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ScottIncidence.Pattern

open Point

variable {I T : Type} [TopologicalSpace T] (P : Pattern I T)

/-- The open neighbourhood of the root in any cover is dense. -/
theorem weaklyLindelof : WeaklyLindelofSpace (Point P) := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hr⟩ := Refinements.member hc root
  refine ⟨{V}, singleton_subset_iff.mpr hv, countable_singleton _, ?_⟩
  rw [sUnion_singleton]
  intro x
  by_cases hx : x ∈ P.core
  · exact subset_closure ((ho V hv).2.1 hr hx)
  obtain ⟨i, rfl⟩ := not_forall_not.mp hx
  exact mem_closure_iff.mpr fun W hw hi ↦
    ⟨tip i, hw.2.2.1 i hi, (ho V hv).2.1 hr (by simp [core])⟩

private def family (f : I → ℕ) : Set (Set (Point P)) :=
  insert P.core (range fun i ↦ P.branch i (f i))

private theorem open_family (f : I → ℕ) : ∀ U ∈ P.family f, IsOpen U :=
  forall_mem_insert.mpr ⟨P.open_core, forall_mem_range.mpr fun i ↦ P.open_branch i (f i)⟩

private theorem cover (f : I → ℕ) : ⋃₀ P.family f = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  by_cases hx : x ∈ P.core
  · exact mem_sUnion.mpr ⟨_, Or.inl rfl, hx⟩
  obtain ⟨i, rfl⟩ := not_forall_not.mp hx
  exact mem_sUnion.mpr ⟨_, Or.inr ⟨i, rfl⟩, Or.inl rfl⟩

private theorem thresholds {U : Set (Set (Point P))} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) : ∃ f : I → ℕ, ∀ g ≥ f, OpenRefinement U (P.family g) := by
  obtain ⟨V, hv, hr⟩ := Refinements.member hc root
  choose W hw hi using fun i ↦ Refinements.member hc (foot i)
  choose f hf using fun i ↦ P.branch_subset (ho _ (hw i)) i (hi i)
  refine ⟨f, fun g hg ↦ ⟨P.open_family g, P.cover g, ?_⟩⟩
  rintro _ (rfl | ⟨i, rfl⟩)
  · exact ⟨V, hv, (ho V hv).2.1 hr⟩
  exact ⟨W i, hw i, (insert_subset_insert (P.arm_antitone i (hg i))).trans (hf i)⟩

private theorem family_order (f : I → ℕ) (x : Point P) :
    {v ∈ P.family f | x ∈ v} ⊆
      insert P.core ((fun i ↦ P.branch i (f i)) '' {i | x ∈ P.branch i (f i)}) := by
  rintro _ ⟨rfl | ⟨i, rfl⟩, hx⟩
  · exact Or.inl rfl
  exact Or.inr ⟨i, hx, rfl⟩

private theorem finite_away (f : I → ℕ) (x : Point P) (hx : x ∉ range test) :
    {i | x ∈ P.branch i (f i)}.Finite := by
  cases x with
  | root => simp [branch, arm]
  | test t => exact (hx (mem_range_self t)).elim
  | foot j => simp [branch, arm, eq_comm]
  | tip j => simp [branch, arm, eq_comm]
  | step j n =>
    exact (finite_singleton j).subset fun i hi ↦ by
      rcases hi with h | h
      · cases h
      exact h.1.symm

private theorem test_order (f : I → ℕ) (t : T) :
    {i | test t ∈ P.branch i (f i)} = {i | t ∈ P.tail i (f i)} := by
  ext
  simp [branch, arm]

/-- Eventually a test belongs only to the root neighbourhood, and at every
other point the order is finite from the start. -/
theorem eventually_finite :
    ∀ U : Set (Set (Point P)), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V : ℕ → Set (Set (Point P)), (∀ n, OpenRefinement U (V n)) ∧
        ∀ x, ∃ N, ∀ n ≥ N, {v ∈ V n | x ∈ v}.Finite := by
  intro U ho hc
  obtain ⟨f, hf⟩ := P.thresholds ho hc
  let g (n : ℕ) (i : I) := max (f i) n
  refine ⟨fun n ↦ P.family (g n), fun n ↦ hf _ (fun i ↦ le_max_left _ _), fun x ↦ ?_⟩
  by_cases hx : x ∈ range test
  · obtain ⟨t, rfl⟩ := hx
    obtain ⟨N, hn⟩ := P.bounded t
    refine ⟨N, fun n hN ↦ ?_⟩
    have he : {i | test t ∈ P.branch i (g n i)} = ∅ := by
      rw [P.test_order]
      exact eq_empty_of_forall_notMem fun i hi ↦
        hn i (P.antitone i (hN.trans (le_max_right _ _)) hi)
    refine Set.Finite.subset ?_ (P.family_order (g n) (test t))
    rw [he]
    simp
  exact ⟨0, fun n _ ↦
    (((P.finite_away (g n) x hx).image _).insert _).subset (P.family_order _ _)⟩

/-- Finite order at some stage follows from eventual finite order. -/
theorem submetacompact : SubmetacompactSpace (Point P) := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hf⟩ := P.eventually_finite U ho hc
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨N, hn⟩ := hf x
  exact ⟨N, hn N le_rfl⟩

private theorem choose_branches {V : Set (Set (Point P))}
    (h : OpenRefinement (P.family 0) V) :
    ∃ (f : I → ℕ) (W : I → Set (Point P)), Function.Injective W ∧
      ∀ i, W i ∈ V ∧ P.branch i (f i) ⊆ W i := by
  choose W hw hi using fun i ↦ Refinements.member h.cover (foot i)
  choose f hf using fun i ↦ P.branch_subset (h.isOpen _ (hw i)) i (hi i)
  refine ⟨f, W, ?_, fun i ↦ ⟨hw i, hf i⟩⟩
  intro i j e
  have hji : foot j ∈ W i := e.symm ▸ hi j
  obtain ⟨_, (rfl | ⟨k, rfl⟩), hs⟩ := h.refines _ (hw i)
  · exact (hs (hi i) i rfl).elim
  have hik : i = k := by simpa [branch, arm] using hs (hi i)
  have hjk : j = k := by simpa [branch, arm] using hs hji
  exact hik.trans hjk.symm

/-- A point-countable refinement is equivalent to choosing thresholds with
only countably many incident labels at each test. -/
theorem metaLindelof_iff : MetaLindelofSpace (Point P) ↔
    ∃ f : I → ℕ, ∀ t : T, {i | t ∈ P.tail i (f i)}.Countable := by
  constructor
  · intro h
    obtain ⟨V, hv, hcount⟩ := h.refineCover _ (P.open_family 0) (P.cover 0)
    obtain ⟨f, W, hi, hw⟩ := P.choose_branches (hv 0)
    refine ⟨f, fun t ↦ ((hcount (test t)).preimage hi).mono fun i hit ↦ ?_⟩
    exact ⟨(hw i).1, (hw i).2 (Or.inr hit)⟩
  rintro ⟨f, hf⟩
  constructor
  intro U ho hc
  obtain ⟨g, hg⟩ := P.thresholds ho hc
  let k := f ⊔ g
  refine ⟨fun _ ↦ P.family k, fun _ ↦ hg _ le_sup_right, fun x ↦ ?_⟩
  have count : {i | x ∈ P.branch i (k i)}.Countable := by
    by_cases hx : x ∈ range test
    · obtain ⟨t, rfl⟩ := hx
      rw [P.test_order]
      exact (hf t).mono fun i hi ↦ P.antitone i (le_max_left _ _) hi
    exact (P.finite_away k x hx).countable
  exact ((count.image _).insert _).mono (P.family_order _ _)

/-- Countably many incident labels suffice before any thresholds are raised. -/
theorem metaLindelof (h : ∀ t : T, {i | t ∈ P.tail i 0}.Countable) :
    MetaLindelofSpace (Point P) :=
  P.metaLindelof_iff.mpr ⟨0, h⟩

/-- A point-finite refinement is equivalent to choosing thresholds with
only finitely many incident labels at each test. -/
theorem metacompact_iff : MetacompactSpace (Point P) ↔
    ∃ f : I → ℕ, ∀ t : T, {i | t ∈ P.tail i (f i)}.Finite := by
  constructor
  · intro h
    obtain ⟨V, ho, hc, hf, hr⟩ := h.pointFinite_refinement _ (P.open_family 0) (P.cover 0)
    obtain ⟨f, W, hi, hw⟩ := P.choose_branches ⟨ho, hc, hr⟩
    refine ⟨f, fun t ↦ ?_⟩
    have fin : {v ∈ V | test t ∈ v}.Finite :=
      ((hf (test t)).image Subtype.val).subset fun v h ↦ ⟨⟨v, h.1⟩, h.2, rfl⟩
    exact (fin.preimage hi.injOn).subset fun i hit ↦ ⟨(hw i).1, (hw i).2 (Or.inr hit)⟩
  rintro ⟨f, hf⟩
  constructor
  intro U ho hc
  obtain ⟨g, hg⟩ := P.thresholds ho hc
  let k := f ⊔ g
  have h := hg k le_sup_right
  refine ⟨_, h.isOpen, h.cover, fun x ↦ ?_, h.refines⟩
  have fin : {i | x ∈ P.branch i (k i)}.Finite := by
    by_cases hx : x ∈ range test
    · obtain ⟨t, rfl⟩ := hx
      rw [P.test_order]
      exact (hf t).subset fun i hi ↦ P.antitone i (le_max_left _ _) hi
    exact P.finite_away k x hx
  have hfin := ((fin.image _).insert _).subset (P.family_order k x)
  exact (hfin.preimage Subtype.val_injective.injOn).subset fun v h ↦ ⟨v.property, h⟩

/-- An infinite set of labels detected together for every threshold choice
precludes metacompactness. -/
theorem not_metacompact (h : ∀ f : I → ℕ, ∃ t : T, {i | t ∈ P.tail i (f i)}.Infinite) :
    ¬MetacompactSpace (Point P) := by
  intro hm
  obtain ⟨f, hf⟩ := P.metacompact_iff.mp hm
  obtain ⟨t, ht⟩ := h f
  exact ht (hf t)

/-- Covering properties of the incidence construction. -/
theorem coverings :
    WeaklyLindelofSpace (Point P) ∧ SubmetacompactSpace (Point P) ∧
      (MetaLindelofSpace (Point P) ↔
        ∃ f : I → ℕ, ∀ t : T, {i | t ∈ P.tail i (f i)}.Countable) ∧
      (MetacompactSpace (Point P) ↔
        ∃ f : I → ℕ, ∀ t : T, {i | t ∈ P.tail i (f i)}.Finite) :=
  ⟨P.weaklyLindelof, P.submetacompact, P.metaLindelof_iff, P.metacompact_iff⟩

end TopologyByExample.ScottIncidence.Pattern
