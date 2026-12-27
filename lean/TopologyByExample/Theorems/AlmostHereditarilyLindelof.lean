/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
import Mathlib.Tactic.TypeStar

/-!
# Almost hereditary Lindelöfness

The closures of a countable subfamily cover the union of an arbitrary
open family. In regular spaces shrinking a neighbourhood at each point
recovers hereditary Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Countably many members suffice, after taking closures, to cover the whole union. -/
def AlmostHereditarilyLindelof (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) →
    ∃ V ⊆ U, V.Countable ∧ ⋃₀ U ⊆ ⋃ v ∈ V, closure v

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace AlmostHereditarilyLindelof

/-- The indexed version, allowing repetitions. -/
theorem elim (h : AlmostHereditarilyLindelof X) (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) :
    ∃ S : Set ι, S.Countable ∧ ⋃ i, U i ⊆ ⋃ i ∈ S, closure (U i) := by
  obtain ⟨V, hs, hv, hc⟩ := h (range U) (forall_mem_range.mpr ho)
  rw [sUnion_range] at hc
  choose f hf using fun v : V ↦ (show ∃ i, U i = v.val from hs v.property)
  have : Countable V := hv.to_subtype
  refine ⟨range f, countable_range _, fun x hx ↦ ?_⟩
  obtain ⟨v, hV, hxv⟩ := mem_iUnion₂.mp (hc hx)
  exact mem_iUnion₂.mpr ⟨f ⟨v, hV⟩, mem_range_self _, by rw [hf]; exact hxv⟩

/-- Apply the selection to an open cover. -/
theorem almostLindelof (h : AlmostHereditarilyLindelof X) : AlmostLindelofSpace X := by
  intro U ho he
  obtain ⟨V, hs, hv, hc⟩ := h U ho
  refine ⟨V, hs, hv, fun x ↦ ?_⟩
  obtain ⟨v, hm, hx⟩ := mem_iUnion₂.mp (hc (he.symm.subset (mem_univ x)))
  exact ⟨v, hm, hx⟩

/-- Hereditary Lindelöfness already covers the union before taking closures. -/
theorem of_hereditarilyLindelof [HereditarilyLindelofSpace X] :
    AlmostHereditarilyLindelof X := by
  intro U ho
  obtain ⟨S, hs, he⟩ := eq_open_union_countable (fun i : U ↦ i.val) fun i ↦ ho _ i.property
  refine ⟨Subtype.val '' S, image_subset_iff.mpr (fun i _ ↦ i.property), hs.image _, fun x hx ↦ ?_⟩
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (he.symm.subset (mem_iUnion.mpr ⟨⟨u, hu⟩, hxu⟩))
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, subset_closure hxi⟩

/-- In a regular space one can shrink inside each member before selecting. -/
theorem hereditarilyLindelof [RegularSpace X] (h : AlmostHereditarilyLindelof X) :
    HereditarilyLindelofSpace X := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro S _
  refine isLindelof_iff_countable_subcover.mpr fun {ι} U ho hc ↦ ?_
  have hf (x : S) : ∃ i W, IsOpen W ∧ x.val ∈ W ∧ closure W ⊆ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc x.property)
    obtain ⟨C, hn, hC, hs⟩ := exists_mem_nhds_isClosed_subset ((ho i).mem_nhds hi)
    exact ⟨i, interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hn,
      (closure_minimal interior_subset hC).trans hs⟩
  choose f W hw hx hs using hf
  obtain ⟨A, ha, hc'⟩ := h.elim W hw
  refine ⟨f '' A, ha.image _, fun x hxs ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc' (mem_iUnion.mpr ⟨⟨x, hxs⟩, hx _⟩))
  exact mem_iUnion₂.mpr ⟨f i, mem_image_of_mem f hi, hs i hxi⟩

/-- The property passes to continuous images. -/
theorem image (h : AlmostHereditarilyLindelof X) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : AlmostHereditarilyLindelof Y := by
  intro U ho
  obtain ⟨A, ha, hc⟩ := h.elim (fun i : U ↦ f ⁻¹' i.val) fun i ↦ (ho _ i.property).preimage hf
  refine ⟨Subtype.val '' A, image_subset_iff.mpr (fun i _ ↦ i.property), ha.image _, ?_⟩
  rintro y hy
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp hy
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc (mem_iUnion.mpr ⟨⟨u, hu⟩, hx⟩))
  exact mem_iUnion₂.mpr ⟨i.val, mem_image_of_mem _ hi,
    closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hf) hxi⟩

/-- Invariance under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    AlmostHereditarilyLindelof X ↔ AlmostHereditarilyLindelof Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective,
    fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

end AlmostHereditarilyLindelof

end TopologyByExample
