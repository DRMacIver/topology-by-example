/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.WeakCoverDegrees
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Theorems.AlmostHereditarilyLindelof
import Mathlib.Tactic.TypeStar

/-!
# Almost hereditary Lindelöf degree

For each open family cover its union by closures of selected members.
The degree is at least the cellularity. It coincides with hereditary
Lindelöf degree on regular spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- The selection bound for arbitrary open families with closures in the ambient space. -/
def almostHereditaryLindelof (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  max ℵ₀ (sInf {k | ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) →
    ∃ V ⊆ U, #V ≤ k ∧ ⋃₀ U ⊆ ⋃ v ∈ V, closure v})

/-- Infinite floor for the almost hereditary Lindelöf degree. -/
theorem aleph0_le_almostHereditaryLindelof (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ almostHereditaryLindelof X := le_max_left _ _

/-- The selection characterization at an infinite cardinal. -/
theorem almostHereditaryLindelof_le_iff (hκ : ℵ₀ ≤ κ) :
    almostHereditaryLindelof X ≤ κ ↔ ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) →
      ∃ V ⊆ U, #V ≤ κ ∧ ⋃₀ U ⊆ ⋃ v ∈ V, closure v := by
  let S : Set Cardinal.{u} := {k | ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) →
    ∃ V ⊆ U, #V ≤ k ∧ ⋃₀ U ⊆ ⋃ v ∈ V, closure v}
  constructor
  · intro h U ho
    have hS : S.Nonempty := by
      refine ⟨#(Set X), fun V _ ↦ ⟨V, Subset.rfl, mk_set_le V, fun x hx ↦ ?_⟩⟩
      obtain ⟨u, hu, hm⟩ := mem_sUnion.mp hx
      exact mem_iUnion₂.mpr ⟨_, hu, subset_closure hm⟩
    obtain ⟨V, hv, hm, he⟩ := csInf_mem hS U ho
    exact ⟨V, hv, hm.trans ((le_max_right _ _).trans h), he⟩
  exact fun h ↦ max_le hκ (csInf_le (OrderBot.bddBelow _) h)

/-- The countable value characterizes almost hereditary Lindelöfness. -/
theorem almostHereditaryLindelof_eq_aleph0_iff :
    almostHereditaryLindelof X = ℵ₀ ↔ AlmostHereditarilyLindelof X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_almostHereditaryLindelof X),
    almostHereditaryLindelof_le_iff le_rfl]
  simp only [le_aleph0_iff_set_countable, AlmostHereditarilyLindelof]

/-- Selection from an indexed open family. -/
theorem almostHereditaryLindelof_select {ι : Type u} (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) :
    ∃ S : Set ι, #S ≤ almostHereditaryLindelof X ∧ ⋃ i, U i ⊆ ⋃ i ∈ S, closure (U i) := by
  obtain ⟨V, hs, hv, hc⟩ :=
    (almostHereditaryLindelof_le_iff (aleph0_le_almostHereditaryLindelof X)).mp le_rfl
      (range U) (forall_mem_range.mpr ho)
  rw [sUnion_range] at hc
  choose f hf using fun v : V ↦ (show ∃ i, U i = v.val from hs v.property)
  refine ⟨range f, mk_range_le.trans hv, fun x hx ↦ ?_⟩
  obtain ⟨v, hV, hxv⟩ := mem_iUnion₂.mp (hc hx)
  exact mem_iUnion₂.mpr ⟨f ⟨v, hV⟩, mem_range_self _, by rw [hf]; exact hxv⟩

/-- Restricting to covers of the whole space gives the almost Lindelöf degree. -/
theorem almostLindelofDegree_le_almostHereditaryLindelof (X : Type u) [TopologicalSpace X] :
    almostLindelofDegree X ≤ almostHereditaryLindelof X := by
  have hk := aleph0_le_almostHereditaryLindelof X
  refine (almostLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hs, hm, hc⟩ := (almostHereditaryLindelof_le_iff hk).mp le_rfl U ho
  refine ⟨V, hs, hm, fun x ↦ ?_⟩
  obtain ⟨v, hv, hx⟩ := mem_iUnion₂.mp (hc (hu.symm.subset (mem_univ x)))
  exact ⟨v, hv, hx⟩

/-- Every member of a disjoint family must occur in the selection. -/
theorem cellularity_le_almostHereditaryLindelof (X : Type u) [TopologicalSpace X] :
    cellularity X ≤ almostHereditaryLindelof X := by
  have hk := aleph0_le_almostHereditaryLindelof X
  refine (cellularity_le_iff hk).mpr fun U ho hd ↦ ?_
  obtain ⟨V, hs, hm, hc⟩ := (almostHereditaryLindelof_le_iff hk).mp le_rfl U
    fun u hu ↦ (ho u hu).1
  refine (mk_le_mk_of_subset (show U ⊆ V from ?_)).trans hm
  intro u hu
  obtain ⟨x, hx⟩ := (ho u hu).2
  obtain ⟨v, hv, hy⟩ := mem_iUnion₂.mp (hc (mem_sUnion.mpr ⟨_, hu, hx⟩))
  by_contra hn
  have he : Disjoint u v := hd hu (hs hv) (fun e ↦ hn (e.symm ▸ hv))
  exact disjoint_left.mp (he.closure_right (ho u hu).1) hx hy

/-- Taking a subcover of the union as a subspace gives the hereditary bound. -/
theorem almostHereditaryLindelof_le_hereditaryLindelof (X : Type u) [TopologicalSpace X] :
    almostHereditaryLindelof X ≤ hereditaryLindelof X := by
  refine (almostHereditaryLindelof_le_iff (aleph0_le_hereditaryLindelof X)).mpr fun U ho ↦ ?_
  let S := ⋃₀ U
  let V (i : U) := (Subtype.val : S → X) ⁻¹' i.val
  have he : (⋃ i, V i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp x.property
    exact mem_iUnion.mpr ⟨⟨u, hu⟩, hx⟩
  obtain ⟨A, ha, hc⟩ := exists_indexed_subcover_of_lindelofDegree_le
    (lindelofDegree_subspace_le_hereditaryLindelof S)
    (fun i ↦ (ho _ i.property).preimage continuous_subtypeVal) he
  refine ⟨Subtype.val '' A, image_subset_iff.mpr (fun i _ ↦ i.property),
    mk_image_le.trans (lift_le.mp ha), fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc.symm.subset (mem_univ (⟨x, hx⟩ : S)))
  exact mem_iUnion₂.mpr ⟨i.val, mem_image_of_mem _ hi, subset_closure hxi⟩

/-- Shrinking around the points of a subspace recovers a subcover. -/
theorem hereditaryLindelof_le_almostHereditaryLindelof (X : Type u) [TopologicalSpace X]
    [RegularSpace X] : hereditaryLindelof X ≤ almostHereditaryLindelof X := by
  have hk := aleph0_le_almostHereditaryLindelof X
  refine (hereditaryLindelof_le_iff hk).mpr fun S ↦ (lindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  have hf (x : S) : ∃ i : U, ∃ W : Set X, IsOpen W ∧ x.val ∈ W ∧
      Subtype.val ⁻¹' closure W ⊆ i.val := by
    obtain ⟨u, hm, hx⟩ := mem_sUnion.mp (hu.symm.subset (mem_univ x))
    obtain ⟨v, hv, rfl⟩ := isOpen_induced_iff.mp (ho u hm)
    obtain ⟨C, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hx)
    exact ⟨⟨_, hm⟩, interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hn,
      preimage_mono ((closure_minimal interior_subset hc).trans hs)⟩
  choose f W hw hx hs using hf
  obtain ⟨A, ha, hc⟩ := almostHereditaryLindelof_select W hw
  refine ⟨(fun i ↦ (f i).val) '' A, image_subset_iff.mpr (fun i _ ↦ (f i).property),
    mk_image_le.trans ha, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc (mem_iUnion.mpr ⟨x, hx x⟩))
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hi, hs i hxi⟩

end TopologyByExample.Cardinals
