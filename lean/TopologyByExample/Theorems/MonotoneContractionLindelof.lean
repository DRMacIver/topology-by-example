/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionPairs
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.LocalCountabilityImplications

/-!
# The countable chain condition and monotone normality

Choose countably many operator neighbourhoods with dense union. This
reduces the problem to families sharing a common point, where repeating
the selection leaves at most one more member of the cover to choose.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X : Type*} [TopologicalSpace X]

/-- Use the neighbourhood operator supplied by monotone normality. -/
theorem operator_exists (X : Type*) [TopologicalSpace X] [h : MonotonicallyNormalSpace X] :
    Nonempty (Operator X) := by
  obtain ⟨m, ht, hc⟩ := h.operator
  exact ⟨m, ht, hc⟩

/-- The separation assumptions needed by the contraction argument. -/
theorem t4 (X : Type*) [TopologicalSpace X] [MonotonicallyNormalSpace X] : T4Space X := by
  have := collectionwise_of_monotoneNormal (X := X)
  exact ⟨⟩

private theorem common_point {ι : Type*} (m : Operator X)
    (hc : HasCountableChainCondition X) (x : ι → X) (U V : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hx : ∀ i, x i ∈ U i) (hs : ∀ i, closure (U i) ⊆ V i)
    (d : X) :
    ∃ T : Set ι, T.Countable ∧ ∀ i, d ∈ m.act (x i) (U i) →
      ∃ j ∈ T, x i ∈ V j := by
  let A := {i | d ∈ m.act (x i) (U i)}
  let W (i : A) := m.act (x i) (U i)
  obtain ⟨S, hS, hd⟩ := countable_dense (W := W) hc
    fun i ↦ (m.tend _ _ (ho i) (hx i)).1
  by_cases h : ∀ i : A, ∃ j ∈ S, x i ∈ U j
  · refine ⟨Subtype.val '' S, hS.image _, fun i hi ↦ ?_⟩
    obtain ⟨j, hj, hij⟩ := h ⟨i, hi⟩
    exact ⟨_, mem_image_of_mem _ hj, hs j (subset_closure hij)⟩
  push Not at h
  obtain ⟨z, hz⟩ := h
  have hz' (j) (hj : j ∈ S) : x j.val ∈ U z :=
    (m.cross _ _ (ho z) (hx z) _ _ (ho j) (hx j)
      ⟨d, z.property, j.property⟩).resolve_left (hz j hj)
  refine ⟨insert z.val (Subtype.val '' S), (hS.image _).insert _, fun i hi ↦ ?_⟩
  by_cases hzi : x i ∈ V z
  · exact ⟨_, mem_insert _ _, hzi⟩
  have hv : x i ∈ (closure (U z))ᶜ := fun h ↦ hzi (hs z h)
  obtain ⟨hm, hmi⟩ := m.tend _ _ isClosed_closure.isOpen_compl hv
  obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp
    (hd ⟨i, hi⟩ (m.tend _ _ (ho i) (hx i)).2) _ hm hmi
  obtain ⟨j, hj, haj⟩ := mem_iUnion₂.mp ha'
  have h : x i ∈ U j := (m.cross _ _ isClosed_closure.isOpen_compl hv
    _ _ (ho j) (hx j) ⟨a, ha, haj⟩).resolve_right fun hn ↦ hn (subset_closure (hz' j hj))
  exact ⟨_, mem_insert_of_mem _ (mem_image_of_mem _ hj), hs j (subset_closure h)⟩

/-- The countable chain condition implies hereditary Lindelöfness in
monotonically normal spaces. -/
theorem hereditarilyLindelof [MonotonicallyNormalSpace X]
    (hc : HasCountableChainCondition X) : HereditarilyLindelofSpace X := by
  have := t4 X
  obtain ⟨m⟩ := operator_exists X
  refine ⟨fun S _ ↦ isLindelof_of_countable_subcover fun V ho hcov ↦ ?_⟩
  choose i hi using fun x : S ↦ mem_iUnion.mp (hcov x.property)
  have shrink (x : S) : ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ closure U ⊆ V (i x) := by
    obtain ⟨K, hk, hkc, hs⟩ := exists_mem_nhds_isClosed_subset
      ((ho (i x)).mem_nhds (hi x))
    exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hk,
      (closure_minimal interior_subset hkc).trans hs⟩
  choose U hu hx hs using shrink
  let B (x : S) := U x ∩ m.act x (U x)
  have hb (x) : IsOpen (B x) ∧ x.val ∈ B x :=
    ⟨(hu x).inter (m.tend _ _ (hu x) (hx x)).1, hx x, (m.tend _ _ (hu x) (hx x)).2⟩
  let W (x : S) := m.act x (B x)
  have hw (x) : IsOpen (W x) ∧ x.val ∈ W x := m.tend _ _ (hb x).1 (hb x).2
  obtain ⟨T, ht, hd⟩ := countable_dense hc fun x ↦ (hw x).1
  choose D hD hhit using fun t : S ↦
    common_point m hc Subtype.val U (V ∘ i) hu hx hs t
  let R := T ∪ ⋃ t ∈ T, D t
  have hr : R.Countable := ht.union (ht.biUnion fun t _ ↦ hD t)
  refine ⟨i '' R, hr.image _, fun y hy ↦ ?_⟩
  let x : S := ⟨y, hy⟩
  obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp (hd x (hw x).2) _ (hw x).1 (hw x).2
  obtain ⟨t, hT, hat⟩ := mem_iUnion₂.mp ha'
  rcases m.cross _ _ (hb x).1 (hb x).2 _ _ (hb t).1 (hb t).2 ⟨a, ha, hat⟩ with h | h
  · exact mem_iUnion₂.mpr
      ⟨_, mem_image_of_mem _ (show t ∈ R from Or.inl hT), hs t (subset_closure h.1)⟩
  · obtain ⟨j, hj, hj'⟩ := hhit t x h.2
    have hmem : j ∈ R := Or.inr (mem_iUnion₂.mpr ⟨t, hT, hj⟩)
    exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hmem, hj'⟩

end TopologyByExample.MonotoneContraction
