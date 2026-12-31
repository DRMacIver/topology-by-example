/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Avoid
public import TopologyByExample.Theorems.ChartDimension.Fibres

/-!
# Countably many fibres locally

A regular Hausdorff space locally supported on countably many
fibres is a union of two zero-dimensional subspaces if each fibre
embeds in the line. The coordinates on different fibres need not
vary continuously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

open TopologicalSpace

variable {X J : Type*} [TopologicalSpace X] [TopologicalSpace J] {p : X → J} {q : X → ℝ}

/-- Every point has a neighbourhood meeting only countably many fibres. -/
def LocallyCountable (p : X → J) : Prop :=
  ∀ x, ∃ S ∈ 𝓝 x, (p '' S).Countable

omit [TopologicalSpace J] in
/-- The local countability condition passes to subspaces. -/
theorem LocallyCountable.restrict (h : LocallyCountable p) (S : Set X) :
    LocallyCountable (p ∘ (Subtype.val : S → X)) := by
  intro x
  obtain ⟨V, hv, hc⟩ := h x.val
  exact ⟨Subtype.val ⁻¹' V, continuous_subtypeVal.continuousAt hv, hc.mono
    (by rintro _ ⟨y, hy, rfl⟩; exact ⟨y.val, hy, rfl⟩)⟩

omit [TopologicalSpace J] in
/-- A countable union of fibres is Lindelöf. -/
theorem coordinate_lindelof (hq : Coordinate p q) (hc : (range p).Countable) : LindelofSpace X := by
  have hs (a : J) : IsLindelof (p ⁻¹' {a}) := by
    have := (hq a).secondCountableTopology
    exact IsLindelof.of_coe
  have he : (⋃ a ∈ range p, p ⁻¹' {a}) = Set.univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion₂.mpr ⟨p x, mem_range_self x, rfl⟩
  exact isLindelof_univ_iff.mp (he ▸ hc.isLindelof_biUnion fun a _ ↦ hs a)

private theorem open_image {S : Set X} {W : Set S} (hw : IsOpen W)
    (hs : W ⊆ Subtype.val ⁻¹' interior S) : IsOpen (Subtype.val '' W) := by
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hw
  have eq : Subtype.val '' W = interior S ∩ U := by
    refine Subset.antisymm (image_subset_iff.mpr fun x hx ↦ ⟨hs hx, he.symm.subset hx⟩) ?_
    exact fun x hx ↦ ⟨⟨x, interior_subset hx.1⟩, he.subset hx.2, rfl⟩
  rw [eq]
  exact isOpen_interior.inter hu

variable [RegularSpace X] [T1Space X] [T1Space J]

/-- A closed neighbourhood of dimension zero contains a clopen neighbourhood. -/
theorem clopen_inside {x : X} {U : Set X} (hu : U ∈ 𝓝 x)
    (h : ∀ S ⊆ U, IsClosed S → CoveringDimLe S 0) :
    ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U := by
  obtain ⟨S, hs, hsc, he⟩ := exists_mem_nhds_isClosed_subset hu
  have hdim := h S he hsc
  let y : S := ⟨x, mem_of_mem_nhds hs⟩
  let F : Set S := Subtype.val ⁻¹' interior S
  have hy : y ∈ F := mem_interior_iff_mem_nhds.mpr hs
  obtain ⟨W, hw, hw', ht⟩ := split_zero hdim (isClosed_singleton (x := y))
    (show IsClosed Fᶜ from (isOpen_interior.preimage continuous_subtypeVal).isClosed_compl)
    (disjoint_singleton_left.mpr (not_not.mpr hy))
  have hl : W ⊆ F := fun _ hw ↦ by_contra fun hn ↦ ht hn hw
  exact ⟨Subtype.val '' W,
    ⟨hsc.isClosedEmbedding_subtypeVal.isClosedMap _ hw.isClosed, open_image hw.isOpen hl⟩,
    ⟨y, hw' (mem_singleton _), rfl⟩,
    image_subset_iff.mpr fun z _ ↦ he z.property⟩

/-- If the vertical range misses a dense set in the line then the
countable closed sum bound on neighbourhoods gives a clopen basis. -/
theorem LocallyCountable.zero (h : LocallyCountable p) (hp : Continuous p)
    (hq : Coordinate p q) (hd : Dense (range q)ᶜ) : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hw ↦ hw.isOpen) fun x U hx ho ↦ ?_
  obtain ⟨V, hv, hc⟩ := h x
  obtain ⟨W, hw, hx', hsub⟩ := clopen_inside (inter_mem hv (ho.mem_nhds hx))
    (fun S he _ ↦ by
      have hr : (range (p ∘ (Subtype.val : S → X))).Countable := hc.mono (by
        rintro _ ⟨y, rfl⟩
        exact ⟨y.val, (he y.property).1, rfl⟩)
      have := coordinate_lindelof (hq.restrict S) hr
      exact zero_of_countable_range (hp.comp continuous_subtypeVal) hr (hq.restrict S)
        (hd.mono (compl_subset_compl.mpr (range_comp_subset_range _ _))))
  exact ⟨W, hw, hx', hsub.trans inter_subset_right⟩

/-- A cover by two zero-dimensional subspaces, splitting the vertical
coordinate at a countable dense set in the line. -/
theorem LocallyCountable.pieces (h : LocallyCountable p) (hp : Continuous p)
    (hq : Coordinate p q) :
    ∃ S : Set X, ZeroDimensionalSpace S ∧ ZeroDimensionalSpace (Sᶜ : Set X) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense ℝ
  let S := q ⁻¹' D
  refine ⟨S, (h.restrict S).zero (hp.comp continuous_subtypeVal) (hq.restrict S) ?_,
    (h.restrict Sᶜ).zero (hp.comp continuous_subtypeVal) (hq.restrict Sᶜ) ?_⟩
  · exact (hc.dense_compl ℝ).mono (by rintro _ hx ⟨x, rfl⟩; exact hx x.property)
  exact hd.mono (by rintro _ hx ⟨x, rfl⟩; exact x.property hx)

end TopologyByExample.ChartDimension
