/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.LocallyClosed
public import Mathlib.Topology.Order

/-!
# Images of embeddings

The assertions here concern the range of one specified map. For example, a closed embedding
with dense range is onto. Separate closed and dense embeddings between the same spaces need
not be onto, as the two placements of a point in Sierpiński space illustrate.

For composable embeddings, local closedness passes to the composite when both images are
locally closed. Nowhere denseness of either image suffices. Compactness of the closure of
the first image passes to the composite when the second embedding is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.SubspaceMaps

variable {X Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
  {f : X → Y} {g : Y → Z}

/-- A surjective embedding has closed image. -/
theorem closed_of_surjective [TopologicalSpace X]
    (hf : IsEmbedding f) (hs : Surjective f) : IsClosedEmbedding f :=
  ⟨hf, hs.range_eq ▸ isClosed_univ⟩

/-- A closed embedding with dense range is onto. -/
theorem surjective_of_closed_dense [TopologicalSpace X]
    (hc : IsClosedEmbedding f) (hd : DenseRange f) :
    Surjective f :=
  range_eq_univ.mp (hc.isClosed_range.closure_eq.symm.trans hd.closure_range)

/-- A locally closed dense image is open. -/
theorem open_of_locallyClosed_dense [TopologicalSpace X]
    (hf : IsEmbedding f) (hl : IsLocallyClosed (range f))
    (hd : DenseRange f) : IsOpenEmbedding f := by
  obtain ⟨U, ho, eq⟩ := ((isLocallyClosed_tfae _).out 1 5).mp hl
  rw [hd.closure_range, inter_univ] at eq
  exact ⟨hf, eq.symm ▸ ho⟩

/-- An open nowhere dense set is closed and has compact closure, since it is empty. -/
theorem closed_compactClosure_of_open_nowhereDense {s : Set Y} (ho : IsOpen s)
    (hn : IsNowhereDense s) : IsClosed s ∧ IsCompact (closure s) := by
  have h : s ⊆ (∅ : Set Y) := hn ▸ interior_maximal subset_closure ho
  rw [eq_empty_of_subset_empty h, closure_empty]
  exact ⟨isClosed_empty, isCompact_empty⟩

/-- An open embedding with nowhere dense range has empty domain. -/
theorem isEmpty_of_open_nowhereDense [TopologicalSpace X]
    (ho : IsOpenEmbedding f)
    (hn : IsNowhereDense (range f)) : IsEmpty X := by
  have h : range f ⊆ (∅ : Set Y) := hn ▸ interior_maximal subset_closure ho.isOpen_range
  exact ⟨fun x ↦ h (mem_range_self x)⟩

/-- A dense nowhere dense image forces the ambient space to be empty. -/
theorem isEmpty_of_dense_nowhereDense (hd : DenseRange f) (hn : IsNowhereDense (range f)) :
    IsEmpty Y := by
  rw [IsNowhereDense, hd.closure_range, interior_univ] at hn
  exact ⟨fun y ↦ hn.subset (mem_univ y)⟩

/-- A dense image has compact closure exactly when the target is compact. -/
theorem compactClosure_iff_dense (hd : DenseRange f) :
    IsCompact (closure (range f)) ↔ CompactSpace Y := by
  rw [hd.closure_range, isCompact_univ_iff]

/-- A closed embedding has compact closure exactly when the source is compact. -/
theorem compactClosure_iff_closed [TopologicalSpace X]
    (hc : IsClosedEmbedding f) :
    IsCompact (closure (range f)) ↔ CompactSpace X := by
  rw [hc.isClosed_range.closure_eq, ← image_univ, ← hc.isEmbedding.isCompact_iff,
    isCompact_univ_iff]

/-- Local closedness of the two images implies local closedness of the composite image. -/
theorem locallyClosed_comp (hf : IsLocallyClosed (range f)) (hg : IsEmbedding g)
    (hl : IsLocallyClosed (range g)) : IsLocallyClosed (range (g ∘ f)) := by
  rw [range_comp]
  exact hf.image hg.isInducing hl

/-- If an image is nowhere dense in a subspace, it is nowhere dense in the ambient space. -/
theorem nowhereDense_comp (hf : IsNowhereDense (range f)) (hg : IsEmbedding g) :
    IsNowhereDense (range (g ∘ f)) := by
  rw [range_comp]
  exact hg.isInducing.isNowhereDense_image hf

/-- An open second embedding reflects nowhere denseness of the first image. -/
theorem not_nowhereDense_comp (hf : ¬ IsNowhereDense (range f)) (hg : IsOpenEmbedding g) :
    ¬ IsNowhereDense (range (g ∘ f)) := by
  intro h
  apply hf
  rw [IsNowhereDense, hg.isEmbedding.closure_eq_preimage_closure_image,
    ← hg.isOpenMap.preimage_interior_eq_interior_preimage hg.continuous, ← range_comp,
    show interior (closure (range (g ∘ f))) = ∅ from h, preimage_empty]

/-- A dense second embedding reflects nowhere denseness of the first image. -/
theorem not_nowhereDense_comp_of_dense (hf : ¬ IsNowhereDense (range f))
    (hg : IsEmbedding g) (hd : DenseRange g) : ¬ IsNowhereDense (range (g ∘ f)) := by
  intro h
  apply hf
  obtain ⟨U, ho, he⟩ := hg.isOpen_iff.mp (isOpen_interior (s := closure (range f)))
  have hs : g '' (g ⁻¹' U) ⊆ closure (range (g ∘ f)) := by
    rw [he, range_comp]
    exact (image_mono interior_subset).trans (image_closure_subset_closure_image hg.continuous)
  have hu : U ⊆ closure (range (g ∘ f)) :=
    (hd.subset_closure_image_preimage_of_isOpen ho).trans (closure_minimal hs isClosed_closure)
  have he' : U ⊆ (∅ : Set Z) := h ▸ interior_maximal hu ho
  rw [IsNowhereDense, ← he, eq_empty_of_subset_empty he', preimage_empty]

/-- After a dense first map the composite has the same image closure as the second map. -/
theorem closure_range_comp_of_dense (hf : DenseRange f) (hg : Continuous g) :
    closure (range (g ∘ f)) = closure (range g) := by
  refine (closure_mono (range_comp_subset_range f g)).antisymm ?_
  rw [range_comp]
  exact closure_minimal (hg.range_subset_closure_image_dense hf) isClosed_closure

omit [TopologicalSpace Y] in
/-- Compact closure of the outer image suffices for every composite. -/
theorem compactClosure_comp (f : X → Y) (hg : IsCompact (closure (range g))) :
    IsCompact (closure (range (g ∘ f))) :=
  hg.of_isClosed_subset isClosed_closure (closure_mono (range_comp_subset_range f g))

/-- A closed second embedding preserves and reflects compactness of the first image's closure. -/
theorem compactClosure_comp_iff (f : X → Y) (hg : IsClosedEmbedding g) :
    IsCompact (closure (range (g ∘ f))) ↔ IsCompact (closure (range f)) := by
  rw [range_comp, hg.closure_image_eq, ← hg.isEmbedding.isCompact_iff]

/-- Density of the composite image forces density of the first image in the subspace. -/
theorem not_dense_comp (hf : ¬ DenseRange f) (hg : IsEmbedding g) :
    ¬ DenseRange (g ∘ f) := by
  intro hd
  apply hf
  rw [denseRange_iff_closure_range, hg.closure_eq_preimage_closure_image, ← range_comp,
    hd.closure_range, preimage_univ]

/-- An embedding reflects properties of the first image preserved by continuous preimages. -/
theorem preimage_range_comp (f : X → Y) (hg : IsEmbedding g) :
    g ⁻¹' range (g ∘ f) = range f := by
  rw [range_comp, hg.injective.preimage_image]

private theorem dense_true : Dense ({True} : Set Prop) := by
  intro p
  by_cases hp : p
  · exact subset_closure (mem_singleton_iff.mpr (eq_true hp))
  · rw [eq_false hp, mem_closure_iff_nhds, nhds_false]
    intro U hU
    rw [Filter.mem_top.mp hU]
    exact ⟨True, mem_univ _, rfl⟩

/-- The open point in Sierpiński space gives a proper dense embedding of the singleton. -/
theorem sierpinski_open :
    ∃ f : Unit → Prop, IsOpenEmbedding f ∧ DenseRange f ∧ ¬ Surjective f := by
  refine ⟨fun _ ↦ True, ⟨.of_subsingleton _, ?_⟩, ?_, fun h ↦ true_ne_false (h False).choose_spec⟩
  · rw [range_const]
    exact isOpen_singleton_true
  · rw [DenseRange, range_const]
    exact dense_true

/-- The closed point in Sierpiński space gives a proper nowhere dense embedding. -/
theorem sierpinski_closed :
    ∃ f : Unit → Prop, IsClosedEmbedding f ∧ IsNowhereDense (range f) ∧ ¬ Surjective f := by
  have he : ({False} : Set Prop) = ({True} : Set Prop)ᶜ := by
    ext p
    simp only [mem_singleton_iff, mem_compl_iff, eq_iff_iff, iff_false, iff_true]
  have h := isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_singleton_true, dense_true⟩
  refine ⟨fun _ ↦ False, ⟨.of_subsingleton _, ?_⟩, ?_,
    fun h ↦ true_ne_false (h True).choose_spec.symm⟩
  · rw [range_const, he]
    exact h.1
  · rw [range_const, he]
    exact h.2

end TopologyByExample.SubspaceMaps
