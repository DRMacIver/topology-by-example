/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A basis of finite tests for a Scott space

A stage is a finite set of tests. Its least neighbourhood consists of the
points passing all those tests. The apex passes every test. A leaf records
the tests passed by a point of the input set and a further point is added
for each test, failing just that test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Alpha.ScottModel

variable {X J : Type*}

/-- The points of the model for the family of tests `V`. -/
inductive Point (V : J → Set X)
  /-- A stage records finitely many successful tests. -/
  | stage (F : Finset J)
  /-- The limit of the directed set of stages. -/
  | apex
  /-- An isolated point recording the input data. -/
  | leaf (y : X)
  /-- An isolated point passing all tests except one. -/
  | miss (j : J)

open Point

variable {V : J → Set X}

/-- The set of tests passed by a point. -/
def support : Point V → Set J
  | stage F => F
  | apex => univ
  | leaf y => {j | y ∈ V j}
  | miss j => {j}ᶜ

/-- The points passing the finite list of tests `F`. -/
def cone (V : J → Set X) (F : Finset J) : Set (Point V) :=
  {q | (F : Set J) ⊆ support q}

/-- The stage corresponding to a cone belongs to it. -/
theorem stage_mem (V : J → Set X) (F : Finset J) : stage F ∈ cone V F :=
  Subset.rfl

/-- The apex belongs to every cone. -/
theorem apex_mem (V : J → Set X) (F : Finset J) : apex ∈ cone V F :=
  subset_univ _

/-- Combining finite tests amounts to intersecting cones. -/
theorem cone_union [DecidableEq J] (V : J → Set X) (F G : Finset J) :
    cone V (F ∪ G) = cone V F ∩ cone V G := by
  ext q
  simp only [cone, mem_ofPred_eq, Finset.coe_union, union_subset_iff, mem_inter_iff]

/-- Cones together with singletons of the two sorts of isolated points form a base. -/
instance : TopologicalSpace (Point V) where
  IsOpen U := (∀ F, stage F ∈ U → cone V F ⊆ U) ∧
    (apex ∈ U → ∃ F, cone V F ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ subset_univ _, fun _ ↦ ⟨∅, subset_univ _⟩⟩
  isOpen_inter U W hU hW := by
    classical
    refine ⟨fun F h ↦ subset_inter (hU.1 F h.1) (hW.1 F h.2), fun h ↦ ?_⟩
    obtain ⟨F, hf⟩ := hU.2 h.1
    obtain ⟨G, hg⟩ := hW.2 h.2
    exact ⟨F ∪ G, (cone_union V F G).le.trans (inter_subset_inter hf hg)⟩
  isOpen_sUnion S hS := by
    constructor
    · rintro F ⟨U, hu, hf⟩
      exact ((hS U hu).1 F hf).trans (subset_sUnion_of_mem hu)
    rintro ⟨U, hu, hp⟩
    obtain ⟨F, hf⟩ := (hS U hu).2 hp
    exact ⟨F, hf.trans (subset_sUnion_of_mem hu)⟩

/-- Every finite list of tests gives an open set. -/
theorem isOpen_cone (V : J → Set X) (F : Finset J) : IsOpen (cone V F) :=
  ⟨fun _ h _ hq ↦ Subset.trans h hq, fun _ ↦ ⟨F, Subset.rfl⟩⟩

/-- Each leaf is isolated. -/
theorem isOpen_leaf (V : J → Set X) (y : X) : IsOpen ({leaf y} : Set (Point V)) :=
  ⟨fun _ h ↦ (by cases h), fun h ↦ by cases h⟩

/-- Each point which misses just its own test is isolated. -/
theorem isOpen_miss (V : J → Set X) (j : J) : IsOpen ({miss j} : Set (Point V)) :=
  ⟨fun _ h ↦ (by cases h), fun h ↦ by cases h⟩

/-- An isolated point cannot lie strictly below another point. -/
theorem eq_of_isOpen {p q : Point V} (hp : IsOpen {p}) (h : SpecLE p q) : q = p :=
  specLE_iff_forall_isOpen.mp h _ hp rfl

/-- A single successful test is an open condition. -/
theorem mem_cone_singleton {q : Point V} {j : J} :
    q ∈ cone V {j} ↔ j ∈ support q := by
  simp only [cone, mem_ofPred_eq, Finset.coe_singleton, singleton_subset_iff]

/-- Specialisation preserves all successful tests. -/
theorem support_mono {p q : Point V} (h : SpecLE p q) : support p ⊆ support q :=
  fun _ hj ↦ mem_cone_singleton.mp
    (specLE_iff_forall_isOpen.mp h _ (isOpen_cone V _) (mem_cone_singleton.mpr hj))

/-- The points above a stage are exactly those in its cone. -/
theorem stage_le {F : Finset J} {q : Point V} : SpecLE (stage F) q ↔ q ∈ cone V F :=
  ⟨support_mono, fun h ↦ specLE_iff_forall_isOpen.mpr fun _ ho hf ↦ ho.1 F hf h⟩

/-- Every point above all stages lies above the apex. -/
theorem apex_le {q : Point V} (h : ∀ F, SpecLE (stage F) q) : SpecLE apex q := by
  refine specLE_iff_forall_isOpen.mpr fun _ ho hp ↦ ?_
  obtain ⟨F, hf⟩ := ho.2 hp
  exact hf (stage_le.mp (h F))

/-- Every cone is principal in the specialisation preorder. -/
theorem saturation_stage (V : J → Set X) (F : Finset J) :
    saturation ({stage F} : Set (Point V)) = cone V F := by
  rw [saturation_singleton_eq]
  exact Set.ext fun _ ↦ stage_le

/-- An isolated singleton is its own saturation. -/
theorem saturation_isolated {q : Point V} (h : IsOpen {q}) :
    saturation {q} = {q} :=
  IsOpen.isSaturated h

/-- The model has a base of open principal upper sets. -/
instance : BSpace (Point V) where
  exists_open_saturation U hU q hq := by
    cases q with
    | stage F =>
      exact ⟨stage F, hq, (saturation_stage V F).symm ▸ isOpen_cone V F,
        mem_saturation_singleton _⟩
    | apex =>
      obtain ⟨F, hf⟩ := hU.2 hq
      exact ⟨stage F, hf (stage_mem V F), (saturation_stage V F).symm ▸ isOpen_cone V F,
        (saturation_stage V F).symm ▸ apex_mem V F⟩
    | leaf y =>
      exact ⟨leaf y, hq, (saturation_isolated (isOpen_leaf V y)).symm ▸ isOpen_leaf V y,
        mem_saturation_singleton _⟩
    | miss j =>
      exact ⟨miss j, hq, (saturation_isolated (isOpen_miss V j)).symm ▸ isOpen_miss V j,
        mem_saturation_singleton _⟩

/-- With infinitely many tests the apex differs topologically from every stage. -/
theorem not_apex_le_stage [Infinite J] (V : J → Set X) (F : Finset J) :
    ¬SpecLE (apex : Point V) (stage F) :=
  fun h ↦ infinite_univ (F.finite_toSet.subset (support_mono h))

/-- Infinitely many tests ensure that all points are distinguished by opens. -/
instance [Infinite J] : T0Space (Point V) where
  t0 {p q} h := by
    have hpq := specLE_iff_specializes.mpr h.symm.specializes
    have hqp := specLE_iff_specializes.mpr h.specializes
    cases p with
    | leaf y => exact (eq_of_isOpen (isOpen_leaf V y) hpq).symm
    | miss j => exact (eq_of_isOpen (isOpen_miss V j) hpq).symm
    | apex =>
      cases q with
      | leaf y => exact eq_of_isOpen (isOpen_leaf V y) hqp
      | miss j => exact eq_of_isOpen (isOpen_miss V j) hqp
      | stage F => exact (not_apex_le_stage V F hpq).elim
      | apex => rfl
    | stage F =>
      cases q with
      | leaf y => exact eq_of_isOpen (isOpen_leaf V y) hqp
      | miss j => exact eq_of_isOpen (isOpen_miss V j) hqp
      | apex => exact (not_apex_le_stage V F hqp).elim
      | stage G =>
        exact congrArg stage (Finset.coe_injective
          (Subset.antisymm (support_mono hpq) (support_mono hqp)))

/-- Compactness follows from the empty stage, whose only neighbourhood is the whole space. -/
instance : CompactSpace (Point V) where
  isCompact_univ := by
    have he : saturation ({stage ∅} : Set (Point V)) = univ := by
      rw [saturation_stage]
      exact eq_univ_of_forall fun _ _ h ↦ (Finset.notMem_empty _ h).elim
    rw [← he]
    exact isCompact_saturation_singleton _

end TopologyByExample.Alpha.ScottModel
