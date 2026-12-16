/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Developments
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Refinements

/-!
# Developments and discrete closed refinements

Refining each level of a development by countably many discrete closed families gives
a network. For an arbitrary cover, removing the other closed cells from each open set
makes the refinement unique at points of a cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Develop

variable {X : Type*} [TopologicalSpace X]

/-- The symmetry of the stars forces symmetry of specialization. -/
theorem r0 [Developable X] : R0Space X := by
  obtain ⟨B, hs, hb⟩ := stars (X := X)
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  apply specializes_iff_forall_open.mpr
  intro U ho hx
  obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp (ho.mem_nhds hx)
  have hy := hs n y x (mem_of_mem_nhds (h ((hb y).mem_of_mem (i := n) trivial)))
  exact hn hy

/-- Squares of the members at a level cover the diagonal. -/
theorem diagonal [Developable X] [T0Space X] : IsGδ (Set.diagonal X) := by
  let : R0Space X := r0
  obtain ⟨V, ho, hb⟩ := Developable.out (X := X)
  have eq : Set.diagonal X = ⋂ n, ⋃ y, V n y ×ˢ V n y := by
    ext ⟨x, z⟩
    constructor
    · rintro (rfl : x = z)
      exact mem_iInter.mpr fun n ↦ mem_iUnion.mpr ⟨x, (ho n x).2, (ho n x).2⟩
    · intro h
      by_contra hx
      obtain ⟨n, hn⟩ := hb x {z}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hx)
      obtain ⟨y, hy, hz⟩ := mem_iUnion.mp (mem_iInter.mp h n)
      exact hn y hy hz rfl
  rw [eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun y ↦ (ho n y).1.prod (ho n y).1

/-- Pass from the neighbourhood assignment to its range at each level. -/
theorem exists_development [Developable X] : Nonempty (Development X) := by
  obtain ⟨V, ho, hb⟩ := Developable.out (X := X)
  refine ⟨⟨fun n ↦ range (V n), ?_, ?_, ?_⟩⟩
  · rintro n _ ⟨x, rfl⟩
    exact (ho n x).1
  · exact fun n ↦ eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, (ho n x).2⟩
  · intro x U hU hx
    obtain ⟨n, hn⟩ := hb x U (hU.mem_nhds hx)
    refine ⟨n, ?_⟩
    rintro _ ⟨y, rfl⟩
    exact hn y

/-- Delete all cells except the one assigned to an open set. -/
theorem subparacompact [Developable X] : SubparacompactSpace X := by
  obtain ⟨D⟩ := exists_development (X := X)
  constructor
  intro U ho hc
  obtain ⟨F, hf, hd, hs, he⟩ := D.exists_discrete_closed_refinement
    (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc ▸ mem_univ x : x ∈ ⋃₀ U)
      exact ⟨⟨u, hu⟩, hx⟩)
  let W (n : ℕ) (i : U) := i.val \ ⋃ j ∈ ({i}ᶜ : Set U), F n j
  have unique {n x i} (hx : x ∈ F n i) {j} (hj : x ∈ W n j) : i = j := by
    by_contra hij
    exact hj.2 (mem_iUnion₂.mpr ⟨i, hij, hx⟩)
  refine ⟨fun n ↦ range (W n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (ho _ i.property).sdiff ((hd n).isClosed_biUnion (hf n) _)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : ∃ i, x ∈ F n i
    · obtain ⟨i, hi⟩ := h
      refine mem_sUnion.mpr ⟨_, mem_range_self i, hs n i hi, ?_⟩
      intro hx
      obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp hx
      exact disjoint_left.mp ((hd n).pairwiseDisjoint hj) h' hi
    · obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc ▸ mem_univ x : x ∈ ⋃₀ U)
      refine mem_sUnion.mpr ⟨_, mem_range_self (⟨u, hu⟩ : U), hx, ?_⟩
      intro hy
      obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp hy
      exact h ⟨j, hj⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨_, i.property, sdiff_subset⟩
  · intro x
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (he ▸ mem_univ x : x ∈ ⋃ n, ⋃ i, F n i)
    refine ⟨n, ?_⟩
    rintro _ ⟨⟨j, rfl⟩, hj⟩ _ ⟨⟨k, rfl⟩, hk⟩
    exact congrArg (W n) ((unique hi hj).symm.trans (unique hi hk))

/-- Refine each level by discrete families and enumerate all the resulting layers. -/
theorem network [Developable X] : SigmaLocallyFiniteNetwork X := by
  obtain ⟨D⟩ := exists_development (X := X)
  have step (n : ℕ) := D.exists_discrete_closed_refinement
    (fun i : D.cover n ↦ i.val) (fun i ↦ D.isOpen n _ i.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := D.exists_mem n x
      exact ⟨⟨u, hu⟩, hx⟩)
  choose F _ hd hs he using step
  obtain ⟨e, surj⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨fun k ↦ range (F (e k).1 (e k).2), ?_, ?_⟩
  · intro x U ho hx
    obtain ⟨n, hn⟩ := D.refines x U ho hx
    obtain ⟨m, i, hi⟩ := mem_iUnion₂.mp (he n ▸ mem_univ x : x ∈ ⋃ m, ⋃ i, F n m i)
    obtain ⟨k, hk⟩ := surj (n, m)
    refine ⟨_, mem_iUnion.mpr ⟨k, ?_⟩, hi, (hs n m i).trans
      (hn _ i.property (hs n m i hi))⟩
    rw [hk]
    exact mem_range_self i
  · intro k
    let f := F (e k).1 (e k).2
    choose g hg using fun b : range f ↦ b.property
    have inj : Function.Injective g := fun a b h ↦ Subtype.ext
      ((hg a).symm.trans ((congrArg f h).trans (hg b)))
    have eq : (fun b : range f ↦ b.val) = f ∘ g := funext fun b ↦ (hg b).symm
    rw [eq]
    exact ((hd _ _).comp_injective inj).locallyFinite

/-- Countable subcovers of the levels of a development give a countable base. -/
theorem second_countable [LindelofSpace X] [Developable X] : SecondCountableTopology X := by
  obtain ⟨D⟩ := exists_development (X := X)
  have step (n : ℕ) : ∃ B ⊆ D.cover n, B.Countable ∧ univ ⊆ ⋃ U ∈ B, U := by
    apply isLindelof_univ.elim_countable_subcover_image (c := id) (D.isOpen n)
    intro x _
    obtain ⟨U, hU, hx⟩ := D.exists_mem n x
    exact mem_iUnion₂.mpr ⟨U, hU, hx⟩
  choose B hs hc hu using step
  suffices h : IsTopologicalBasis (⋃ n, B n) from h.secondCountableTopology (countable_iUnion hc)
  refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ ?_) fun x U hx ho ↦ ?_
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    exact D.isOpen n U (hs n hn)
  · obtain ⟨n, hn⟩ := D.refines x U ho hx
    obtain ⟨V, hv, hxv⟩ := mem_iUnion₂.mp (hu n (mem_univ x))
    exact ⟨V, mem_iUnion.mpr ⟨n, hv⟩, hxv, hn V (hs n hv) hxv⟩

end TopologyByExample.Develop
