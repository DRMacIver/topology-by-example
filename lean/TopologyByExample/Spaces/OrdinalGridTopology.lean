/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalGridLabels

/-!
# The closed blocks of the ordinal grid

Rows, enlarged columns and singletons form the closed subbasis.
Two enlarged columns have finite intersection because the additional
grid points assigned to one meet any fixed column in a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology Filter Cardinal

namespace TopologyByExample.OrdinalGrid

noncomputable section

/-- The extra point, the countable ordinals and the grid. -/
def Space := OnePoint OmegaOne ⊕ Grid

/-- The map on the compact ordinal interval. -/
def interval : OnePoint OmegaOne → Space := Sum.inl

/-- The endpoint. -/
def top := interval OnePoint.infty

/-- A countable ordinal. -/
def base (a : OmegaOne) := interval a

/-- An ordinary grid point. -/
def cell : Grid → Space := Sum.inr

theorem interval_inj : Function.Injective interval := Sum.inl_injective

theorem base_inj : Function.Injective base :=
  interval_inj.comp OnePoint.coe_injective

theorem cell_inj : Function.Injective cell := Sum.inr_injective

@[simp] theorem cell_ne_interval (z : Grid) (a) : cell z ≠ interval a := Sum.inr_ne_inl

@[simp] theorem cell_ne_base (z : Grid) (a) : cell z ≠ base a := cell_ne_interval _ _

@[simp] theorem top_ne_base (a) : top ≠ base a :=
  fun h ↦ OnePoint.infty_ne_coe _ (interval_inj h)

theorem cases (x : Space) :
    x = top ∨ (∃ a, x = base a) ∨ ∃ z, x = cell z := by
  rcases x with (_ | a) | z
  · exact .inl rfl
  · exact .inr (.inl ⟨a, rfl⟩)
  · exact .inr (.inr ⟨z, rfl⟩)

/-- A row of grid points. -/
def horizontal (n : ℕ) : Set Space := cell '' row n

/-- A column with its extra grid points and ordinals. -/
def vertical (y : Label) : Set Space := cell '' (col y ∪ gridAt y) ∪ base '' ordAt y


@[simp] theorem mem_horizontal {z : Grid} {n} : cell z ∈ horizontal n ↔ z.1 = n :=
  cell_inj.mem_set_image

@[simp] theorem mem_vertical {z : Grid} {y} :
    cell z ∈ vertical y ↔ z.2 = y ∨ z ∈ gridAt y := by
  refine ⟨fun h ↦ ?_, fun h ↦ .inl (mem_image_of_mem _ h)⟩
  rcases h with ⟨w, hw, he⟩ | ⟨a, -, he⟩
  · exact cell_inj he ▸ hw
  · exact (cell_ne_base z a he.symm).elim

@[simp] theorem base_mem_vertical {a : OmegaOne} {y} : base a ∈ vertical y ↔ a ∈ ordAt y := by
  refine ⟨fun h ↦ ?_, fun h ↦ .inr (mem_image_of_mem _ h)⟩
  rcases h with ⟨z, -, he⟩ | ⟨b, hb, he⟩
  · exact (cell_ne_base z a he).elim
  · exact base_inj he ▸ hb

theorem top_not_vertical (y) : top ∉ vertical y := by
  rintro (⟨z, -, he⟩ | ⟨a, -, he⟩)
  · exact cell_ne_interval z _ he
  · exact top_ne_base a he.symm

private theorem block_cross (n) (y) : (horizontal n ∩ vertical y).Finite := by
  refine (((grid_good y).2.1 n).image cell |>.insert (cell (n, y))).subset ?_
  rintro _ ⟨⟨⟨k, b⟩, hk, rfl⟩, h⟩
  change k = n at hk
  subst k
  rcases mem_vertical.mp h with he | hb
  · change b = y at he
    exact .inl (by rw [he])
  · exact .inr (mem_image_of_mem _ ⟨hb, rfl⟩)

private theorem vertical_cross {y z} (hne : y ≠ z) : (vertical y ∩ vertical z).Finite := by
  have hf := (((grid_good z).2.2 y).union ((grid_good y).2.2 z)).union (grid_ad hne)
  refine ((hf.image cell).union ((ord_ad hne).image base)).subset ?_
  rintro x ⟨hx, hx'⟩
  rcases cases x with rfl | ⟨a, rfl⟩ | ⟨w, rfl⟩
  · exact (top_not_vertical _ hx).elim
  · exact .inr (mem_image_of_mem base ⟨base_mem_vertical.mp hx, base_mem_vertical.mp hx'⟩)
  · refine .inl (mem_image_of_mem cell ?_)
    rcases mem_vertical.mp hx with h | h <;> rcases mem_vertical.mp hx' with h' | h'
    · exact (hne (h.symm.trans h')).elim
    · exact .inl (.inl ⟨h', h⟩)
    · exact .inl (.inr ⟨h, h'⟩)
    · exact .inr ⟨h, h'⟩

/-- Row, column and singleton indices. -/
abbrev Index := ℕ ⊕ Label ⊕ Space

/-- The closed subbasis. -/
def block : Index → Set Space
  | .inl n => horizontal n
  | .inr (.inl y) => vertical y
  | .inr (.inr x) => {x}

instance : TopologicalSpace Space := ClosedBlocks.topology block

/-- The subbasic sets have pairwise finite intersections. -/
theorem presentation : ClosedBlocks.Presentation block := by
  refine ⟨rfl, ?_⟩
  rintro (n | y | a) (m | z | b) h
  · refine finite_empty.subset ?_
    rintro _ ⟨⟨w, hw, rfl⟩, hn⟩
    exact (h (congrArg Sum.inl ((show w.1 = n from hw).symm.trans (mem_horizontal.mp hn)))).elim
  · exact block_cross _ _
  · exact (finite_singleton _).subset inter_subset_right
  · rw [inter_comm]
    exact block_cross _ _
  · exact vertical_cross (fun he ↦ h (by rw [he]))
  · exact (finite_singleton _).subset inter_subset_right
  all_goals exact (finite_singleton _).subset inter_subset_left

instance : T1Space Space where
  t1 x := presentation.closed (.inr (.inr x))

instance : NoetherianSpace Space := presentation.noetherian

instance : Nonempty Space := ⟨top⟩

end

end TopologyByExample.OrdinalGrid
