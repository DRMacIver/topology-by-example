/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MadFamilySpace
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DenseSets
import Mathlib.Analysis.Real.Cardinality

/-!
# A Ψ-space with a large family of disjoint rows

The ground consists of countable rows. Extend them to a maximal
almost disjoint family and give each member its own limit point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.WidePsi

open MadFamilySpace (IsAD)

/-- Row labels. -/
abbrev I := Set (Set ℝ)

/-- Ground points. -/
abbrev D := I × ℕ

/-- The row with label i. -/
def row (i : I) : Set D := {x | x.1 = i}

private theorem seed : IsAD (range row) := by
  constructor
  · rintro _ ⟨i, rfl⟩
    have he : row i = range (Prod.mk i : ℕ → D) := by
      ext ⟨j, n⟩
      simp [row, eq_comm]
    rw [he]
    exact ⟨countable_range _, infinite_range_of_injective fun _ _ h ↦ (Prod.mk.inj h).2⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
  exact finite_empty.subset fun _ hx ↦ hne (congrArg row (hx.1.symm.trans hx.2))

/-- A maximal almost disjoint extension of the rows. -/
theorem exists_extension : ∃ F : Set (Set D), range row ⊆ F ∧ Maximal IsAD F := by
  apply zorn_subset_nonempty {F : Set (Set D) | IsAD F} _ _ seed
  intro C hC hc _
  refine ⟨⋃₀ C, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  · rintro A ⟨F, hf, ha⟩
    exact (hC hf).1 A ha
  rintro A ⟨F, hf, ha⟩ B ⟨G, hg, hb⟩ hn
  rcases hc.total hf hg with hs | hs
  · exact (hC hg).2 (hs ha) hb hn
  exact (hC hf).2 ha (hs hb) hn

/-- The chosen family of blocks. -/
def family := exists_extension.choose

/-- A member of the family. -/
abbrev Block := ↥family

/-- Every row belongs to the family. -/
def rows (i : I) : Block := ⟨row i, exists_extension.choose_spec.1 (mem_range_self _)⟩

theorem maximal : Maximal IsAD family := exists_extension.choose_spec.2

theorem countable (A : Block) : A.val.Countable := (maximal.prop.1 _ A.property).1

theorem infinite (A : Block) : A.val.Infinite := (maximal.prop.1 _ A.property).2

/-- Ground points are isolated and each block has its own tip. -/
inductive Space
  /-- An isolated pair. -/
  | cell (d : D)
  /-- The point approached by members of a block. -/
  | tip (A : Block)

open Space

instance : Nontrivial Space := ⟨cell (∅, 0), tip (rows ∅), by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ A, tip A ∈ U → (A.val \ cell ⁻¹' U).Finite
  isOpen_univ _ _ := by simp
  isOpen_inter _ _ hu hv A h := by
    rw [preimage_inter, sdiff_inter]
    exact (hu A h.1).union (hv A h.2)
  isOpen_sUnion _ h A ha := by
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp ha
    exact (h U hu A hm).subset (sdiff_subset_sdiff_right (preimage_mono (subset_sUnion_of_mem hu)))

theorem open_cell (d : D) : IsOpen ({cell d} : Set Space) := fun _ h ↦ by simp at h

/-- The block together with its tip. -/
def block (A : Block) := insert (tip A) (cell '' A.val)

@[simp] theorem mem_block (d : D) (A : Block) : cell d ∈ block A ↔ d ∈ A.val := by
  simp [block]

@[simp] theorem tip_mem_block (A B : Block) : tip A ∈ block B ↔ A = B := by
  simp [block]

theorem open_block (A : Block) : IsOpen (block A) := by
  intro B h
  obtain rfl := (tip_mem_block B A).mp h
  exact finite_empty.subset fun d hd ↦ hd.2 ((mem_block d B).mpr hd.1)

theorem countable_block (A : Block) : (block A).Countable :=
  ((countable A).image _).insert _

private theorem closed_cell (d : D) : IsClosed ({cell d} : Set Space) := by
  apply isOpen_compl_iff.mp
  intro _ _
  exact (finite_singleton d).subset fun _ h ↦ cell.inj (not_not.mp h.2)

private theorem closed_block (A : Block) : IsClosed (block A) := by
  apply isOpen_compl_iff.mp
  intro B h
  have hn : B.val ≠ A.val := fun he ↦ h ((tip_mem_block _ _).mpr (Subtype.ext he))
  exact (maximal.prop.2 B.property A.property hn).subset fun d hd ↦
    ⟨hd.1, (mem_block d A).mp (not_not.mp hd.2)⟩

instance : T2Space Space where
  t2 := by
    rintro (d | A) (e | B) h
    · exact ⟨_, _, open_cell d, (closed_cell d).isOpen_compl, rfl, Ne.symm h,
        disjoint_compl_right⟩
    · exact ⟨_, _, open_cell d, (closed_cell d).isOpen_compl, rfl, Ne.symm h,
        disjoint_compl_right⟩
    · exact ⟨_, _, (closed_cell e).isOpen_compl, open_cell e, h, rfl, disjoint_compl_left⟩
    exact ⟨_, _, open_block A, (closed_block A).isOpen_compl, by simp,
      fun he ↦ h (congrArg tip ((tip_mem_block _ _).mp he).symm), disjoint_compl_right⟩

instance : LocallyCountableSpace Space := by
  constructor
  rintro (d | A)
  · exact ⟨_, (open_cell d).mem_nhds rfl, countable_singleton _⟩
  exact ⟨_, (open_block A).mem_nhds (by simp), countable_block A⟩

/-- The isolated points form a dense subset. -/
theorem dense : DenseRange cell := by
  rintro (d | A)
  · exact subset_closure (mem_range_self _)
  refine mem_closure_iff.mpr fun U ho hx ↦ ?_
  obtain ⟨d, hd, h⟩ := (infinite A).exists_notMem_finite (ho A hx)
  exact ⟨cell d, by_contra fun hn ↦ h ⟨hd, hn⟩, mem_range_self _⟩

/-- Every dense set contains every ground point. -/
theorem submaximal : SubmaximalSpace Space := by
  intro S hs A _
  refine finite_empty.subset fun d hd ↦ ?_
  obtain ⟨z, hz, hm⟩ := hs.inter_open_nonempty _ (open_cell d) (singleton_nonempty _)
  exact hd.2 (show cell d ∈ S from (mem_singleton_iff.mp hz) ▸ hm)

end TopologyByExample.WidePsi
