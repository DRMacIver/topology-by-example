/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoubleLayer
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Compact saturated subsets of the double layer

Deleting the other sheet leaves a closed subspace retracting onto the
chosen sheet. Saturation makes the image of a compact set under this
retraction equal to its trace on the chosen sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DoubleLayer

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private def foldSheets (f : X → Y) : DoubleLayer f → Y
  | base x => f x
  | sheet _ y => y

private theorem continuous_foldSheets (hf : Continuous f) : Continuous (foldSheets f) :=
  continuous_def.mpr fun _ ho ↦ ⟨ho.preimage hf, fun _ ↦ ho, fun _ hx _ ↦ hx⟩

private theorem sat_trace {Z : Type*} [TopologicalSpace Z] {g : Z → DoubleLayer f}
    (hg : Continuous g) {K : Set (DoubleLayer f)} (hs : IsSaturated K) :
    IsSaturated (g ⁻¹' K) :=
  isSaturated_iff_forall_specLE.mpr fun _ ha _ hab ↦
    isSaturated_iff_forall_specLE.mp hs _ ha _ (hab.map hg)

/-- Saturation ensures that projecting a compact set onto one sheet, after deleting
the opposite sheet, does not add points. -/
theorem compact_sheet (hf : Continuous f) {K : Set (DoubleLayer f)} (hk : IsCompact K)
    (hs : IsSaturated K) (i : Bool) : IsCompact (sheet i ⁻¹' K) := by
  let C := (range (sheet (f := f) (!i)))ᶜ
  have hc : IsClosed C := (sheetEmbedding f (!i)).isOpen_range.isClosed_compl
  have he : foldSheets f '' (K ∩ C) = sheet i ⁻¹' K := by
    ext y
    constructor
    · rintro ⟨(x | ⟨j,z⟩), ⟨h, hC⟩, rfl⟩
      · exact isSaturated_iff_forall_specLE.mp hs _ h _
          (specLE_iff_forall_isOpen.mpr fun _ ho hx ↦ ho.2.2 x hx i)
      have hij : j = i := by
        by_contra hn
        exact hC ⟨z, by cases i <;> cases j <;> simp_all⟩
      subst j
      exact h
    intro h
    exact ⟨sheet i y, ⟨h, by simp [C]⟩, rfl⟩
  rw [← he]
  exact (hk.inter_right hc).image (continuous_foldSheets hf)

private theorem compact_of_traces {K : Set (DoubleLayer f)}
    (hb : IsCompact (base ⁻¹' K)) (hs : ∀ i, IsCompact (sheet i ⁻¹' K)) : IsCompact K := by
  have he : K = (base '' (base ⁻¹' K)) ∪ ⋃ i, sheet i '' (sheet i ⁻¹' K) := by
    refine subset_antisymm ?_ (union_subset (image_preimage_subset _ _)
      (iUnion_subset fun _ ↦ image_preimage_subset _ _))
    rintro (x | ⟨i,y⟩) h
    · exact .inl ⟨x, h, rfl⟩
    exact .inr (mem_iUnion.mpr ⟨i, y, h, rfl⟩)
  exact he.symm ▸ (hb.image (embedding f).continuous).union
    (isCompact_iUnion fun i ↦ (hs i).image (sheetEmbedding f i).continuous)

/-- Coherence of the two spaces implies coherence of the double layer. -/
theorem coherent (hf : Continuous f) [CoherentSpace X] [CoherentSpace Y] :
    CoherentSpace (DoubleLayer f) := by
  refine ⟨fun K L hk sk hl sl ↦ compact_of_traces ?_ fun i ↦ ?_⟩
  · exact CoherentSpace.isCompact_inter _ _ ((embedding f).isCompact_preimage hk)
      (sat_trace (embedding f).continuous sk) ((embedding f).isCompact_preimage hl)
      (sat_trace (embedding f).continuous sl)
  exact CoherentSpace.isCompact_inter _ _ (compact_sheet hf hk sk i)
    (sat_trace (sheetEmbedding f i).continuous sk) (compact_sheet hf hl sl i)
    (sat_trace (sheetEmbedding f i).continuous sl)

/-- The double layer is covered by three compact subspaces. -/
theorem compact (f : X → Y) [CompactSpace X] [CompactSpace Y] : CompactSpace (DoubleLayer f) :=
  ⟨compact_of_traces isCompact_univ fun _ ↦ isCompact_univ⟩

private def pieces (f : X → Y) (A : Set X) (B : Bool → Set Y) : Set (DoubleLayer f) :=
  {z | match z with
  | base x => x ∈ A
  | sheet i y => y ∈ B i}

/-- Enlarge the image of a compact base neighbourhood to a compact neighbourhood
in each sheet, inside the prescribed open set. -/
theorem locallyCompact (hf : Continuous f) [LocallyCompactSpace X] [LocallyCompactSpace Y] :
    LocallyCompactSpace (DoubleLayer f) := by
  constructor
  intro z W hw
  obtain ⟨U, hu, ho, hz⟩ := mem_nhds_iff.mp hw
  cases z with
  | sheet i y =>
    obtain ⟨K, hk, hy, hs⟩ := exists_compact_subset (ho.2.1 i) (x := y) hz
    exact ⟨_, (sheetEmbedding f i).isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hy),
      (image_subset_iff.mpr hs).trans hu, hk.image (sheetEmbedding f i).continuous⟩
  | base x =>
    obtain ⟨A, ha, hx, hA⟩ := exists_compact_subset ho.1 (x := x) hz
    choose B hb hsub hB using fun i ↦ exists_compact_between (ha.image hf) (ho.2.1 i)
      (image_subset_iff.mpr fun a h ↦ ho.2.2 a (hA h) i)
    have hv : IsOpen (pieces f (interior A) (fun i ↦ interior (B i))) :=
      ⟨isOpen_interior, fun _ ↦ isOpen_interior,
        fun a h i ↦ hsub i (mem_image_of_mem _ (interior_subset h))⟩
    refine ⟨pieces f A B, ?_, ?_, compact_of_traces ha hb⟩
    · refine mem_of_superset (hv.mem_nhds hx) ?_
      rintro (a | ⟨i,y⟩) h
      · exact interior_subset (s := A) h
      exact interior_subset (s := B i) h
    apply Subset.trans _ hu
    rintro (a | ⟨i,y⟩) h
    · exact hA h
    exact hB i h

end TopologyByExample.DoubleLayer
