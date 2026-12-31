/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.StarCovering
public import Mathlib.Topology.Order.UpperLowerSetTopology
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Nonempty countable subsets of ω₁ with the upper set topology

The principal open sets of singleton faces form a point-countable
refinement of every open cover. A set with full star for this cover
would have to cover ω₁ by its faces. On the other hand, the union of a
sequence of faces is a face, which gives the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CountableUpperFaces

/-- The nonempty countable subsets of the first uncountable ordinal. -/
def Space : Type := {s : Set OmegaOne // s.Countable ∧ s.Nonempty}

instance : PartialOrder Space :=
  inferInstanceAs (PartialOrder {s : Set OmegaOne // s.Countable ∧ s.Nonempty})

instance : TopologicalSpace Space := Topology.upperSet Space

instance : Topology.IsUpperSet Space := ⟨rfl⟩

private def single (a : OmegaOne) : Space :=
  ⟨{a}, countable_singleton a, singleton_nonempty a⟩

instance : Nontrivial Space := by
  have hi : Function.Injective single := by
    intro a b he
    exact singleton_injective (congrArg (fun s : Space ↦ s.val) he)
  exact hi.nontrivial

instance : T0Space Space where
  t0 _ _ h := le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.specializes')
    (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)

private def join (s t : Space) : Space :=
  ⟨s.val ∪ t.val, s.property.1.union t.property.1, s.property.2.mono subset_union_left⟩

instance : PreirreducibleSpace Space where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨s, _, hs⟩ ⟨t, _, ht⟩
    exact ⟨join s t, trivial, Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu
      (show s ≤ join s t from subset_union_left) hs,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv
        (show t ≤ join s t from subset_union_right) ht⟩

instance : BaireSpace Space where
  baire_property U ho hd := by
    choose s hs using fun n ↦ (hd n).nonempty
    let t : Space := ⟨⋃ n, (s n).val, countable_iUnion fun n ↦ (s n).property.1,
      (s 0).property.2.mono (subset_iUnion _ 0)⟩
    refine (isOpen_iInter ho).dense ⟨t, mem_iInter.mpr fun n ↦ ?_⟩
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (ho n)
      (show s n ≤ t from subset_iUnion (fun i ↦ (s i).val) n) (hs n)

private def cone (a : OmegaOne) := {s : Space | a ∈ s.val}

private theorem open_cone (a : OmegaOne) : IsOpen (cone a) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ h hx ↦ h hx

private theorem cover (s : Space) : ∃ a, s ∈ cone a := s.property.2

/-- The singleton cones form a point-countable refinement of every open cover. -/
theorem metaLindelofSpace : MetaLindelofSpace Space := by
  refine ⟨fun U ho hc ↦ ⟨fun _ ↦ range cone, fun _ ↦ ⟨forall_mem_range.mpr open_cone,
    ?_, ?_⟩, ?_⟩⟩
  · rw [sUnion_range]
    exact eq_univ_of_forall fun s ↦ mem_iUnion.mpr (cover s)
  · rintro _ ⟨a, rfl⟩
    obtain ⟨V, hv, hs⟩ := StarCover.covered hc (single a)
    exact ⟨V, hv, fun t ht ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (ho V hv)
      (show single a ≤ t from singleton_subset_iff.mpr ht) hs⟩
  intro s
  refine (s.property.1.image cone).mono ?_
  rintro _ ⟨⟨a, rfl⟩, ha⟩
  exact ⟨a, ha, rfl⟩

/-- A family with full star for the singleton cones must cover all of ω₁. -/
theorem not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof Space := by
  intro h
  obtain ⟨A, ha, he⟩ := StarCover.PointStar.elim h cone open_cone cover
  have hc : (⋃ s ∈ A, s.val).Countable :=
    (show A.Countable from ha).biUnion fun s _ ↦ s.property.1
  apply not_countable (α := OmegaOne)
  refine countable_univ_iff.mp (hc.mono fun a _ ↦ ?_)
  obtain ⟨b, hb, t, ht, hbt⟩ := he (single a)
  obtain rfl : b = a := hb
  exact mem_iUnion₂.mpr ⟨t, ht, hbt⟩

/-- Adjoining a fixed ordinal to every face gives a contraction. -/
theorem contractibleSpace : ContractibleSpace Space := by
  let p := single ⊥
  let f : C(Space, Space) := ⟨fun s ↦ join s p, Topology.IsUpperSet.monotone_iff_continuous.mp
    fun _ _ h ↦ union_subset_union h Subset.rfl⟩
  have hi : ∀ s, f s ⤳ s := fun _ ↦ Topology.IsUpperSet.specializes_iff_le.mpr subset_union_left
  have hp : ∀ s, f s ⤳ p := fun _ ↦ Topology.IsUpperSet.specializes_iff_le.mpr subset_union_right
  refine (contractible_iff_id_nullhomotopic Space).mpr ⟨p, ?_⟩
  exact (SpecializationContractions.homotopic_of_specializes
    (f := f) (g := ContinuousMap.id Space) hi).symm.trans
    (SpecializationContractions.homotopic_of_specializes
      (f := f) (g := ContinuousMap.const Space p) hp)

end TopologyByExample.CountableUpperFaces
