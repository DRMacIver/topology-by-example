/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceQSpace
public import TopologyByExample.Theorems.DeltaDiscreteRank
public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PSpaces

/-!
# Isolated tests of countable coordinate assignments

Each foot is represented by evaluation on all natural-valued functions.
The isolated points record arbitrary assignments with one missing
coordinate. Testing countably many coordinates gives a P-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.CoordinateTests

/-- More labels than rows of the trace table. -/
abbrev Label := Set TraceQSpace.Point

/-- Natural-valued coordinates. -/
abbrev Column := Label → ℕ

/-- One missing coordinate and the assigned values. -/
abbrev Test := Column × (Column → ℕ)

/-- The feet and the isolated tests. -/
inductive Space where
  | foot (r : Label)
  | test (t : Test)

open Space

instance : Nontrivial Space :=
  ⟨foot ∅, test default, by simp⟩

/-- A test meets a foot's requirements when it records all the specified
coordinates and agrees with evaluation there. -/
def patch (r : Label) (F : Set Column) : Set Space := {p | match p with
  | foot s => s = r
  | test t => t.1 ∉ F ∧ ∀ f ∈ F, t.2 f = f r}

theorem patch_anti (r : Label) : Antitone (patch r) := by
  rintro F G h (s | t) hp
  · exact hp
  exact ⟨fun ht ↦ hp.1 (h ht), fun f hf ↦ hp.2 f (h hf)⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ r, foot r ∈ U → ∃ F : Set Column, F.Countable ∧ patch r F ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, countable_empty, subset_univ _⟩
  isOpen_inter := by
    intro U V hu hv r hr
    obtain ⟨F, hf, hs⟩ := hu _ hr.1
    obtain ⟨G, hg, ht⟩ := hv _ hr.2
    exact ⟨_, hf.union hg, subset_inter ((patch_anti r subset_union_left).trans hs)
      ((patch_anti r subset_union_right).trans ht)⟩
  isOpen_sUnion := by
    intro C hc r hr
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hr
    obtain ⟨F, hf, hs⟩ := hc U hu _ h
    exact ⟨_, hf, hs.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ r, foot r ∈ U → ∃ F : Set Column, F.Countable ∧ patch r F ⊆ U := Iff.rfl

theorem patch_open (r : Label) {F : Set Column} (h : F.Countable) : IsOpen (patch r F) :=
  isOpen_iff.mpr fun s hs ↦ ⟨F, h, (show s = r from hs) ▸ Subset.rfl⟩

theorem test_open (t : Test) : IsOpen {test t} :=
  isOpen_iff.mpr fun _ h ↦ by cases h

theorem t1Space : T1Space Space := by
  constructor
  rintro (r | t)
  · refine isOpen_compl_iff.mp (isOpen_iff.mpr fun s hs ↦ ⟨∅, countable_empty, ?_⟩)
    rintro _ h rfl
    exact hs (congrArg foot (show r = s from h).symm)
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun _ _ ↦ ⟨_, countable_singleton t.1, ?_⟩)
  rintro _ h rfl
  exact h.1 rfl

theorem pSpace : PSpace Space := by
  constructor
  intro U hu
  obtain ⟨V, hv, rfl⟩ := hu.eq_iInter_nat
  refine isOpen_iff.mpr fun r hr ↦ ?_
  choose F hf hs using fun n ↦ isOpen_iff.mp (hv n) r (mem_iInter.mp hr n)
  exact ⟨_, countable_iUnion hf, subset_iInter fun n ↦
    (patch_anti r (subset_iUnion F n)).trans (hs n)⟩

theorem submaximal : SubmaximalSpace Space := by
  intro U hu
  refine isOpen_iff.mpr fun r hr ↦ ⟨∅, countable_empty, ?_⟩
  rintro (s | t) h
  · exact (show s = r from h).symm ▸ hr
  exact hu.mem_of_isOpen_singleton (test_open t)

theorem finiteRank : FiniteCantorBendixsonRankSpace Space := by
  have := t1Space
  let D : Bool → Set Space
    | false => range foot
    | true => range test
  refine finiteRank_of_finite_discrete_cover D ?_ (eq_univ_of_forall ?_)
  · rintro (_ | _)
    · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
      rintro _ ⟨r, rfl⟩
      refine ⟨_, patch_open r countable_empty, Subset.antisymm ?_
        (singleton_subset_iff.mpr ⟨rfl, mem_range_self r⟩)⟩
      rintro _ ⟨h, s, rfl⟩
      exact congrArg foot h
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨t, rfl⟩
    exact ⟨_, test_open t, inter_eq_self_of_subset_left
      (singleton_subset_iff.mpr (mem_range_self t))⟩
  rintro (r | t)
  · exact mem_iUnion.mpr ⟨false, mem_range_self r⟩
  exact mem_iUnion.mpr ⟨true, mem_range_self t⟩

/-- One coordinate chosen from the original function supplies the required majorant. -/
theorem deltaSet : DeltaSetSpace Space := by
  refine DeltaSetSpace.iff_majorants.mpr fun w ↦ ?_
  let f : Column := w ∘ foot
  let g : Space → ℕ
    | foot r => f r
    | test t => max (w (test t)) (t.2 f)
  refine ⟨g, ?_, fun n ↦ isOpen_compl_iff.mp
    (isOpen_iff.mpr fun r hr ↦ ⟨_, countable_singleton f, ?_⟩)⟩
  · rintro (r | t)
    · exact le_rfl
    exact le_max_left ..
  rintro (s | t) h he
  · exact hr ((show s = r from h) ▸ he)
  exact hr ((h.2 f rfl).symm.le.trans ((le_max_right ..).trans he))

private def side (A B : Set Space) (f : Column) (i : ℕ) :=
  A ∪ (test '' {t | t.2 f = i} \ closure B)

private theorem side_open {A B : Set Space} (hd : Disjoint A (closure B))
    {f : Column} {i : ℕ} (hi : ∀ r, foot r ∈ A → f r = i) : IsOpen (side A B f i) := by
  refine isOpen_iff.mpr fun r hr ↦ ?_
  have hx : foot r ∈ A := hr.resolve_right fun h ↦ by
    obtain ⟨_, -, he⟩ := h.1
    cases he
  obtain ⟨F, hf, hs⟩ := isOpen_iff.mp isClosed_closure.isOpen_compl r
    (show foot r ∉ closure B from disjoint_left.mp hd hx)
  refine ⟨_, hf.insert f, ?_⟩
  rintro (s | t) ht
  · exact .inl ((show s = r from ht).symm ▸ hx)
  exact .inr ⟨⟨t, (ht.2 f (mem_insert ..)).trans (hi r hx), rfl⟩,
    hs (patch_anti r (subset_insert ..) ht)⟩

/-- An indicator coordinate separates the two families of feet. -/
theorem completelyNormal : CompletelyNormalSpace Space := by
  classical
  refine ⟨fun A B ha hb ↦ separatedNhds_iff_disjoint.mp ?_⟩
  let f : Column := fun r ↦ if foot r ∈ A then 1 else 0
  have hd : Disjoint A B := ha.mono_left subset_closure
  refine ⟨_, _, side_open (f := f) (i := 1) hb (fun r hr ↦ ite_eq_left hr),
    side_open (f := f) (i := 0) ha.symm
      (fun r hr ↦ ite_eq_right (disjoint_left.mp hd.symm hr)),
    subset_union_left, subset_union_left, disjoint_left.mpr ?_⟩
  rintro _ (hx | ⟨⟨t, ht, rfl⟩, hx⟩) (hy | ⟨⟨s, hs, he⟩, hy⟩)
  · exact disjoint_left.mp hd hx hy
  · exact hy (subset_closure hx)
  · exact hx (subset_closure hy)
  have he' := test.inj he
  exact Nat.one_ne_zero ((show t.2 f = 1 from ht).symm.trans
    (he' ▸ (show s.2 f = 0 from hs)))

end TopologyByExample.CoordinateTests
