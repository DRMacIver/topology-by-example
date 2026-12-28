/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.ClosurePointBounds
public import TopologyByExample.Theorems.PiBases

/-!
# Joining a family of Golomb spaces

For a space of labels Y identify all copies of each even integer, and
use the finest topology making the sheets and the horizontal copies
of Y continuous. This embeds Y as a closed subspace of a superconnected
space while preserving countable closed pseudocharacter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.JoinedGolomb

open ArithProgSpace GolombSpace

/-- Even numbers have one representative, odd numbers have one for each label. -/
@[ext] structure Space (Y : Type*) [Nonempty Y] where
  /-- The positive integer. -/
  num : GolombSpace
  /-- The sheet label. -/
  label : Y
  /-- Every sheet contains the same copy of each even number. -/
  common : num ∉ odds → label = Classical.arbitrary Y

open Space

variable {Y : Type*} [Nonempty Y]

/-- Include the copy of the positive integers labelled by a point of Y. -/
def sheet (i : Y) (x : GolombSpace) : Space Y := by
  classical
  exact ⟨x, if x ∈ odds then i else Classical.arbitrary Y, fun h ↦ ite_eq_right h⟩

/-- The horizontal copy of Y over a positive integer, constant for an even number. -/
def layer (x : GolombSpace) (i : Y) : Space Y := sheet i x

/-- The number coordinate of a sheet is the input number. -/
@[simp] theorem num_sheet (i : Y) (x : GolombSpace) : (sheet i x).num = x := rfl

/-- The label is preserved at any odd integer. -/
theorem label_sheet {x : GolombSpace} (hx : x ∈ odds) (i : Y) : (sheet i x).label = i := by
  simp [sheet, hx]

/-- At any even integer all sheets coincide. -/
theorem sheet_eq {x : GolombSpace} (hx : x ∉ odds) (i j : Y) : sheet i x = sheet j x := by
  simp [sheet, hx]

/-- Reconstruct the point from its coordinates. -/
@[simp] theorem sheet_num (z : Space Y) : sheet z.label z.num = z := by
  refine Space.ext rfl ?_
  by_cases h : z.num ∈ odds
  · exact label_sheet h _
  exact ((sheet z.label z.num).common h).trans (z.common h).symm

instance : Nonempty (Space Y) := ⟨sheet (Classical.arbitrary Y) one⟩

instance : Nontrivial (Space Y) := by
  let i := Classical.arbitrary Y
  exact ⟨sheet i one, sheet i (mk 2 two_pos), fun h ↦
    absurd (congrArg (fun z ↦ z.num.val) h) (by simp [one])⟩

variable [TopologicalSpace Y]

instance : TopologicalSpace (Space Y) where
  IsOpen U := (∀ i, IsOpen (sheet i ⁻¹' U)) ∧ ∀ x, IsOpen (layer x ⁻¹' U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ hu hv := ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun x ↦ (hu.2 x).inter (hv.2 x)⟩
  isOpen_sUnion S h := by
    constructor
    · intro i
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h _ hu).1 i
    intro x
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ (h _ hu).2 x

/-- Each sheet inclusion is continuous. -/
theorem continuous_sheet (i : Y) : Continuous (sheet i) := continuous_def.mpr fun _ h ↦ h.1 i

/-- Each layer inclusion is continuous. -/
theorem continuous_layer (x : GolombSpace) : Continuous (layer x : Y → Space Y) :=
  continuous_def.mpr fun _ h ↦ h.2 x

/-- Projection onto the Golomb space is continuous. -/
theorem continuous_num : Continuous (num (Y := Y)) :=
  continuous_def.mpr fun _ ho ↦ ⟨fun _ ↦ ho, fun _ ↦ ho.preimage continuous_const⟩

/-- Extend a set of labels over all odd numbers. -/
def strip (s : Set Y) : Set (Space Y) := {z | z.num ∈ odds ∧ z.label ∈ s}

omit [TopologicalSpace Y] in
/-- The trace of a strip on each odd layer is the original set. -/
theorem preimage_layer {x : GolombSpace} (hx : x ∈ odds) (s : Set Y) :
    layer x ⁻¹' strip s = s := by
  ext i
  exact ⟨fun h ↦ label_sheet hx i ▸ h.2, fun h ↦ ⟨hx, (label_sheet hx i).symm ▸ h⟩⟩

/-- Open sets of labels extend to open strips. -/
theorem isOpen_strip {s : Set Y} (h : IsOpen s) : IsOpen (strip s) := by
  constructor
  · intro i
    by_cases hi : i ∈ s
    · have he : sheet i ⁻¹' strip s = odds :=
        Set.ext fun _ ↦ ⟨fun hz ↦ hz.1, fun hx ↦ ⟨hx, (label_sheet hx i).symm ▸ hi⟩⟩
      rw [he]
      exact isOpen_odds
    rw [show sheet i ⁻¹' strip s = ∅ from eq_empty_of_forall_notMem fun _ hz ↦
      hi ((label_sheet hz.1 i) ▸ hz.2)]
    exact isOpen_empty
  intro x
  by_cases hx : x ∈ odds
  · rwa [preimage_layer hx]
  rw [show layer x ⁻¹' strip s = ∅ from eq_empty_of_forall_notMem fun _ hz ↦ hx hz.1]
  exact isOpen_empty

/-- At one the horizontal map embeds Y onto a closed subspace. -/
theorem closedEmbedding : IsClosedEmbedding (layer one : Y → Space Y) := by
  have ho : one ∈ odds := mem_prog_self _ _
  have hi : Function.Injective (layer one : Y → Space Y) :=
    fun i j h ↦ (label_sheet ho i).symm.trans ((congrArg label h).trans (label_sheet ho j))
  have he : range (layer one : Y → Space Y) = num ⁻¹' {one} := by
    refine Set.ext fun z ↦ ⟨?_, ?_⟩
    · rintro ⟨y, rfl⟩
      rfl
    intro hz
    refine ⟨z.label, ?_⟩
    rw [layer, ← (show z.num = one from hz), sheet_num]
  refine ⟨⟨isInducing_iff_nhds.mpr ?_, hi⟩, he.symm ▸ isClosed_singleton.preimage continuous_num⟩
  intro y
  refine le_antisymm (continuous_layer one).continuousAt.le_comap ?_
  intro U hu
  obtain ⟨V, hs, hv, hy⟩ := mem_nhds_iff.mp hu
  refine Filter.mem_comap.mpr ⟨strip V, (isOpen_strip hv).mem_nhds ?_, ?_⟩
  · exact (show y ∈ layer one ⁻¹' strip V by rwa [preimage_layer ho])
  rwa [preimage_layer ho]

private theorem label_mem_closure {z : Space Y} (ho : z.num ∈ odds) {s : Set Y}
    (hz : z ∈ closure (strip s)) : z.label ∈ closure s := by
  apply mem_closure_iff.mpr
  intro U hu he
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz _ (isOpen_strip hu) ⟨ho, he⟩
  exact ⟨w.label, hw.2, hw'.2⟩

/-- Isolate the integer by closures of open sets, and at odd integers do the same for
the sheet using the extended open sets of labels. -/
theorem closedPseudocharacter (h : CountableClosedPseudocharacter Y) :
    CountableClosedPseudocharacter (Space Y) := by
  intro x
  have hf := (CountableClosedPseudocharacter.of_firstCountable x.num).preimage
    (continuous_num (Y := Y))
  by_cases hx : x.num ∈ odds
  · obtain ⟨A, ha, ho, he⟩ := hf
    obtain ⟨B, hb, hu, hs⟩ := h x.label
    have hop : ∀ U ∈ A ∪ strip '' B, IsOpen U ∧ ({x} : Set (Space Y)) ⊆ U := by
      rintro U (hh | ⟨V, hv, rfl⟩)
      · exact ⟨(ho U hh).1, singleton_subset_iff.mpr ((ho U hh).2 rfl)⟩
      exact ⟨isOpen_strip (hu _ hv).1, singleton_subset_iff.mpr ⟨hx, (hu _ hv).2 rfl⟩⟩
    refine ⟨_, ha.union (hb.image _), hop, Subset.antisymm ?_ ?_⟩
    · intro y hy
      have hi : y.num = x.num := he.subset (mem_iInter₂.mpr fun U hU ↦
        mem_iInter₂.mp hy _ (Or.inl hU))
      refine Space.ext hi (hs.subset (mem_iInter₂.mpr fun V hv ↦ ?_))
      exact label_mem_closure (hi.symm ▸ hx) (mem_iInter₂.mp hy _ (Or.inr (mem_image_of_mem _ hv)))
    intro y hy
    exact mem_iInter₂.mpr fun U hU ↦ subset_closure ((hop U hU).2 hy)
  have he : num ⁻¹' {x.num} = ({x} : Set (Space Y)) := by
    refine Set.ext fun y ↦ ⟨fun (hy : y.num = x.num) ↦ ?_, ?_⟩
    · exact Space.ext hy ((y.common (hy.symm ▸ hx)).trans (x.common hx).symm)
    rintro rfl
    rfl
  rwa [he] at hf

/-- Every finite family of open sets is witnessed by a common even multiple of
the moduli of suitable progressions in their traces. -/
instance : SuperconnectedSpace (Space Y) := by
  constructor
  intro S hs _ ho
  have := hs.to_subtype
  let := Fintype.ofFinite S
  choose x hx using fun U : S ↦ (ho U U.property).2
  choose a ha _ hsub using fun U : S ↦
    (ho U U.property).1.1 (x U).label (x U).num (show sheet (x U).label (x U).num ∈ U.val by
      simpa using hx U)
  let y : GolombSpace := mk (2 * ∏ U, a U)
    (Nat.mul_pos two_pos (Finset.prod_pos fun U _ ↦ ha U))
  have hy : y ∉ odds := by simp [mem_odds, y]
  refine ⟨sheet (Classical.arbitrary Y) y, fun U hu ↦ ?_⟩
  let i : S := ⟨U, hu⟩
  rw [sheet_eq hy _ (x i).label]
  refine closure_minimal ((hsub i).trans (preimage_mono subset_closure))
    (isClosed_closure.preimage (continuous_sheet (x i).label)) ?_
  exact GolombSpace.mem_closure_prog_of_dvd (ha i) (x i).num
    (dvd_mul_of_dvd_right (Finset.dvd_prod_of_mem a (Finset.mem_univ i)) 2)

/-- A local π-base at each point over one induces a local π-base on the label space. -/
theorem piCharacter [h : CountablePiCharacter (Space Y)] : CountablePiCharacter Y := by
  constructor
  intro i
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out (sheet i one)
  let D := {U ∈ B | ∀ x ∈ U, x.num ∈ odds}
  refine ⟨_, ⟨?_, ?_⟩, (hn.mono (show D ⊆ B from sep_subset _ _)).image (Set.image label)⟩
  · rintro _ ⟨U, ⟨hu, hd⟩, rfl⟩
    have he : label '' U = ⋃ x ∈ odds, layer x ⁻¹' U := by
      ext j
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact mem_iUnion₂.mpr ⟨z.num, hd _ hz, by simpa [layer] using hz⟩
      intro hj
      obtain ⟨x, hx, hj⟩ := mem_iUnion₂.mp hj
      exact ⟨_, hj, label_sheet hx _⟩
    exact ⟨he.symm ▸ isOpen_biUnion fun x _ ↦ (hb _ hu).1.2 x, (hb _ hu).2.image _⟩
  intro V hv hi
  have ho : one ∈ odds := mem_prog_self _ _
  obtain ⟨U, hu, hs⟩ := hr _ (isOpen_strip hv) ⟨ho, (label_sheet ho i).symm ▸ hi⟩
  refine ⟨_, mem_image_of_mem _ (show U ∈ D from ⟨hu, fun z hz ↦ (hs hz).1⟩), ?_⟩
  exact image_subset_iff.mpr fun _ h ↦ (hs h).2

end TopologyByExample.JoinedGolomb
